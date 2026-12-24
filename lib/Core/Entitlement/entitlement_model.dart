import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';

enum AppFeature {
  analyticsDetails('analytics_details'),
  customerReviews('customer_reviews'),
  websiteTheme('website_theme'),
  promotionalBanners('promotional_banners'),
  bundleOffers('bundle_offers'),
  itemDiscounts('item_discounts'),
  qrPrintPdf('qr_print_pdf'),
  menuExport('menu_export'),
  multiLanguageMenu('multi_language_menu');

  const AppFeature(this.key);
  final String key;

  String localizedName(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return switch (this) {
      AppFeature.analyticsDetails => l10n.featureAnalyticsDetails,
      AppFeature.customerReviews => l10n.featureCustomerReviews,
      AppFeature.websiteTheme => l10n.featureWebsiteTheme,
      AppFeature.promotionalBanners => l10n.featurePromotionalBanners,
      AppFeature.bundleOffers => l10n.featureBundleOffers,
      AppFeature.itemDiscounts => l10n.featureItemDiscounts,
      AppFeature.qrPrintPdf => l10n.featureQrPrintPdf,
      AppFeature.menuExport => l10n.analyticsDetails,
      AppFeature.multiLanguageMenu => l10n.language,
    };
  }
}

enum PlanLimitKey {
  maxCategories('max_categories'),
  maxItems('max_items'),
  maxOffers('max_offers'),
  maxBanners('max_banners');

  const PlanLimitKey(this.key);
  final String key;

  String localizedName(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return switch (this) {
      PlanLimitKey.maxCategories => l10n.featureMenuCategories,
      PlanLimitKey.maxItems => l10n.featureMenuItems,
      PlanLimitKey.maxOffers => l10n.featureBundleOffers,
      PlanLimitKey.maxBanners => l10n.featurePromotionalBanners,
    };
  }
}

enum PlanBadgeType {
  pro,
  proTrial,
  freeLaunch,
  paymentIssue,
  expired,
  free,
}

class EntitlementModel {
  const EntitlementModel({
    required this.planId,
    required this.planCode,
    required this.tier,
    required this.source,
    required this.status,
    required this.isSubscribed,
    required this.isFreePromo,
    required this.showFreePromoBanner,
    required this.isExpired,
    required this.lastSubStatus,
    required this.autoRenewing,
    required this.features,
    required this.limits,
    required this.fetchedAt,
    this.freePromoEndsAt,
    this.lastSubEndedAt,
    this.expiresAt,
  });

  final String? planId;
  final String planCode;
  final String tier;
  final String source;
  final String status;
  final bool isSubscribed;
  final bool isFreePromo;
  final bool showFreePromoBanner;
  final bool isExpired;
  final String lastSubStatus;
  final bool autoRenewing;
  final DateTime? freePromoEndsAt;
  final DateTime? lastSubEndedAt;
  final DateTime? expiresAt;
  final Map<String, bool> features;
  final Map<String, int?> limits;
  final DateTime fetchedAt;

  /// Safe fallback when signed out or before first sync completes.
  factory EntitlementModel.freeFallback({DateTime? fetchedAt}) {
    return EntitlementModel(
      planId: null,
      planCode: 'free',
      tier: 'free',
      source: 'free',
      status: 'none',
      isSubscribed: false,
      isFreePromo: false,
      showFreePromoBanner: false,
      isExpired: false,
      lastSubStatus: 'none',
      autoRenewing: false,
      features: const {'qr_print_pdf': true, 'multi_language_menu': true},
      limits: const {
        'max_categories': 4,
        'max_items': 25,
        'max_offers': 0,
        'max_banners': 0,
      },
      fetchedAt: (fetchedAt ?? DateTime.now()).toUtc(),
    );
  }

  /// Schema-drift-safe parser: ignores unknown keys and safely defaults missing ones.
  factory EntitlementModel.fromJson(
    Map<String, dynamic> json, {
    DateTime? fetchedAt,
  }) {
    if (json.isEmpty) {
      return EntitlementModel.freeFallback(fetchedAt: fetchedAt);
    }

    final rawFeatures = json['features'];
    final parsedFeatures = <String, bool>{};
    if (rawFeatures is Map) {
      for (final entry in rawFeatures.entries) {
        if (entry.key is String && entry.value is bool) {
          parsedFeatures[entry.key as String] = entry.value as bool;
        }
      }
    }

    final rawLimits = json['limits'];
    final parsedLimits = <String, int?>{};
    if (rawLimits is Map) {
      for (final entry in rawLimits.entries) {
        if (entry.key is String) {
          final v = entry.value;
          parsedLimits[entry.key as String] = v is num ? v.toInt() : null;
        }
      }
    }

    return EntitlementModel(
      planId: json['plan_id'] as String?,
      planCode: (json['plan_code'] as String?) ?? 'free',
      tier: (json['tier'] as String?) ?? 'free',
      source: (json['source'] as String?) ?? 'free',
      status: (json['status'] as String?) ?? 'none',
      isSubscribed: json['is_subscribed'] == true,
      isFreePromo: json['is_free_promo'] == true,
      showFreePromoBanner: json['show_free_promo_banner'] == true,
      isExpired: json['is_expired'] == true,
      lastSubStatus: (json['last_sub_status'] as String?) ?? 'none',
      autoRenewing: json['auto_renewing'] == true,
      freePromoEndsAt: _parseDate(json['free_promo_ends_at']),
      lastSubEndedAt: _parseDate(json['last_sub_ended_at']),
      expiresAt: _parseDate(json['expires_at']),
      features: parsedFeatures,
      limits: parsedLimits,
      fetchedAt:
          fetchedAt?.toUtc() ??
          _parseDate(json['fetched_at']) ??
          DateTime.now().toUtc(),
    );
  }

  Map<String, dynamic> toJson() => {
    'plan_id': planId,
    'plan_code': planCode,
    'tier': tier,
    'source': source,
    'status': status,
    'is_subscribed': isSubscribed,
    'is_free_promo': isFreePromo,
    'show_free_promo_banner': showFreePromoBanner,
    'is_expired': isExpired,
    'last_sub_status': lastSubStatus,
    'auto_renewing': autoRenewing,
    'free_promo_ends_at': freePromoEndsAt?.toUtc().toIso8601String(),
    'last_sub_ended_at': lastSubEndedAt?.toUtc().toIso8601String(),
    'expires_at': expiresAt?.toUtc().toIso8601String(),
    'features': features,
    'limits': limits,
    'fetched_at': fetchedAt.toUtc().toIso8601String(),
  };

  String toJsonString() => jsonEncode(toJson());

  factory EntitlementModel.fromJsonString(String raw, {DateTime? fetchedAt}) {
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) {
      return EntitlementModel.fromJson(decoded, fetchedAt: fetchedAt);
    }
    return EntitlementModel.freeFallback(fetchedAt: fetchedAt);
  }

  static DateTime? _parseDate(dynamic value) {
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value)?.toUtc();
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Feature, Limit & Offline TTL Helpers
  // ---------------------------------------------------------------------------

  bool hasFeature(AppFeature feature) => features[feature.key] ?? false;

  bool hasFeatureKey(String key) => features[key] ?? false;

  /// Returns `null` when unlimited.
  int? limitOf(PlanLimitKey key) => limits[key.key];

  bool isAtLimit(PlanLimitKey key, int currentCount) {
    final maxAllowed = limitOf(key);
    if (maxAllowed == null) return false;
    return currentCount >= maxAllowed;
  }

  /// Offline TTL rule: trust cached entitlement for up to 72 hours OR until
  /// `expiresAt + 3 days` (whichever comes first).
  bool isOfflineCacheValid([DateTime? now]) {
    final current = (now ?? DateTime.now()).toUtc();
    final ttlLimit = fetchedAt.toUtc().add(const Duration(hours: 72));
    if (current.isAfter(ttlLimit)) return false;

    final expiry = expiresAt ?? freePromoEndsAt;
    if (expiry != null) {
      final expiryWithGrace = expiry.toUtc().add(const Duration(days: 3));
      if (current.isAfter(expiryWithGrace)) return false;
    }
    return true;
  }

  bool get isOnHold => lastSubStatus == 'on_hold' && !isSubscribed;
  bool get isInGracePeriod => isSubscribed && status == 'grace_period';
  bool get hasPaymentIssue => isInGracePeriod || isOnHold;
  bool get isProTier => tier != 'free' && tier != 'none';
  bool get hasPlaySubscriptionHistory =>
      source == 'google_play' || lastSubStatus != 'none';

  /// Earliest upcoming timestamp when this entitlement might expire/change.
  DateTime? get nextCutoffTimestamp {
    final now = DateTime.now().toUtc();
    final candidates = <DateTime>[
      if (expiresAt != null && expiresAt!.isAfter(now)) expiresAt!,
      if (freePromoEndsAt != null && freePromoEndsAt!.isAfter(now))
        freePromoEndsAt!,
    ];
    if (candidates.isEmpty) return null;
    candidates.sort();
    return candidates.first;
  }

  PlanBadgeType get badgeType {
    if (hasPaymentIssue) return PlanBadgeType.paymentIssue;
    if (isSubscribed && status == 'trialing') return PlanBadgeType.proTrial;
    if (isSubscribed) return PlanBadgeType.pro;
    if (isFreePromo) return PlanBadgeType.freeLaunch;
    if (isExpired) return PlanBadgeType.expired;
    return PlanBadgeType.free;
  }

  String badgeLabel(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return switch (badgeType) {
      PlanBadgeType.pro => l10n.planBadgePro,
      PlanBadgeType.proTrial => l10n.planBadgeProTrial,
      PlanBadgeType.freeLaunch => l10n.planBadgeFreeLaunch,
      PlanBadgeType.paymentIssue => l10n.planBadgePaymentIssue,
      PlanBadgeType.expired => l10n.planBadgeExpired,
      PlanBadgeType.free => l10n.planBadgeFree,
    };
  }

  /// Localized compact status/expiry line for Profile tile & CurrentPlanCard.
  String statusSubtitle(BuildContext context) {
    final l10n = AppLocalization.of(context);
    if (hasPaymentIssue) {
      return l10n.subscriptionPaymentOnHoldShort;
    }
    if (isSubscribed) {
      final end = expiresAt;
      if (status == 'trialing' && end != null) {
        return l10n.subscriptionTrialEndsOn(
          AppLocalization.formatDate(end, context: context),
        );
      }
      if (end != null) {
        final formatted = AppLocalization.formatDate(end, context: context);
        return autoRenewing
            ? l10n.subscriptionRenewsOn(formatted)
            : l10n.subscriptionExpiresOn(formatted);
      }
      return l10n.planBadgePro;
    }
    if (isFreePromo) {
      if (freePromoEndsAt != null) {
        return l10n.subscriptionFreePromoUntil(
          AppLocalization.formatDate(freePromoEndsAt!, context: context),
        );
      }
      return l10n.subscriptionFreePromoActive;
    }
    if (isExpired) {
      if (lastSubEndedAt != null) {
        return l10n.subscriptionExpiredOn(
          AppLocalization.formatDate(lastSubEndedAt!, context: context),
        );
      }
      return l10n.planBadgeExpired;
    }
    return l10n.subscriptionUpgradeToPro;
  }
}
