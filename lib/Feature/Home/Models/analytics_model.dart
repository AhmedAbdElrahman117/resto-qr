enum AnalyticsPeriod {
  allTime,
  today,
  last7Days,
  last30Days,
  custom,
}

class AnalyticsEventsSummary {
  const AnalyticsEventsSummary({
    this.totalEvents = 0,
    this.uniqueSessions = 0,
    this.menuVisits = 0,
    this.itemVisits = 0,
    this.itemAddToCart = 0,
    this.offerVisits = 0,
    this.offerAddToCart = 0,
    this.bannerInteractions = 0,
    this.itemFavorites = 0,
    this.restaurantFavorites = 0,
    this.menuVisitsGrowth,
  });

  final int totalEvents;
  final int uniqueSessions;
  final int menuVisits;
  final int itemVisits;
  final int itemAddToCart;
  final int offerVisits;
  final int offerAddToCart;
  final int bannerInteractions;
  final int itemFavorites;
  final int restaurantFavorites;
  final double? menuVisitsGrowth;

  int get totalAddToCart => itemAddToCart + offerAddToCart;
  int get totalFavorites => itemFavorites + restaurantFavorites;

  factory AnalyticsEventsSummary.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const AnalyticsEventsSummary();
    return AnalyticsEventsSummary(
      totalEvents: _asInt(map['total_events']),
      uniqueSessions: _asInt(map['unique_sessions']),
      menuVisits: _asInt(map['menu_visits']),
      itemVisits: _asInt(map['item_visits']),
      itemAddToCart: _asInt(map['item_add_to_cart']),
      offerVisits: _asInt(map['offer_visits']),
      offerAddToCart: _asInt(map['offer_add_to_cart']),
      bannerInteractions: _asInt(map['banner_interactions']),
      itemFavorites: _asInt(map['item_favorites']),
      restaurantFavorites: _asInt(map['restaurant_favorites']),
      menuVisitsGrowth: map['menu_visits_growth'] is num
          ? (map['menu_visits_growth'] as num).toDouble()
          : null,
    );
  }
}

class AnalyticsCatalogSummary {
  const AnalyticsCatalogSummary({
    this.totalMenuViews = 0,
    this.categoriesTotal = 0,
    this.categoriesVisible = 0,
    this.itemsTotal = 0,
    this.itemsVisible = 0,
    this.itemsTotalViews = 0,
    this.offersTotal = 0,
    this.offersVisible = 0,
    this.offersTotalViews = 0,
    this.bannersTotal = 0,
    this.bannersActive = 0,
    this.bannersTotalInteractions = 0,
    this.restaurantFavoritesTotal = 0,
    this.itemFavoritesTotal = 0,
    this.reviewsTotal = 0,
    this.averageRating = 0.0,
  });

  final int totalMenuViews;
  final int categoriesTotal;
  final int categoriesVisible;
  final int itemsTotal;
  final int itemsVisible;
  final int itemsTotalViews;
  final int offersTotal;
  final int offersVisible;
  final int offersTotalViews;
  final int bannersTotal;
  final int bannersActive;
  final int bannersTotalInteractions;
  final int restaurantFavoritesTotal;
  final int itemFavoritesTotal;
  final int reviewsTotal;
  final double averageRating;

  int get totalFavorites => restaurantFavoritesTotal + itemFavoritesTotal;

  factory AnalyticsCatalogSummary.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const AnalyticsCatalogSummary();
    return AnalyticsCatalogSummary(
      totalMenuViews: _asInt(map['total_menu_views']),
      categoriesTotal: _asInt(map['categories_total']),
      categoriesVisible: _asInt(map['categories_visible']),
      itemsTotal: _asInt(map['items_total']),
      itemsVisible: _asInt(map['items_visible']),
      itemsTotalViews: _asInt(map['items_total_views']),
      offersTotal: _asInt(map['offers_total']),
      offersVisible: _asInt(map['offers_visible']),
      offersTotalViews: _asInt(map['offers_total_views']),
      bannersTotal: _asInt(map['banners_total']),
      bannersActive: _asInt(map['banners_active']),
      bannersTotalInteractions: _asInt(map['banners_total_interactions']),
      restaurantFavoritesTotal: _asInt(map['restaurant_favorites_total']),
      itemFavoritesTotal: _asInt(map['item_favorites_total']),
      reviewsTotal: _asInt(map['reviews_total']),
      averageRating: map['average_rating'] is num
          ? (map['average_rating'] as num).toDouble()
          : double.tryParse(map['average_rating']?.toString() ?? '') ?? 0.0,
    );
  }
}

class TopItemAnalytics {
  const TopItemAnalytics({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.views,
    required this.addToCart,
    required this.favorites,
  });

  final String id;
  final String name;
  final String imageUrl;
  final int views;
  final int addToCart;
  final int favorites;

  factory TopItemAnalytics.fromMap(Map<String, dynamic> map) {
    return TopItemAnalytics(
      id: (map['id'] ?? '').toString(),
      name: (map['name'] ?? '').toString(),
      imageUrl: (map['image_url'] ?? '').toString(),
      views: _asInt(map['views']),
      addToCart: _asInt(map['add_to_cart']),
      favorites: _asInt(map['favorites']),
    );
  }
}

class TopOfferAnalytics {
  const TopOfferAnalytics({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.views,
    required this.addToCart,
  });

  final String id;
  final String name;
  final String imageUrl;
  final int views;
  final int addToCart;

  factory TopOfferAnalytics.fromMap(Map<String, dynamic> map) {
    return TopOfferAnalytics(
      id: (map['id'] ?? '').toString(),
      name: (map['name'] ?? '').toString(),
      imageUrl: (map['image_url'] ?? '').toString(),
      views: _asInt(map['views']),
      addToCart: _asInt(map['add_to_cart']),
    );
  }
}

class TopBannerAnalytics {
  const TopBannerAnalytics({
    required this.id,
    required this.imageUrl,
    required this.isLive,
    required this.interactions,
  });

  final String id;
  final String imageUrl;
  final bool isLive;
  final int interactions;

  factory TopBannerAnalytics.fromMap(Map<String, dynamic> map) {
    return TopBannerAnalytics(
      id: (map['id'] ?? '').toString(),
      imageUrl: (map['image_url'] ?? '').toString(),
      isLive: map['is_live'] == true,
      interactions: _asInt(map['interactions']),
    );
  }
}

class AnalyticsModel {
  const AnalyticsModel({
    this.events = const AnalyticsEventsSummary(),
    this.catalog = const AnalyticsCatalogSummary(),
    this.topItems = const [],
    this.topOffers = const [],
    this.topBanners = const [],
  });

  const AnalyticsModel.empty()
    : events = const AnalyticsEventsSummary(),
      catalog = const AnalyticsCatalogSummary(),
      topItems = const [],
      topOffers = const [],
      topBanners = const [];

  final AnalyticsEventsSummary events;
  final AnalyticsCatalogSummary catalog;
  final List<TopItemAnalytics> topItems;
  final List<TopOfferAnalytics> topOffers;
  final List<TopBannerAnalytics> topBanners;

  factory AnalyticsModel.fromMap(Map<String, dynamic> map) {
    final rawItems = map['top_items'] as List? ?? const [];
    final rawOffers = map['top_offers'] as List? ?? const [];
    final rawBanners = map['top_banners'] as List? ?? const [];

    return AnalyticsModel(
      events: AnalyticsEventsSummary.fromMap(
        map['events'] as Map<String, dynamic>?,
      ),
      catalog: AnalyticsCatalogSummary.fromMap(
        map['catalog'] as Map<String, dynamic>?,
      ),
      topItems: rawItems
          .map((e) => TopItemAnalytics.fromMap(e as Map<String, dynamic>))
          .toList(),
      topOffers: rawOffers
          .map((e) => TopOfferAnalytics.fromMap(e as Map<String, dynamic>))
          .toList(),
      topBanners: rawBanners
          .map((e) => TopBannerAnalytics.fromMap(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

int _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}
