import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resto_qr/Core/Database/app_database.dart';
import 'package:resto_qr/Core/Database/cache_keys.dart';
import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Menu/Models/category_model.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/Models/offer_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  late AppDatabase db;
  late CacheManager cache;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    cache = CacheManager.forTesting(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Profile caching', () {
    test('stores, retrieves, invalidates, and wipes on user switch', () async {
      final user1 = UserModel(
        id: 'user-1',
        userName: 'Alice',
        email: 'alice@resto.com',
        phone: '+201001234567',
        restaurantID: 'rest-1',
        restaurantName: 'Sora Ramen',
        restaurantAddress: '248 Pine St',
        restaurantLogoURL: 'https://cdn.example.com/logo.png',
        menuId: 'menu-1',
        menuUrl: 'https://restoqr.app/sora',
        lat: 30.0444,
        lng: 31.2357,
        opensAt: '09:00',
        closesAt: '23:00',
      );

      await cache.onProfileSaved(user1);
      expect(await cache.isProfileValid('user-1'), isTrue);

      final loaded = await db.getCachedProfile('user-1');
      expect(loaded, isNotNull);
      expect(loaded!.restaurantName, 'Sora Ramen');
      expect(loaded.opensAt, '09:00');
      expect(loaded.closesAt, '23:00');
      expect(loaded.lat, 30.0444);

      // Seed category for user-1, then switch to user-2
      await db.replaceCategories(
        menuId: 'menu-1',
        categories: [
          CategoryModel(
            id: 'cat-1',
            menuID: 'menu-1',
            name: 'Ramen',
            imageURL: 'https://cdn.example.com/ramen.png',
            createdAt: DateTime.utc(2026, 1, 1),
            itemsCount: 2,
          ),
        ],
      );
      expect(await cache.isCategoriesValid('menu-1'), isTrue);

      final user2 = user1.copyWith(id: 'user-2', email: 'bob@resto.com');
      await cache.onProfileSaved(user2);

      // Previous user's cache must be wiped completely
      expect(await db.getCachedProfile('user-1'), isNull);
      expect(await cache.isCategoriesValid('menu-1'), isFalse);
      expect(await cache.isProfileValid('user-2'), isTrue);
    });
  });

  group('Categories, Items, and cross-entity invalidation', () {
    test('empty list caches as valid and avoids redundant refetches', () async {
      await db.replaceCategories(menuId: 'menu-empty', categories: const []);

      expect(await cache.isCategoriesValid('menu-empty'), isTrue);
      expect(await db.getCachedCategories('menu-empty'), isEmpty);
    });

    test(
      'item add/update/delete syncs category counts and invalidates offers',
      () async {
        final cat = CategoryModel(
          id: 'cat-1',
          menuID: 'menu-1',
          name: 'Drinks',
          imageURL: 'https://cdn.example.com/drinks.png',
          createdAt: DateTime.utc(2026, 1, 1),
          itemsCount: 0,
        );
        await db.replaceCategories(menuId: 'menu-1', categories: [cat]);
        await db.replaceOffers(menuId: 'menu-1', offers: const []);
        expect(await cache.isOffersValid('menu-1'), isTrue);

        final item = ItemModel(
          id: 'item-1',
          categoryID: 'cat-1',
          restaurantID: 'rest-1',
          ownerID: 'user-1',
          name: 'Matcha Latte',
          description: 'Iced ceremonial matcha',
          price: '65',
          imageURL: ['https://cdn.example.com/matcha.png'],
          isVisible: true,
          viewsCount: 15,
          ingredients: ['Matcha', 'Oat Milk'],
          createdAt: DateTime.utc(2026, 2, 1),
        );

        await cache.onItemAdded(categoryId: 'cat-1', item: item);

        final catsAfterAdd = await db.getCachedCategories('menu-1');
        expect(catsAfterAdd.single.itemsCount, 1);

        // Seed an offer referencing item-1
        await db.replaceOffers(
          menuId: 'menu-1',
          offers: [
            OfferModel(
              id: 7,
              menuId: 'menu-1',
              restaurantId: 'rest-1',
              ownerId: 'user-1',
              items: [item],
              name: 'Matcha Deal',
              description: 'Special matcha offer',
              price: '55',
              imageUrl: 'https://cdn.example.com/deal.png',
              createdAt: DateTime.utc(2026, 2, 2),
            ),
          ],
        );

        // Updating item syncs embedded item directly in Drift CachedOffers (no refetch needed!)
        await cache.onItemUpdated(
          categoryId: 'cat-1',
          item: item.copyWith(price: '70', name: 'Iced Matcha Latte'),
        );
        expect(await cache.isOffersValid('menu-1'), isTrue);
        final offerAfterUpdate = (await db.getCachedOffers('menu-1')).single;
        expect(offerAfterUpdate.items.single.price, '70');
        expect(offerAfterUpdate.items.single.name, 'Iced Matcha Latte');

        final storedItem = (await db.getCachedItemsByCategory('cat-1')).single;
        expect(storedItem.price, '70');
        expect(storedItem.ingredients, ['Matcha', 'Oat Milk']);

        // Deleting item decrements category itemsCount back to 0 and invalidates offers
        await cache.onItemDeleted(
          categoryId: 'cat-1',
          itemId: 'item-1',
          restaurantId: 'rest-1',
        );
        final catsAfterDelete = await db.getCachedCategories('menu-1');
        expect(catsAfterDelete.single.itemsCount, 0);
        expect(await db.getCachedItemsByCategory('cat-1'), isEmpty);
        expect(await cache.isOffersValid('menu-1'), isFalse);
      },
    );

    test(
      'allItems cache satisfies category lookups and strips expired discounts',
      () async {
        final pastExpiry = DateTime.now().subtract(const Duration(hours: 2));
        final futureExpiry = DateTime.now().add(const Duration(days: 3));

        final items = [
          ItemModel(
            id: 'item-a',
            categoryID: 'cat-a',
            restaurantID: 'rest-1',
            ownerID: 'user-1',
            name: 'Gyoza',
            description: 'Pan-seared dumplings',
            price: '80',
            imageURL: ['https://cdn.example.com/gyoza.png'],
            isVisible: true,
            viewsCount: 50,
            discount: '60',
            discountPercent: '25',
            expiresAt: pastExpiry,
            createdAt: DateTime.utc(2026, 2, 1),
          ),
          ItemModel(
            id: 'item-b',
            categoryID: 'cat-b',
            restaurantID: 'rest-1',
            ownerID: 'user-1',
            name: 'Tonkotsu Ramen',
            description: 'Rich pork broth',
            price: '160',
            imageURL: ['https://cdn.example.com/ramen.png'],
            isVisible: true,
            viewsCount: 120,
            discount: '140',
            discountPercent: '12',
            expiresAt: futureExpiry,
            createdAt: DateTime.utc(2026, 2, 2),
          ),
        ];

        await db.replaceAllItems(restaurantId: 'rest-1', items: items);

        // Even categories never fetched directly are satisfied by allItems
        expect(
          await cache.isCategoryItemsValid(
            categoryId: 'cat-a',
            restaurantId: 'rest-1',
          ),
          isTrue,
        );
        expect(
          await cache.isCategoryItemsValid(
            categoryId: 'cat-empty',
            restaurantId: 'rest-1',
          ),
          isTrue,
        );

        final catAItems = await db.getCachedItemsByCategory('cat-a');
        expect(catAItems.single.discount, isNull);
        expect(catAItems.single.expiresAt, isNull);

        final catBItems = await db.getCachedItemsByCategory('cat-b');
        expect(catBItems.single.discount, '140');

        final top = await db.getCachedTopItems('rest-1', limit: 1);
        expect(top.single.id, 'item-b');

        // Also mark cat-b individually cached to verify deleting cat-a keeps cat-b valid
        await db.replaceCategoryItems(categoryId: 'cat-b', items: [items[1]]);
        expect(await db.isCacheValid(CacheKeys.itemsByCategory('cat-b')), isTrue);

        // Deleting category cascades to its items and invalidates allItems, keeping cat-b valid
        await cache.onCategoryDeleted(
          categoryId: 'cat-a',
          menuId: 'menu-1',
        );
        expect(await db.getCachedItemsByCategory('cat-a'), isEmpty);
        expect(await cache.isAllItemsValid('rest-1'), isFalse);
        expect(await db.isCacheValid(CacheKeys.itemsByCategory('cat-b')), isTrue);
      },
    );
  });

  group('Offers & Banners caching', () {
    test('roundtrips OfferModel with embedded ItemModel list cleanly', () async {
      final embeddedItem = ItemModel(
        id: 'item-1',
        categoryID: 'cat-1',
        restaurantID: 'rest-1',
        ownerID: 'user-1',
        name: 'Katsu Curry',
        description: 'Crispy chicken katsu',
        price: '150',
        imageURL: ['https://cdn.example.com/katsu.png'],
        isVisible: true,
        viewsCount: 30,
        createdAt: DateTime.utc(2026, 3, 1),
      );

      final offer = OfferModel(
        id: 42,
        menuId: 'menu-1',
        restaurantId: 'rest-1',
        ownerId: 'user-1',
        items: [embeddedItem],
        name: 'Lunch Combo',
        description: 'Katsu + Drink',
        price: '180',
        imageUrl: 'https://cdn.example.com/combo.png',
        isVisible: true,
        viewsCount: 12,
        createdAt: DateTime.utc(2026, 3, 2),
      );

      await db.replaceOffers(menuId: 'menu-1', offers: [offer]);
      expect(await cache.isOffersValid('menu-1'), isTrue);

      final loaded = (await db.getCachedOffers('menu-1')).single;
      expect(loaded.id, 42);
      expect(loaded.items.length, 1);
      expect(loaded.items.single.name, 'Katsu Curry');
      expect(loaded.items.single.imageURL, [
        'https://cdn.example.com/katsu.png',
      ]);

      await cache.onOfferVisibilityChanged(offerId: 42, isVisible: false);
      expect((await db.getCachedOffers('menu-1')).single.isVisible, isFalse);

      await cache.onOfferDeleted(42);
      expect(await db.getCachedOffers('menu-1'), isEmpty);
    });

    test('filters active non-expired banners and emits updates', () async {
      final now = DateTime.now();
      final banners = [
        BannerModel(
          id: 'b-active',
          menuId: 'menu-1',
          imageUrl: 'https://cdn.example.com/b1.png',
          isLive: true,
          interactions: 10,
          createdAt: now,
          expiresAt: now.add(const Duration(days: 5)),
        ),
        BannerModel(
          id: 'b-expired',
          menuId: 'menu-1',
          imageUrl: 'https://cdn.example.com/b2.png',
          isLive: true,
          interactions: 4,
          createdAt: now.subtract(const Duration(days: 10)),
          expiresAt: now.subtract(const Duration(hours: 1)),
        ),
        BannerModel(
          id: 'b-paused',
          menuId: 'menu-1',
          imageUrl: 'https://cdn.example.com/b3.png',
          isLive: false,
          interactions: 2,
          createdAt: now.subtract(const Duration(days: 1)),
          expiresAt: now.add(const Duration(days: 5)),
        ),
      ];

      await db.replaceBanners(menuId: 'menu-1', banners: banners);
      expect(await cache.isBannersValid('menu-1'), isTrue);

      final active = await db.getCachedActiveBanners('menu-1');
      expect(active.map((b) => b.id), ['b-active']);

      final events = <CacheChangeEvent>[];
      final sub = cache.events.listen(events.add);

      await cache.onBannerLiveToggled(
        bannerId: 'b-paused',
        isLive: true,
        menuId: 'menu-1',
      );
      await Future<void>.delayed(Duration.zero);

      final updatedActive = await db.getCachedActiveBanners('menu-1');
      expect(updatedActive.map((b) => b.id), containsAll(['b-active', 'b-paused']));
      expect(events.any((e) => e.entityType == CacheEntity.banners), isTrue);

      await sub.cancel();
    });
  });

  group('Coalescing and clearAll', () {
    test('coalesce deduplicates concurrent in-flight calls', () async {
      var calls = 0;
      Future<int> loader() async {
        calls++;
        await Future<void>.delayed(const Duration(milliseconds: 25));
        return 99;
      }

      final results = await Future.wait([
        cache.coalesce('k1', loader),
        cache.coalesce('k1', loader),
        cache.coalesce('k1', loader),
      ]);

      expect(results, [99, 99, 99]);
      expect(calls, 1);
    });

    test('clearAll wipes all 6 tables, invalidates keys, and coalesces concurrent calls', () async {
      final now = DateTime.now();
      await cache.onProfileSaved(
        const UserModel(
          id: 'user-1',
          userName: 'Alice',
          email: 'alice@resto.com',
          phone: '+201001234567',
          restaurantID: 'rest-1',
          restaurantName: 'Sora',
          restaurantAddress: 'Main St',
          menuId: 'menu-1',
          lat: 0,
          lng: 0,
        ),
      );
      await db.replaceCategories(
        menuId: 'menu-1',
        categories: [
          CategoryModel(
            id: 'cat-1',
            menuID: 'menu-1',
            name: 'Ramen',
            imageURL: 'https://cdn.example.com/r.png',
            createdAt: now,
          ),
        ],
      );
      await db.replaceAllItems(
        restaurantId: 'rest-1',
        items: [
          ItemModel(
            id: 'item-1',
            categoryID: 'cat-1',
            restaurantID: 'rest-1',
            ownerID: 'user-1',
            name: 'Shoyu',
            description: 'Classic',
            price: '120',
            imageURL: ['https://cdn.example.com/s.png'],
            isVisible: true,
            createdAt: now,
          ),
        ],
      );
      await db.replaceOffers(menuId: 'menu-1', offers: const []);
      await db.replaceBanners(
        menuId: 'menu-1',
        banners: [
          BannerModel(
            id: 'b-1',
            menuId: 'menu-1',
            imageUrl: 'https://cdn.example.com/b.png',
            isLive: true,
            interactions: 1,
            createdAt: now,
          ),
        ],
      );

      final clearedEvents = <CacheChangeEvent>[];
      final sub = cache.events.listen((e) {
        if (e.type == CacheChangeType.cleared) clearedEvents.add(e);
      });

      // Simulate LoginRepo.logout() + AuthChangeEvent.signedOut firing together
      await Future.wait([cache.clearAll(), cache.clearAll()]);
      await Future<void>.delayed(Duration.zero);

      expect(await cache.isProfileValid('user-1'), isFalse);
      expect(await cache.isCategoriesValid('menu-1'), isFalse);
      expect(await cache.isAllItemsValid('rest-1'), isFalse);
      expect(await cache.isOffersValid('menu-1'), isFalse);
      expect(await cache.isBannersValid('menu-1'), isFalse);

      expect(await db.getCachedProfile('user-1'), isNull);
      expect(await db.getCachedCategories('menu-1'), isEmpty);
      expect(await db.getCachedAllItems('rest-1'), isEmpty);
      expect(await db.getCachedOffers('menu-1'), isEmpty);
      expect(await db.getCachedBanners('menu-1'), isEmpty);
      expect(clearedEvents.length, 1);

      await sub.cancel();
    });

    test('handleAuthState wipes cache when session is null', () async {
      await db.replaceOffers(menuId: 'menu-1', offers: const []);
      expect(await cache.isOffersValid('menu-1'), isTrue);

      await cache.handleAuthState(
        event: AuthChangeEvent.initialSession,
        session: null,
      );

      expect(await cache.isOffersValid('menu-1'), isFalse);
    });
  });

  group('Comments / Reviews caching (with user_phone)', () {
    test(
      'caches comments with userPhone, supports star filters, summary, and clearAll',
      () async {
        final now = DateTime.now();
        final reviews = [
          ReviewModel(
            id: '101',
            reviewerName: 'Nadia K.',
            userPhone: '+201001112233',
            rating: 5,
            comment: 'Amazing ramen!',
            createdAt: now,
          ),
          ReviewModel(
            id: '102',
            reviewerName: 'Omar H.',
            userPhone: null,
            rating: 4,
            comment: 'Great atmosphere.',
            createdAt: now.subtract(const Duration(hours: 2)),
          ),
        ];

        final pageKey = CacheKeys.commentsPage(
          restaurantId: 'rest-1',
          offset: 0,
          limit: 20,
        );

        await db.upsertCommentsPage(
          restaurantId: 'rest-1',
          pageKey: pageKey,
          reviews: reviews,
          markAllComplete: true,
        );

        expect(await cache.isAllCommentsValid('rest-1'), isTrue);
        expect(
          await cache.isCommentsPageValid(
            restaurantId: 'rest-1',
            offset: 0,
            limit: 5,
          ),
          isTrue,
        );

        final loaded = await db.getCachedCommentsPage(
          restaurantId: 'rest-1',
          offset: 0,
          limit: 20,
        );
        expect(loaded.length, 2);
        expect(loaded.first.userPhone, '+201001112233');
        expect(loaded.last.userPhone, isNull);

        final fiveStar = await db.getCachedCommentsPage(
          restaurantId: 'rest-1',
          offset: 0,
          limit: 20,
          starFilter: 5,
        );
        expect(fiveStar.length, 1);
        expect(fiveStar.single.id, '101');

        final summary = await db.getCachedRatingSummary('rest-1');
        expect(summary.totalReviews, 2);
        expect(summary.averageRating, 4.5);
        expect(summary.starCounts[5], 1);
        expect(summary.starCounts[4], 1);

        await cache.clearAll();
        expect(await cache.isAllCommentsValid('rest-1'), isFalse);
        expect(
          await db.getCachedCommentsPage(
            restaurantId: 'rest-1',
            offset: 0,
            limit: 20,
          ),
          isEmpty,
        );
      },
    );
  });
}
