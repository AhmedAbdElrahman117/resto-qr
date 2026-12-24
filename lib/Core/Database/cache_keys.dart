abstract final class CacheEntity {
  static const String profile = 'profile';
  static const String categories = 'categories';
  static const String items = 'items';
  static const String offers = 'offers';
  static const String banners = 'banners';
  static const String comments = 'comments';
  static const String entitlement = 'entitlement';
}

abstract final class CacheKeys {
  static String profile(String userId) => '${CacheEntity.profile}:$userId';

  static String categories(String menuId) =>
      '${CacheEntity.categories}:$menuId';

  static String itemsByCategory(String categoryId) =>
      '${CacheEntity.items}:cat:$categoryId';

  static String allItems(String restaurantId) =>
      '${CacheEntity.items}:all:$restaurantId';

  static String offers(String menuId) => '${CacheEntity.offers}:$menuId';

  static String banners(String menuId) => '${CacheEntity.banners}:$menuId';

  static String commentsAll(String restaurantId) =>
      '${CacheEntity.comments}:all:$restaurantId';

  static String commentsPage({
    required String restaurantId,
    required int offset,
    required int limit,
    int? starFilter,
  }) =>
      '${CacheEntity.comments}:page:$restaurantId:${starFilter ?? 'all'}:$offset:$limit';

  static String entitlement(String userId) =>
      '${CacheEntity.entitlement}:$userId';
}
