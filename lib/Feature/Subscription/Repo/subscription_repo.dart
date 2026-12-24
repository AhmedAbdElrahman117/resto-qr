import 'dart:developer';

import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/either.dart';
import 'package:resto_qr/Feature/Subscription/Models/subscription_plan_model.dart';
import 'package:resto_qr/Feature/Subscription/Service/billing_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class BillingException extends AppException {
  BillingException(this._message, {super.originalError, super.stackTrace});

  final String _message;

  @override
  String get title => AppLocalization.current.billingError;

  @override
  String get message => _message;
}

class VerifyPurchaseResult {
  const VerifyPurchaseResult({
    required this.status,
    this.entitlementJson,
  });

  final String status;
  final Map<String, dynamic>? entitlementJson;

  bool get isPending => status == 'pending';
}

class SubscriptionRepo {
  SubscriptionRepo._({BillingService? billing})
    : _billing = billing ?? BillingService();

  static final SubscriptionRepo _instance = SubscriptionRepo._();
  factory SubscriptionRepo() => _instance;

  final BillingService _billing;

  static const String _playPackageName = 'com.ahmeddev.resto_qr';
  static const String _playProductId = 'restoqr_pro';

  /// Fetches active purchasable plans from Supabase and joins them with live
  /// localized prices & eligible trial offers from Google Play.
  Future<Either<AppException, List<PlanOfferModel>>> loadPaywallPlans({
    required String? currentPlanCode,
    required bool isSubscribed,
  }) async {
    try {
      final rows = await Supabase.instance.client
          .from('subscription_plans')
          .select('*, plan_features(feature_key, is_enabled)')
          .eq('provider', 'google_play')
          .eq('is_enabled', true)
          .eq('is_purchasable', true)
          .order('sort_order', ascending: true);

      final dbPlans = (rows as List)
          .map(
            (e) => SubscriptionPlanModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList();

      if (dbPlans.isEmpty) {
        return right(const []);
      }

      final productIds = dbPlans
          .map((p) => p.productId)
          .whereType<String>()
          .where((id) => id.isNotEmpty)
          .toSet();

      List<PlayStoreOffer> storeOffers = const [];
      try {
        storeOffers = await _billing.querySubscriptionOffers(productIds);
      } catch (e) {
        log('Billing querySubscriptionOffers warning: $e');
      }

      final result = <PlanOfferModel>[];
      for (final plan in dbPlans) {
        final matching = storeOffers
            .where(
              (o) =>
                  o.productId == plan.productId &&
                  o.basePlanId == plan.basePlanId,
            )
            .toList();

        // Prefer an eligible free-trial offer if Play returned one for this account.
        PlayStoreOffer? bestOffer;
        if (matching.isNotEmpty) {
          bestOffer = matching.firstWhere(
            (o) => o.hasFreeTrial,
            orElse: () => matching.first,
          );
        }

        result.add(
          PlanOfferModel(
            plan: plan,
            storeOffer: bestOffer,
            isCurrentPlan: isSubscribed && plan.code == currentPlanCode,
          ),
        );
      }

      return right(result);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  /// Launches the Google Play Billing purchase flow (or plan switch flow).
  Future<Either<AppException, bool>> startPurchase({
    required PlanOfferModel planOffer,
    required String userId,
    required bool isPlanSwitch,
    required bool isUpgrade,
  }) async {
    try {
      final storeOffer = planOffer.storeOffer;
      if (storeOffer == null) {
        return left(
          BillingException(AppLocalization.current.billingUnavailable),
        );
      }

      final available = await _billing.isAvailable();
      if (!available) {
        return left(
          BillingException(AppLocalization.current.billingUnavailable),
        );
      }

      final started = await _billing.purchaseSubscription(
        offer: storeOffer,
        userId: userId,
        isPlanSwitch: isPlanSwitch,
        isUpgrade: isUpgrade,
      );
      return right(started);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  /// Sends the Play `purchase_token` to `verify-subscription` Edge Function.
  Future<Either<AppException, VerifyPurchaseResult>> verifyPurchase({
    required String productId,
    required String purchaseToken,
  }) async {
    try {
      final res = await Supabase.instance.client.functions.invoke(
        'verify-subscription',
        body: {
          'product_id': productId,
          'purchase_token': purchaseToken,
        },
      );

      final data = res.data is Map
          ? Map<String, dynamic>.from(res.data as Map)
          : <String, dynamic>{};

      if (res.status == 200 || res.status == 202) {
        final rawEnt = data['entitlement'];
        return right(
          VerifyPurchaseResult(
            status: (data['status'] as String?) ??
                (res.status == 202 ? 'pending' : 'active'),
            entitlementJson: rawEnt is Map
                ? Map<String, dynamic>.from(rawEnt)
                : null,
          ),
        );
      }

      final errorCode = (data['error'] as String?) ?? '';
      return left(_mapVerifyError(res.status, errorCode));
    } on FunctionException catch (e, stackTrace) {
      final details = e.details;
      final errorCode = details is Map ? (details['error']?.toString() ?? '') : '';
      return left(
        _mapVerifyError(
          e.status,
          errorCode,
          originalError: e,
          stackTrace: stackTrace,
        ),
      );
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  Future<Either<AppException, Unit>> restorePurchases({String? userId}) async {
    try {
      final available = await _billing.isAvailable();
      if (!available) {
        return left(
          BillingException(AppLocalization.current.billingUnavailable),
        );
      }
      await _billing.restorePurchases(userId: userId);
      return right(unit);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  Future<void> completePurchase(String purchaseToken) =>
      _billing.completePurchase(purchaseToken);

  Future<bool> openGooglePlaySubscriptions({String? productId}) async {
    final sku = (productId != null && productId.isNotEmpty)
        ? productId
        : _playProductId;
    final uri = Uri.parse(
      'https://play.google.com/store/account/subscriptions?sku=$sku&package=$_playPackageName',
    );
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  BillingException _mapVerifyError(
    int status,
    String errorCode, {
    dynamic originalError,
    StackTrace? stackTrace,
  }) {
    final l10n = AppLocalization.current;
    if (status == 409 || errorCode == 'owned_by_other_account') {
      return BillingException(
        l10n.ownedByOtherAccount,
        originalError: originalError,
        stackTrace: stackTrace,
      );
    }
    if (status == 403 || errorCode == 'token_account_mismatch') {
      return BillingException(
        l10n.tokenAccountMismatch,
        originalError: originalError,
        stackTrace: stackTrace,
      );
    }
    return BillingException(
      l10n.purchaseVerificationFailed,
      originalError: originalError,
      stackTrace: stackTrace,
    );
  }
}
