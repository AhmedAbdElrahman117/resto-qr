import 'package:drift/drift.dart';
import 'package:resto_qr/Core/Database/converters.dart';

@DataClassName('CacheMetadataRow')
@TableIndex(name: 'idx_cache_meta_entity', columns: {#entityType})
@TableIndex(name: 'idx_cache_meta_scope', columns: {#entityType, #scopeId})
class CacheMetadata extends Table {
  TextColumn get cacheKey => text()();
  TextColumn get entityType => text()();
  TextColumn get scopeId => text()();
  BoolColumn get isValid => boolean().withDefault(const Constant(false))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {cacheKey};
}

@DataClassName('CachedProfileRow')
class CachedProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get userName => text()();
  TextColumn get email => text()();
  TextColumn get phone => text()();
  TextColumn get restaurantId => text().nullable()();
  TextColumn get restaurantName => text()();
  TextColumn get restaurantAddress => text()();
  TextColumn get restaurantLogoUrl => text().nullable()();
  TextColumn get restaurantDescription => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get menuId => text().nullable()();
  TextColumn get menuUrl => text().nullable()();
  TextColumn get menuTitle => text().nullable()();
  TextColumn get themeId => text().nullable()();
  RealColumn get lat => real().withDefault(const Constant(0.0))();
  RealColumn get lng => real().withDefault(const Constant(0.0))();
  TextColumn get opensAt => text().nullable()();
  TextColumn get closesAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CachedCategoryRow')
@TableIndex(name: 'idx_cached_categories_menu', columns: {#menuId})
class CachedCategories extends Table {
  TextColumn get id => text()();
  TextColumn get menuId => text()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  IntColumn get itemsCount => integer().withDefault(const Constant(0))();
  BoolColumn get isVisible => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CachedItemRow')
@TableIndex(name: 'idx_cached_items_category', columns: {#categoryId})
@TableIndex(name: 'idx_cached_items_restaurant', columns: {#restaurantId})
class CachedItems extends Table {
  TextColumn get id => text()();
  TextColumn get categoryId => text()();
  TextColumn get restaurantId => text()();
  TextColumn get ownerId => text()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get price => text()();
  TextColumn get imageUrls => text().map(const StringListConverter())();
  TextColumn get discount => text().nullable()();
  TextColumn get discountPercent => text().nullable()();
  DateTimeColumn get expiresAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  IntColumn get viewsCount => integer().withDefault(const Constant(0))();
  TextColumn get ingredients =>
      text().nullable().map(const NullableStringListConverter())();
  BoolColumn get isVisible => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CachedOfferRow')
@TableIndex(name: 'idx_cached_offers_menu', columns: {#menuId})
class CachedOffers extends Table {
  IntColumn get id => integer()();
  TextColumn get menuId => text()();
  TextColumn get restaurantId => text()();
  TextColumn get ownerId => text()();
  TextColumn get items => text().map(const OfferItemsConverter())();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get price => text()();
  TextColumn get imageUrl => text()();
  BoolColumn get isVisible => boolean().withDefault(const Constant(true))();
  IntColumn get viewsCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get startsAt => dateTime().nullable()();
  DateTimeColumn get endsAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CachedBannerRow')
@TableIndex(name: 'idx_cached_banners_menu', columns: {#menuId})
class CachedBanners extends Table {
  TextColumn get id => text()();
  TextColumn get menuId => text()();
  TextColumn get imageUrl => text()();
  TextColumn get redirectUrl => text().nullable()();
  BoolColumn get isLive => boolean().withDefault(const Constant(true))();
  IntColumn get interactions => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get expiresAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CachedCommentRow')
@TableIndex(name: 'idx_cached_comments_restaurant', columns: {#restaurantId})
@TableIndex(
  name: 'idx_cached_comments_restaurant_rating',
  columns: {#restaurantId, #rating},
)
class CachedComments extends Table {
  TextColumn get id => text()();
  TextColumn get restaurantId => text()();
  TextColumn get reviewerName => text()();
  TextColumn get userPhone => text().nullable()();
  IntColumn get rating => integer()();
  TextColumn get comment => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CachedEntitlementRow')
class CachedEntitlements extends Table {
  TextColumn get userId => text()();
  TextColumn get entitlementJson => text()();
  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {userId};
}
