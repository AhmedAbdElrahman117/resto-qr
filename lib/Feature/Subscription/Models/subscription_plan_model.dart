class SubscriptionPlanModel {
  const SubscriptionPlanModel({
    required this.id,
    required this.code,
    required this.tier,
    required this.displayName,
    this.description,
    required this.provider,
    this.productId,
    this.basePlanId,
    this.billingPeriodMonths,
    required this.limits,
    required this.sortOrder,
    required this.isPurchasable,
    required this.isEnabled,
    required this.enabledFeatures,
    this.display = const {},
  });

  final String id;
  final String code;
  final String tier;
  final String displayName;
  final String? description;
  final String provider;
  final String? productId;
  final String? basePlanId;
  final int? billingPeriodMonths;
  final Map<String, int?> limits;
  final int sortOrder;
  final bool isPurchasable;
  final bool isEnabled;
  final Set<String> enabledFeatures;
  final Map<String, dynamic> display;

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    final rawLimits = json['limits'];
    final parsedLimits = <String, int?>{};
    if (rawLimits is Map) {
      for (final e in rawLimits.entries) {
        if (e.key is String) {
          final v = e.value;
          parsedLimits[e.key as String] = v is num ? v.toInt() : null;
        }
      }
    }

    final features = <String>{};
    final rawPlanFeatures = json['plan_features'];
    if (rawPlanFeatures is List) {
      for (final row in rawPlanFeatures) {
        if (row is Map && row['is_enabled'] == true) {
          final key = row['feature_key'];
          if (key is String) features.add(key);
        }
      }
    }

    return SubscriptionPlanModel(
      id: json['id'].toString(),
      code: (json['code'] as String?) ?? '',
      tier: (json['tier'] as String?) ?? 'pro',
      displayName: (json['display_name'] as String?) ?? '',
      description: json['description'] as String?,
      provider: (json['provider'] as String?) ?? 'google_play',
      productId: json['product_id'] as String?,
      basePlanId: json['base_plan_id'] as String?,
      billingPeriodMonths: (json['billing_period_months'] as num?)?.toInt(),
      limits: parsedLimits,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      isPurchasable: json['is_purchasable'] == true,
      isEnabled: json['is_enabled'] != false,
      enabledFeatures: features,
      display: json['display'] is Map
          ? Map<String, dynamic>.from(json['display'] as Map)
          : const {},
    );
  }
}

/// Normalized Play Store offer decoupled from `in_app_purchase` plugin types.
class PlayStoreOffer {
  const PlayStoreOffer({
    required this.productId,
    required this.basePlanId,
    this.offerId,
    required this.offerToken,
    required this.formattedPrice,
    required this.rawPrice,
    required this.currencyCode,
    required this.hasFreeTrial,
  });

  final String productId;
  final String basePlanId;
  final String? offerId;
  final String offerToken;
  final String formattedPrice;
  final double rawPrice;
  final String currencyCode;
  final bool hasFreeTrial;
}

class PlanOfferModel {
  const PlanOfferModel({
    required this.plan,
    this.storeOffer,
    required this.isCurrentPlan,
  });

  final SubscriptionPlanModel plan;
  final PlayStoreOffer? storeOffer;
  final bool isCurrentPlan;

  bool get isYearly => (plan.billingPeriodMonths ?? 0) >= 12;
  bool get hasFreeTrial => storeOffer?.hasFreeTrial ?? false;
  String? get formattedPrice => storeOffer?.formattedPrice;
}
