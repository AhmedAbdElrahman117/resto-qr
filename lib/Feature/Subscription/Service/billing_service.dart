import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:resto_qr/Feature/Subscription/Models/subscription_plan_model.dart';

enum BillingEventStatus {
  pending,
  purchased,
  restored,
  canceled,
  error,
}

class BillingPurchaseEvent {
  const BillingPurchaseEvent({
    required this.status,
    required this.productId,
    required this.purchaseToken,
    this.pendingCompletePurchase = false,
    this.errorCode,
    this.errorMessage,
  });

  final BillingEventStatus status;
  final String productId;
  final String purchaseToken;
  final bool pendingCompletePurchase;
  final String? errorCode;
  final String? errorMessage;
}

/// The ONLY class in the app that imports `in_app_purchase` / `in_app_purchase_android`.
class BillingService {
  BillingService._();

  static final BillingService _instance = BillingService._();
  factory BillingService() => _instance;

  final InAppPurchase _iap = InAppPurchase.instance;
  final StreamController<BillingPurchaseEvent> _eventsController =
      StreamController<BillingPurchaseEvent>.broadcast();

  StreamSubscription<List<PurchaseDetails>>? _purchaseSub;
  final Map<String, GooglePlayProductDetails> _offerProductsByToken = {};
  final Map<String, PurchaseDetails> _pendingPurchasesByToken = {};

  bool _initialized = false;

  Stream<BillingPurchaseEvent> get events => _eventsController.stream;

  /// Subscribe ONCE at app startup so Google Play can re-deliver pending or
  /// unacknowledged purchases cleanly.
  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    try {
      _purchaseSub = _iap.purchaseStream.listen(
        _handlePurchaseUpdates,
        onError: (Object error) {
          log('BillingService purchaseStream error: $error');
          _emit(
            BillingPurchaseEvent(
              status: BillingEventStatus.error,
              productId: '',
              purchaseToken: '',
              errorMessage: error.toString(),
            ),
          );
        },
      );
    } catch (e) {
      log('BillingService init skipped: $e');
    }
  }

  Future<bool> isAvailable() async {
    try {
      return await _iap.isAvailable();
    } catch (_) {
      return false;
    }
  }

  /// Fetches live localized subscription offers from Google Play.
  Future<List<PlayStoreOffer>> querySubscriptionOffers(
    Set<String> productIds,
  ) async {
    if (productIds.isEmpty) return const [];
    final available = await isAvailable();
    if (!available) return const [];

    final response = await _iap.queryProductDetails(productIds);
    if (response.error != null) {
      throw Exception(response.error!.message);
    }

    final offers = <PlayStoreOffer>[];
    for (final details in response.productDetails) {
      if (details is GooglePlayProductDetails) {
        final index = details.subscriptionIndex;
        final offerDetailsList = details.productDetails.subscriptionOfferDetails;
        if (index == null ||
            offerDetailsList == null ||
            index >= offerDetailsList.length) {
          continue;
        }

        final offer = offerDetailsList[index];
        final phases = offer.pricingPhases;
        if (phases.isEmpty) continue;

        final hasFreeTrial = phases.any((p) => p.priceAmountMicros == 0);
        // Display the recurring base price (last pricing phase) so free-trial
        // offers still show the real recurring price rather than "$0.00".
        final recurringPhase = phases.last;

        _offerProductsByToken[offer.offerIdToken] = details;

        offers.add(
          PlayStoreOffer(
            productId: details.id,
            basePlanId: offer.basePlanId,
            offerId: offer.offerId,
            offerToken: offer.offerIdToken,
            formattedPrice: recurringPhase.formattedPrice,
            rawPrice: recurringPhase.priceAmountMicros / 1000000.0,
            currencyCode: recurringPhase.priceCurrencyCode,
            hasFreeTrial: hasFreeTrial,
          ),
        );
      }
    }

    return offers;
  }

  /// Starts a Google Play subscription purchase or plan upgrade/downgrade.
  ///
  /// When [isPlanSwitch] is true, calls `queryPastPurchases()` live on Android
  /// so upgrades/downgrades work safely even after a phone switch or reinstall
  /// (preventing accidental double-billing).
  Future<bool> purchaseSubscription({
    required PlayStoreOffer offer,
    required String userId,
    bool isPlanSwitch = false,
    bool isUpgrade = true,
  }) async {
    final productDetails = _offerProductsByToken[offer.offerToken];
    if (productDetails == null) {
      throw StateError('Offer details not loaded for token ${offer.offerToken}');
    }

    ChangeSubscriptionParam? changeParam;
    if (isPlanSwitch && Platform.isAndroid) {
      final androidAddition = _iap
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
      final past = await androidAddition.queryPastPurchases(
        applicationUserName: userId,
      );

      GooglePlayPurchaseDetails? oldPurchase;
      for (final p in past.pastPurchases) {
        if (p.productID == offer.productId ||
            p.status == PurchaseStatus.purchased) {
          oldPurchase = p;
          break;
        }
      }

      if (oldPurchase != null) {
        changeParam = ChangeSubscriptionParam(
          oldPurchaseDetails: oldPurchase,
          replacementMode: isUpgrade
              ? ReplacementMode.withTimeProration
              : ReplacementMode.deferred,
        );
      }
    }

    final param = GooglePlayPurchaseParam(
      productDetails: productDetails,
      applicationUserName: userId,
      offerToken: offer.offerToken,
      changeSubscriptionParam: changeParam,
    );

    return _iap.buyNonConsumable(purchaseParam: param);
  }

  /// Triggers Google Play to replay owned purchases through `purchaseStream`.
  Future<void> restorePurchases({String? userId}) async {
    await _iap.restorePurchases(applicationUserName: userId);
  }

  /// Acknowledges/completes a verified purchase on the client side.
  Future<void> completePurchase(String purchaseToken) async {
    final purchase = _pendingPurchasesByToken.remove(purchaseToken);
    if (purchase != null && purchase.pendingCompletePurchase) {
      await _iap.completePurchase(purchase);
    }
  }

  void _handlePurchaseUpdates(List<PurchaseDetails> purchases) {
    for (final p in purchases) {
      final token = p.verificationData.serverVerificationData;
      if (token.isNotEmpty) {
        _pendingPurchasesByToken[token] = p;
      }

      switch (p.status) {
        case PurchaseStatus.pending:
          _emit(
            BillingPurchaseEvent(
              status: BillingEventStatus.pending,
              productId: p.productID,
              purchaseToken: token,
              pendingCompletePurchase: p.pendingCompletePurchase,
            ),
          );
        case PurchaseStatus.purchased:
          _emit(
            BillingPurchaseEvent(
              status: BillingEventStatus.purchased,
              productId: p.productID,
              purchaseToken: token,
              pendingCompletePurchase: p.pendingCompletePurchase,
            ),
          );
        case PurchaseStatus.restored:
          _emit(
            BillingPurchaseEvent(
              status: BillingEventStatus.restored,
              productId: p.productID,
              purchaseToken: token,
              pendingCompletePurchase: p.pendingCompletePurchase,
            ),
          );
        case PurchaseStatus.canceled:
          _pendingPurchasesByToken.remove(token);
          _emit(
            BillingPurchaseEvent(
              status: BillingEventStatus.canceled,
              productId: p.productID,
              purchaseToken: token,
            ),
          );
        case PurchaseStatus.error:
          _pendingPurchasesByToken.remove(token);
          final code = p.error?.code;
          final msg = p.error?.message;
          final isUserCancel =
              code == 'billing_response_result_user_canceled' ||
              (msg?.toLowerCase().contains('cancel') == true);
          _emit(
            BillingPurchaseEvent(
              status: isUserCancel
                  ? BillingEventStatus.canceled
                  : BillingEventStatus.error,
              productId: p.productID,
              purchaseToken: token,
              errorCode: code,
              errorMessage: msg,
            ),
          );
      }
    }
  }

  void _emit(BillingPurchaseEvent event) {
    if (!_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  Future<void> dispose() async {
    await _purchaseSub?.cancel();
    _purchaseSub = null;
    _initialized = false;
  }
}
