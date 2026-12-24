import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:resto_qr/Core/Database/cache_keys.dart';
import 'package:resto_qr/Core/Database/converters.dart';
import 'package:resto_qr/Core/Database/mappers.dart';
import 'package:resto_qr/Core/Database/tables.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Menu/Models/category_model.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/Models/offer_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    CacheMetadata,
    CachedProfiles,
    CachedCategories,
    CachedItems,
    CachedOffers,
    CachedBanners,
    CachedComments,
    CachedEntitlements,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase._internal() : super(_openConnection());

  /// Injectable constructor for unit tests (e.g. `NativeDatabase.memory()`).
  AppDatabase.forTesting(super.executor);

  static AppDatabase? _instance;

  static AppDatabase get instance => _instance ??= AppDatabase._internal();

  factory AppDatabase() => instance;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'resto_qr_cache');
  }

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(cachedComments);
      }
      if (from < 3) {
        await m.createTable(cachedEntitlements);
      }
    },
    beforeOpen: (details) async {
      try {
        await customStatement('PRAGMA journal_mode = WAL;');
        await customStatement('PRAGMA synchronous = NORMAL;');
      } catch (_) {
        // Ignore on backends/in-memory DBs where WAL is unsupported.
      }
    },
  );

  // ---------------------------------------------------------------------------
  // Cache Metadata & Validity
  // ---------------------------------------------------------------------------

  Future<bool> isCacheValid(String key) async {
    final row = await (select(
      cacheMetadata,
    )..where((t) => t.cacheKey.equals(key))).getSingleOrNull();
    return row?.isValid ?? false;
  }

  Future<void> markCacheValid({
    required String key,
    required String entityType,
    required String scopeId,
  }) async {
    final existing = await (select(
      cacheMetadata,
    )..where((t) => t.cacheKey.equals(key))).getSingleOrNull();

    await into(cacheMetadata).insertOnConflictUpdate(
      CacheMetadataCompanion(
        cacheKey: Value(key),
        entityType: Value(entityType),
        scopeId: Value(scopeId),
        isValid: const Value(true),
        version: Value((existing?.version ?? 0) + 1),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> invalidateKey(String key) async {
    await (update(cacheMetadata)..where((t) => t.cacheKey.equals(key))).write(
      CacheMetadataCompanion(
        isValid: const Value(false),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> invalidateEntity(String entityType) async {
    await (update(
      cacheMetadata,
    )..where((t) => t.entityType.equals(entityType))).write(
      CacheMetadataCompanion(
        isValid: const Value(false),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> invalidateByScope({
    required String entityType,
    required String scopeId,
  }) async {
    await (update(cacheMetadata)..where(
          (t) => t.entityType.equals(entityType) & t.scopeId.equals(scopeId),
        ))
        .write(
          CacheMetadataCompanion(
            isValid: const Value(false),
            updatedAt: Value(DateTime.now().toUtc()),
          ),
        );
  }

  // ---------------------------------------------------------------------------
  // Profile Cache
  // ---------------------------------------------------------------------------

  Future<UserModel?> getCachedProfile(String userId) async {
    final row = await (select(
      cachedProfiles,
    )..where((t) => t.id.equals(userId))).getSingleOrNull();
    return row?.toModel();
  }

  Future<UserModel?> getLatestCachedProfile() async {
    final row = await (select(cachedProfiles)..limit(1)).getSingleOrNull();
    return row?.toModel();
  }

  Future<void> upsertProfile(UserModel user) async {
    final userId = user.id;
    if (userId == null || userId.isEmpty) return;

    await transaction(() async {
      await into(cachedProfiles).insertOnConflictUpdate(user.toCompanion());
      await markCacheValid(
        key: CacheKeys.profile(userId),
        entityType: CacheEntity.profile,
        scopeId: userId,
      );
    });
  }

  Future<void> invalidateProfile(String userId) =>
      invalidateKey(CacheKeys.profile(userId));

  // ---------------------------------------------------------------------------
  // Categories Cache
  // ---------------------------------------------------------------------------

  Future<List<CategoryModel>> getCachedCategories(String menuId) async {
    final rows =
        await (select(cachedCategories)
              ..where((t) => t.menuId.equals(menuId))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();
    return rows.map((r) => r.toModel()).toList();
  }

  Future<void> replaceCategories({
    required String menuId,
    required List<CategoryModel> categories,
  }) async {
    await transaction(() async {
      await (delete(
        cachedCategories,
      )..where((t) => t.menuId.equals(menuId))).go();

      if (categories.isNotEmpty) {
        await batch((b) {
          b.insertAllOnConflictUpdate(
            cachedCategories,
            categories
                .where((c) => c.id != null)
                .map((c) => c.toCompanion(fallbackMenuId: menuId))
                .toList(),
          );
        });
      }

      await markCacheValid(
        key: CacheKeys.categories(menuId),
        entityType: CacheEntity.categories,
        scopeId: menuId,
      );
    });
  }

  Future<void> upsertCategory(
    CategoryModel category, {
    String? fallbackMenuId,
  }) async {
    if (category.id == null) return;
    await into(cachedCategories).insertOnConflictUpdate(
      category.toCompanion(fallbackMenuId: fallbackMenuId),
    );
  }

  Future<void> updateCategoryVisibility({
    required String categoryId,
    required bool isVisible,
  }) async {
    await (update(cachedCategories)..where((t) => t.id.equals(categoryId)))
        .write(CachedCategoriesCompanion(isVisible: Value(isVisible)));
  }

  Future<void> adjustCategoryItemCount({
    required String categoryId,
    required int delta,
  }) async {
    await transaction(() async {
      final row = await (select(
        cachedCategories,
      )..where((t) => t.id.equals(categoryId))).getSingleOrNull();
      if (row == null) return;

      final nextCount = (row.itemsCount + delta).clamp(0, 1 << 30);
      await (update(cachedCategories)..where((t) => t.id.equals(categoryId)))
          .write(CachedCategoriesCompanion(itemsCount: Value(nextCount)));
    });
  }

  Future<void> deleteCategoryCascade({
    required String categoryId,
    String? menuId,
    String? restaurantId,
  }) async {
    await transaction(() async {
      await (delete(
        cachedCategories,
      )..where((t) => t.id.equals(categoryId))).go();
      await (delete(
        cachedItems,
      )..where((t) => t.categoryId.equals(categoryId))).go();
      await (delete(
        cacheMetadata,
      )..where((t) => t.cacheKey.equals(CacheKeys.itemsByCategory(categoryId))))
          .go();

      if (restaurantId != null && restaurantId.isNotEmpty) {
        await invalidateKey(CacheKeys.allItems(restaurantId));
      } else {
        await (update(cacheMetadata)
              ..where((t) => t.cacheKey.like('${CacheEntity.items}:all:%')))
            .write(
              CacheMetadataCompanion(
                isValid: const Value(false),
                updatedAt: Value(DateTime.now().toUtc()),
              ),
            );
      }

      if (menuId != null && menuId.isNotEmpty) {
        await invalidateKey(CacheKeys.offers(menuId));
      } else {
        await invalidateEntity(CacheEntity.offers);
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Items Cache
  // ---------------------------------------------------------------------------

  Future<List<ItemModel>> getCachedItemsByCategory(String categoryId) async {
    final rows =
        await (select(cachedItems)
              ..where((t) => t.categoryId.equals(categoryId))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();
    return rows.map((r) => r.toModel()).toList();
  }

  Future<List<ItemModel>> getCachedAllItems(String restaurantId) async {
    final rows =
        await (select(cachedItems)
              ..where((t) => t.restaurantId.equals(restaurantId))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.viewsCount,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();
    return rows.map((r) => r.toModel()).toList();
  }

  Future<List<ItemModel>> getCachedTopItems(
    String restaurantId, {
    int limit = 5,
  }) async {
    final rows =
        await (select(cachedItems)
              ..where((t) => t.restaurantId.equals(restaurantId))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.viewsCount,
                  mode: OrderingMode.desc,
                ),
              ])
              ..limit(limit))
            .get();
    return rows.map((r) => r.toModel()).toList();
  }

  Future<void> replaceCategoryItems({
    required String categoryId,
    required List<ItemModel> items,
  }) async {
    await transaction(() async {
      await (delete(
        cachedItems,
      )..where((t) => t.categoryId.equals(categoryId))).go();

      if (items.isNotEmpty) {
        await batch((b) {
          b.insertAllOnConflictUpdate(
            cachedItems,
            items
                .where((i) => i.id != null)
                .map((i) => i.toCompanion(fallbackCategoryId: categoryId))
                .toList(),
          );
        });
      }

      await markCacheValid(
        key: CacheKeys.itemsByCategory(categoryId),
        entityType: CacheEntity.items,
        scopeId: categoryId,
      );
    });
  }

  Future<void> replaceAllItems({
    required String restaurantId,
    required List<ItemModel> items,
  }) async {
    await transaction(() async {
      await (delete(
        cachedItems,
      )..where((t) => t.restaurantId.equals(restaurantId))).go();

      if (items.isNotEmpty) {
        await batch((b) {
          b.insertAllOnConflictUpdate(
            cachedItems,
            items
                .where((i) => i.id != null)
                .map((i) => i.toCompanion())
                .toList(),
          );
        });
      }

      await markCacheValid(
        key: CacheKeys.allItems(restaurantId),
        entityType: CacheEntity.items,
        scopeId: restaurantId,
      );
    });
  }

  Future<void> upsertItem(
    ItemModel item, {
    String? fallbackCategoryId,
  }) async {
    if (item.id == null) return;
    await into(cachedItems).insertOnConflictUpdate(
      item.toCompanion(fallbackCategoryId: fallbackCategoryId),
    );
  }

  Future<void> deleteItemById(String itemId) async {
    await (delete(cachedItems)..where((t) => t.id.equals(itemId))).go();
  }

  Future<void> updateItemVisibility({
    required String itemId,
    required bool isVisible,
  }) async {
    await (update(cachedItems)..where((t) => t.id.equals(itemId))).write(
      CachedItemsCompanion(isVisible: Value(isVisible)),
    );
  }

  /// Updates embedded [item] snapshots inside any cached offers containing it.
  Future<bool> updateEmbeddedItemInOffers(ItemModel item) async {
    if (item.id == null) return false;
    var updatedAny = false;

    await transaction(() async {
      final rows = await select(cachedOffers).get();
      for (final row in rows) {
        final hasMatch = row.items.any((embedded) => embedded.id == item.id);
        if (!hasMatch) continue;

        final updatedItems = row.items
            .map((embedded) => embedded.id == item.id ? item : embedded)
            .toList();

        await (update(cachedOffers)..where((t) => t.id.equals(row.id))).write(
          CachedOffersCompanion(items: Value(updatedItems)),
        );
        updatedAny = true;
      }
    });

    return updatedAny;
  }

  // ---------------------------------------------------------------------------
  // Offers Cache
  // ---------------------------------------------------------------------------

  Future<List<OfferModel>> getCachedOffers(String menuId) async {
    final rows =
        await (select(cachedOffers)
              ..where((t) => t.menuId.equals(menuId))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();
    return rows.map((r) => r.toModel()).toList();
  }

  Future<void> replaceOffers({
    required String menuId,
    required List<OfferModel> offers,
  }) async {
    await transaction(() async {
      await (delete(cachedOffers)..where((t) => t.menuId.equals(menuId))).go();

      if (offers.isNotEmpty) {
        await batch((b) {
          b.insertAllOnConflictUpdate(
            cachedOffers,
            offers
                .where((o) => o.id != null)
                .map((o) => o.toCompanion())
                .toList(),
          );
        });
      }

      await markCacheValid(
        key: CacheKeys.offers(menuId),
        entityType: CacheEntity.offers,
        scopeId: menuId,
      );
    });
  }

  Future<void> upsertOffer(OfferModel offer) async {
    if (offer.id == null) return;
    await into(cachedOffers).insertOnConflictUpdate(offer.toCompanion());
  }

  Future<void> deleteOfferById(int offerId) async {
    await (delete(cachedOffers)..where((t) => t.id.equals(offerId))).go();
  }

  Future<void> updateOfferVisibility({
    required int offerId,
    required bool isVisible,
  }) async {
    await (update(cachedOffers)..where((t) => t.id.equals(offerId))).write(
      CachedOffersCompanion(isVisible: Value(isVisible)),
    );
  }

  // ---------------------------------------------------------------------------
  // Banners Cache
  // ---------------------------------------------------------------------------

  Future<List<BannerModel>> getCachedBanners(String menuId) async {
    final rows =
        await (select(cachedBanners)
              ..where((t) => t.menuId.equals(menuId))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();
    return rows.map((r) => r.toModel()).toList();
  }

  Future<List<BannerModel>> getCachedActiveBanners(String menuId) async {
    final now = DateTime.now();
    final rows =
        await (select(cachedBanners)
              ..where((t) => t.menuId.equals(menuId) & t.isLive.equals(true))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();

    return rows
        .map((r) => r.toModel())
        .where((b) => b.expiresAt == null || b.expiresAt!.isAfter(now))
        .toList();
  }

  Future<void> replaceBanners({
    required String menuId,
    required List<BannerModel> banners,
  }) async {
    await transaction(() async {
      await (delete(cachedBanners)..where((t) => t.menuId.equals(menuId))).go();

      if (banners.isNotEmpty) {
        await batch((b) {
          b.insertAllOnConflictUpdate(
            cachedBanners,
            banners
                .where((b) => b.id.isNotEmpty)
                .map((b) => b.toCompanion())
                .toList(),
          );
        });
      }

      await markCacheValid(
        key: CacheKeys.banners(menuId),
        entityType: CacheEntity.banners,
        scopeId: menuId,
      );
    });
  }

  Future<void> upsertBanner(BannerModel banner) async {
    if (banner.id.isEmpty) return;
    await into(cachedBanners).insertOnConflictUpdate(banner.toCompanion());
  }

  Future<void> deleteBannerById(String bannerId) async {
    await (delete(cachedBanners)..where((t) => t.id.equals(bannerId))).go();
  }

  Future<void> updateBannerLive({
    required String bannerId,
    required bool isLive,
  }) async {
    await (update(cachedBanners)..where((t) => t.id.equals(bannerId))).write(
      CachedBannersCompanion(isLive: Value(isLive)),
    );
  }

  // ---------------------------------------------------------------------------
  // Comments / Reviews Cache
  // ---------------------------------------------------------------------------

  Future<List<ReviewModel>> getCachedCommentsPage({
    required String restaurantId,
    required int offset,
    required int limit,
    int? starFilter,
  }) async {
    final query = select(cachedComments)
      ..where((t) {
        final byRestaurant = t.restaurantId.equals(restaurantId);
        if (starFilter != null) {
          return byRestaurant & t.rating.equals(starFilter);
        }
        return byRestaurant;
      })
      ..orderBy([
        (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
      ])
      ..limit(limit, offset: offset);

    final rows = await query.get();
    return [
      for (var i = 0; i < rows.length; i++) rows[i].toModel(index: offset + i),
    ];
  }

  Future<RatingSummaryModel> getCachedRatingSummary(String restaurantId) async {
    final rows = await (select(
      cachedComments,
    )..where((t) => t.restaurantId.equals(restaurantId))).get();

    if (rows.isEmpty) {
      return const RatingSummaryModel.empty();
    }

    final counts = <int, int>{5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    var sum = 0;
    for (final row in rows) {
      final star = row.rating.clamp(1, 5);
      counts[star] = (counts[star] ?? 0) + 1;
      sum += star;
    }

    return RatingSummaryModel(
      averageRating: sum / rows.length,
      totalReviews: rows.length,
      starCounts: counts,
    );
  }

  Future<void> upsertCommentsPage({
    required String restaurantId,
    required String pageKey,
    required List<ReviewModel> reviews,
    bool markAllComplete = false,
  }) async {
    await transaction(() async {
      if (markAllComplete) {
        await (delete(
          cachedComments,
        )..where((t) => t.restaurantId.equals(restaurantId))).go();
      }

      if (reviews.isNotEmpty) {
        await batch((b) {
          b.insertAllOnConflictUpdate(
            cachedComments,
            reviews
                .where((r) => r.id.isNotEmpty)
                .map((r) => r.toCompanion(restaurantId: restaurantId))
                .toList(),
          );
        });
      }

      await markCacheValid(
        key: pageKey,
        entityType: CacheEntity.comments,
        scopeId: restaurantId,
      );

      if (markAllComplete) {
        await markCacheValid(
          key: CacheKeys.commentsAll(restaurantId),
          entityType: CacheEntity.comments,
          scopeId: restaurantId,
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Entitlement Cache
  // ---------------------------------------------------------------------------

  Future<CachedEntitlementRow?> getCachedEntitlementRow(String userId) {
    return (select(
      cachedEntitlements,
    )..where((t) => t.userId.equals(userId))).getSingleOrNull();
  }

  Future<void> upsertEntitlement({
    required String userId,
    required String entitlementJson,
    required DateTime fetchedAt,
  }) async {
    await transaction(() async {
      await into(cachedEntitlements).insertOnConflictUpdate(
        CachedEntitlementsCompanion(
          userId: Value(userId),
          entitlementJson: Value(entitlementJson),
          fetchedAt: Value(fetchedAt.toUtc()),
        ),
      );
      await markCacheValid(
        key: CacheKeys.entitlement(userId),
        entityType: CacheEntity.entitlement,
        scopeId: userId,
      );
    });
  }

  Future<void> clearEntitlement(String userId) async {
    await transaction(() async {
      await (delete(
        cachedEntitlements,
      )..where((t) => t.userId.equals(userId))).go();
      await invalidateKey(CacheKeys.entitlement(userId));
    });
  }

  // ---------------------------------------------------------------------------
  // Full Wipe (Logout / Account Switch)
  // ---------------------------------------------------------------------------

  Future<void> clearAllCache() async {
    await transaction(() async {
      await delete(cacheMetadata).go();
      await delete(cachedProfiles).go();
      await delete(cachedCategories).go();
      await delete(cachedItems).go();
      await delete(cachedOffers).go();
      await delete(cachedBanners).go();
      await delete(cachedComments).go();
      await delete(cachedEntitlements).go();
    });

    // Physically purge deleted rows from the SQLite file on disk.
    try {
      await customStatement('VACUUM;');
    } catch (_) {
      // Ignore on backends where VACUUM is unsupported.
    }
  }
}
