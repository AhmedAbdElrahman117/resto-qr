import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_cubit.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Feature/Subscription/Models/subscription_plan_model.dart';
import 'package:resto_qr/Feature/Subscription/Repo/subscription_repo.dart';
import 'package:resto_qr/Feature/Subscription/Service/billing_service.dart';
import 'package:resto_qr/Feature/Subscription/View%20Model/subscription_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> with SafeCubit {
  SubscriptionCubit({
    required this._entitlementCubit,
    SubscriptionRepo? repo,
    BillingService? billing,
  }) : _repo = repo ?? SubscriptionRepo(),
       _billing = billing ?? BillingService(),
       super(const SubscriptionInitial()) {
    _billingSub = _billing.events.listen(_onBillingEvent);
  }

  final EntitlementCubit _entitlementCubit;
  final SubscriptionRepo _repo;
  final BillingService _billing;

  StreamSubscription<BillingPurchaseEvent>? _billingSub;
  final Set<String> _verifyingTokens = {};
  Timer? _restoreTimeoutTimer;
  bool _awaitingRestore = false;
  bool _restoredDuringWindow = false;

  Future<void> loadPlans() async {
    safeEmit(SubscriptionLoadingPlans(plans: state.plans));

    final ent = _entitlementCubit.current;
    final res = await _repo.loadPaywallPlans(
      currentPlanCode: ent.planCode,
      isSubscribed: ent.isSubscribed,
    );

    res.fold(
      (err) => safeEmit(
        SubscriptionError(plans: state.plans, message: err.message),
      ),
      (plans) => safeEmit(SubscriptionPlansLoaded(plans: plans)),
    );
  }

  Future<void> subscribe(PlanOfferModel planOffer) async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null || userId.isEmpty) return;

    final ent = _entitlementCubit.current;
    final isPlanSwitch =
        ent.isSubscribed &&
        ent.source == 'google_play' &&
        ent.planCode != planOffer.plan.code;

    final currentOrder = state.plans
        .where((p) => p.plan.code == ent.planCode)
        .map((p) => p.plan.sortOrder)
        .firstOrNull ??
        0;
    final isUpgrade = planOffer.plan.sortOrder >= currentOrder;

    safeEmit(
      SubscriptionPurchasing(
        plans: state.plans,
        activePlanCode: planOffer.plan.code,
      ),
    );

    final res = await _repo.startPurchase(
      planOffer: planOffer,
      userId: userId,
      isPlanSwitch: isPlanSwitch,
      isUpgrade: isUpgrade,
    );

    res.fold(
      (err) => safeEmit(
        SubscriptionError(plans: state.plans, message: err.message),
      ),
      (launched) {
        if (!launched) {
          safeEmit(SubscriptionPlansLoaded(plans: state.plans));
        }
      },
    );
  }

  Future<void> restorePurchases() async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    _awaitingRestore = true;
    _restoredDuringWindow = false;
    safeEmit(SubscriptionPurchasing(plans: state.plans));

    final res = await _repo.restorePurchases(userId: userId);
    res.fold(
      (err) {
        _awaitingRestore = false;
        safeEmit(SubscriptionError(plans: state.plans, message: err.message));
      },
      (_) {
        _restoreTimeoutTimer?.cancel();
        _restoreTimeoutTimer = Timer(const Duration(seconds: 4), () async {
          if (!_awaitingRestore) return;
          _awaitingRestore = false;
          await _entitlementCubit.refresh();
          safeEmit(
            SubscriptionRestoreCompleted(
              plans: state.plans,
              restoredAny: _restoredDuringWindow ||
                  _entitlementCubit.current.isSubscribed,
            ),
          );
          await loadPlans();
        });
      },
    );
  }

  Future<void> openManageInGooglePlay() => _repo.openGooglePlaySubscriptions();

  Future<void> _onBillingEvent(BillingPurchaseEvent event) async {
    switch (event.status) {
      case BillingEventStatus.pending:
        safeEmit(SubscriptionPaymentPending(plans: state.plans));
      case BillingEventStatus.canceled:
        _awaitingRestore = false;
        _restoreTimeoutTimer?.cancel();
        safeEmit(SubscriptionPlansLoaded(plans: state.plans));
      case BillingEventStatus.error:
        _awaitingRestore = false;
        _restoreTimeoutTimer?.cancel();
        safeEmit(
          SubscriptionError(
            plans: state.plans,
            message: AppLocalization.current.purchaseVerificationFailed,
          ),
        );
      case BillingEventStatus.purchased:
      case BillingEventStatus.restored:
        await _verifyAndComplete(
          event,
          isRestored: event.status == BillingEventStatus.restored,
        );
    }
  }

  Future<void> _verifyAndComplete(
    BillingPurchaseEvent event, {
    required bool isRestored,
  }) async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    // If no user is signed in yet, leave purchase un-completed so Play re-delivers after login.
    if (userId == null || userId.isEmpty) return;
    if (event.purchaseToken.isEmpty) return;
    if (_verifyingTokens.contains(event.purchaseToken)) return;
    _verifyingTokens.add(event.purchaseToken);

    try {
      const delays = [
        Duration.zero,
        Duration(seconds: 2),
        Duration(seconds: 5),
      ];

      for (var attempt = 0; attempt < delays.length; attempt++) {
        if (delays[attempt] > Duration.zero) {
          await Future<void>.delayed(delays[attempt]);
        }

        final res = await _repo.verifyPurchase(
          productId: event.productId,
          purchaseToken: event.purchaseToken,
        );

        final handled = await res.fold<Future<bool>>(
          (err) async {
            log('verifyPurchase attempt $attempt failed: ${err.message}');
            final isPermanent =
                err.message == AppLocalization.current.ownedByOtherAccount ||
                err.message == AppLocalization.current.tokenAccountMismatch;
            if (isPermanent || attempt == delays.length - 1) {
              safeEmit(
                SubscriptionError(plans: state.plans, message: err.message),
              );
              return true;
            }
            return false;
          },
          (verified) async {
            if (verified.isPending) {
              safeEmit(SubscriptionPaymentPending(plans: state.plans));
              return true;
            }

            if (event.pendingCompletePurchase) {
              await _repo.completePurchase(event.purchaseToken);
            }

            if (verified.entitlementJson != null) {
              await _entitlementCubit.applyServerPayload(
                verified.entitlementJson!,
              );
            } else {
              await _entitlementCubit.refresh();
            }

            if (_awaitingRestore) {
              _restoredDuringWindow = true;
            } else {
              safeEmit(
                SubscriptionPurchaseSuccess(
                  plans: state.plans,
                  isRestored: isRestored,
                ),
              );
              await loadPlans();
            }
            return true;
          },
        );

        if (handled) break;
      }
    } finally {
      _verifyingTokens.remove(event.purchaseToken);
    }
  }

  @override
  Future<void> close() async {
    _restoreTimeoutTimer?.cancel();
    await _billingSub?.cancel();
    return super.close();
  }
}
