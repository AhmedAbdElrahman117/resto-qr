import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resto_qr/Core/Database/app_database.dart';
import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Feature/Subscription/Models/subscription_plan_model.dart';

void main() {
  group('EntitlementModel parsing & schema drift safety', () {
    test('parses complete active Pro payload', () {
      final now = DateTime.utc(2026, 12, 24, 12, 0);
      final expires = DateTime.utc(2027, 1, 24, 12, 0);

      final model = EntitlementModel.fromJson(
        {
          'plan_id': 'plan-uuid-1',
          'plan_code': 'pro_monthly',
          'tier': 'pro',
          'source': 'google_play',
          'status': 'active',
          'is_subscribed': true,
          'is_free_promo': false,
          'show_free_promo_banner': false,
          'is_expired': false,
          'last_sub_status': 'active',
          'auto_renewing': true,
          'expires_at': expires.toIso8601String(),
          'features': {
            'analytics_details': true,
            'website_theme': true,
            'bundle_offers': true,
            'future_unknown_flag': true,
            'malformed_flag': 'not_a_bool',
          },
          'limits': {
            'max_categories': null,
            'max_items': null,
            'max_offers': 20,
            'max_banners': 10,
          },
        },
        fetchedAt: now,
      );

      expect(model.planCode, 'pro_monthly');
      expect(model.badgeType, PlanBadgeType.pro);
      expect(model.hasFeature(AppFeature.analyticsDetails), isTrue);
      expect(model.hasFeature(AppFeature.websiteTheme), isTrue);
      expect(model.hasFeature(AppFeature.itemDiscounts), isFalse);
      expect(model.hasFeatureKey('future_unknown_flag'), isTrue);
      expect(model.hasFeatureKey('malformed_flag'), isFalse);
      expect(model.limitOf(PlanLimitKey.maxCategories), isNull);
      expect(model.isAtLimit(PlanLimitKey.maxCategories, 999), isFalse);
      expect(model.limitOf(PlanLimitKey.maxOffers), 20);
      expect(model.isAtLimit(PlanLimitKey.maxOffers, 19), isFalse);
      expect(model.isAtLimit(PlanLimitKey.maxOffers, 20), isTrue);
    });

    test('handles empty or partial payload without crashing', () {
      final empty = EntitlementModel.fromJson(const {});
      expect(empty.planCode, 'free');
      expect(empty.badgeType, PlanBadgeType.free);
      expect(empty.hasFeature(AppFeature.analyticsDetails), isFalse);

      final partial = EntitlementModel.fromJson({
        'plan_code': 'free',
        'features': 'unexpected_type',
        'limits': 123,
      });
      expect(partial.planCode, 'free');
      expect(partial.features, isEmpty);
      expect(partial.limits, isEmpty);
    });

    test('maps all 6 PlanBadgeType states accurately', () {
      EntitlementModel make({
        bool isSubscribed = false,
        String status = 'none',
        bool isFreePromo = false,
        bool isExpired = false,
        String lastSubStatus = 'none',
      }) {
        return EntitlementModel.fromJson({
          'plan_code': isSubscribed ? 'pro_monthly' : 'free',
          'tier': (isSubscribed || isFreePromo) ? 'pro' : 'free',
          'source': isSubscribed ? 'google_play' : (isFreePromo ? 'free_promo' : 'free'),
          'status': status,
          'is_subscribed': isSubscribed,
          'is_free_promo': isFreePromo,
          'is_expired': isExpired,
          'last_sub_status': lastSubStatus,
        });
      }

      expect(make(isSubscribed: true, status: 'active').badgeType, PlanBadgeType.pro);
      expect(make(isSubscribed: true, status: 'trialing').badgeType, PlanBadgeType.proTrial);
      expect(make(isFreePromo: true).badgeType, PlanBadgeType.freeLaunch);
      expect(make(isSubscribed: true, status: 'grace_period').badgeType, PlanBadgeType.paymentIssue);
      expect(make(isExpired: true, lastSubStatus: 'on_hold').badgeType, PlanBadgeType.paymentIssue);
      expect(make(isExpired: true, lastSubStatus: 'expired').badgeType, PlanBadgeType.expired);
      expect(make().badgeType, PlanBadgeType.free);
    });

    test('enforces 72h offline TTL and expiresAt + 3d cap', () {
      final fetchedAt = DateTime.utc(2026, 12, 20, 10, 0);
      final model = EntitlementModel.fromJson(
        {
          'plan_code': 'pro_monthly',
          'tier': 'pro',
          'source': 'google_play',
          'status': 'active',
          'is_subscribed': true,
          'expires_at': DateTime.utc(2027, 1, 10, 10, 0).toIso8601String(),
        },
        fetchedAt: fetchedAt,
      );

      // 71 hours later -> still valid
      expect(model.isOfflineCacheValid(fetchedAt.add(const Duration(hours: 71))), isTrue);
      // 73 hours later -> expired offline TTL
      expect(model.isOfflineCacheValid(fetchedAt.add(const Duration(hours: 73))), isFalse);

      // Short expiry: expires in 1 day -> invalid after 4 days (1 + 3d), even if re-fetched recently
      final nearExpiry = EntitlementModel.fromJson(
        {
          'plan_code': 'pro_monthly',
          'tier': 'pro',
          'source': 'google_play',
          'status': 'active',
          'is_subscribed': true,
          'expires_at': DateTime.utc(2026, 12, 20, 12, 0).toIso8601String(),
        },
        fetchedAt: DateTime.utc(2026, 12, 23, 10, 0),
      );
      expect(
        nearExpiry.isOfflineCacheValid(DateTime.utc(2026, 12, 23, 13, 0)),
        isFalse,
      );
    });
  });

  group('Drift CachedEntitlements persistence', () {
    late AppDatabase db;
    late CacheManager cache;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      cache = CacheManager.forTesting(db);
    });

    tearDown(() async {
      await db.close();
    });

    test('upserts, loads, and wipes entitlement cache on sign-out', () async {
      final now = DateTime.utc(2026, 12, 24, 15, 0);
      final original = EntitlementModel.fromJson(
        {
          'plan_code': 'pro_yearly',
          'tier': 'pro',
          'source': 'google_play',
          'status': 'active',
          'is_subscribed': true,
          'auto_renewing': true,
          'expires_at': DateTime.utc(2027, 12, 24).toIso8601String(),
          'features': {'analytics_details': true, 'website_theme': true},
          'limits': {'max_categories': null, 'max_items': null},
        },
        fetchedAt: now,
      );

      await db.upsertEntitlement(
        userId: 'user-1',
        entitlementJson: original.toJsonString(),
        fetchedAt: now,
      );

      final row = await db.getCachedEntitlementRow('user-1');
      expect(row, isNotNull);

      final restored = EntitlementModel.fromJsonString(
        row!.entitlementJson,
        fetchedAt: row.fetchedAt,
      );
      expect(restored.planCode, 'pro_yearly');
      expect(restored.isSubscribed, isTrue);
      expect(restored.hasFeature(AppFeature.analyticsDetails), isTrue);

      await cache.clearAll();
      expect(await db.getCachedEntitlementRow('user-1'), isNull);
    });
  });

  group('SubscriptionPlanModel parsing', () {
    test('parses Supabase subscription_plans with nested plan_features', () {
      final plan = SubscriptionPlanModel.fromJson({
        'id': 'plan-1',
        'code': 'pro_yearly',
        'tier': 'pro',
        'display_name': 'Pro Yearly',
        'description': 'Best value for restaurants',
        'provider': 'google_play',
        'product_id': 'restoqr_pro',
        'base_plan_id': 'yearly',
        'billing_period_months': 12,
        'limits': {'max_categories': null, 'max_offers': 50},
        'sort_order': 2,
        'is_purchasable': true,
        'is_enabled': true,
        'plan_features': [
          {'feature_key': 'analytics_details', 'is_enabled': true},
          {'feature_key': 'website_theme', 'is_enabled': true},
          {'feature_key': 'menu_export', 'is_enabled': false},
        ],
      });

      expect(plan.code, 'pro_yearly');
      expect(plan.billingPeriodMonths, 12);
      expect(plan.enabledFeatures, containsAll(['analytics_details', 'website_theme']));
      expect(plan.enabledFeatures, isNot(contains('menu_export')));
      expect(plan.limits['max_categories'], isNull);
      expect(plan.limits['max_offers'], 50);
    });
  });
}
