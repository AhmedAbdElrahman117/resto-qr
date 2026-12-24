import 'package:resto_qr/Feature/Subscription/Models/subscription_plan_model.dart';

abstract class SubscriptionState {
  const SubscriptionState({this.plans = const []});
  final List<PlanOfferModel> plans;
}

class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial({super.plans});
}

class SubscriptionLoadingPlans extends SubscriptionState {
  const SubscriptionLoadingPlans({super.plans});
}

class SubscriptionPlansLoaded extends SubscriptionState {
  const SubscriptionPlansLoaded({required super.plans});
}

class SubscriptionPurchasing extends SubscriptionState {
  const SubscriptionPurchasing({
    required super.plans,
    this.activePlanCode,
  });
  final String? activePlanCode;
}

class SubscriptionPaymentPending extends SubscriptionState {
  const SubscriptionPaymentPending({required super.plans});
}

class SubscriptionPurchaseSuccess extends SubscriptionState {
  const SubscriptionPurchaseSuccess({
    required super.plans,
    this.isRestored = false,
  });
  final bool isRestored;
}

class SubscriptionRestoreCompleted extends SubscriptionState {
  const SubscriptionRestoreCompleted({
    required super.plans,
    required this.restoredAny,
  });
  final bool restoredAny;
}

class SubscriptionError extends SubscriptionState {
  const SubscriptionError({
    required super.plans,
    required this.message,
  });
  final String message;
}
