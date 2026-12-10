import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Services/supabase_rpc.dart';
import 'package:resto_qr/Core/Utils/either.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/Repo/items_repo.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Repo/banner_repo.dart';

class HomeRepo {
  HomeRepo._();

  static final HomeRepo _instance = HomeRepo._();

  factory HomeRepo() => _instance;

  final _rpc = SupabaseRpc();

  final _cache = CacheManager();

  /// Fetches analytics events, catalog counts, and top performers for a period.
  Future<Either<AppException, AnalyticsModel>> getAnalytics({
    required String restaurantId,
    required String menuId,
    DateTime? startTime,
    DateTime? endTime,
  }) async {
    try {
      final response = await _rpc
          .call(
            function: 'get_restaurant_analytics',
            params: {
              'p_restaurant_id': restaurantId,
              'p_menu_id': menuId,
              'p_start_time': startTime?.toUtc().toIso8601String(),
              'p_end_time': endTime?.toUtc().toIso8601String(),
            },
          )
          .timeout(const .new(seconds: 15));

      final data = response as Map<String, dynamic>?;
      final model = (data == null || data.isEmpty)
          ? const AnalyticsModel.empty()
          : AnalyticsModel.fromMap(data);

      return right(model);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  /// Returns top 5 most viewed items from Drift; fetches all items once from
  /// Supabase on first load or invalidation so every screen shares the cache.
  Future<Either<AppException, List<ItemModel>>> getTop5Items({
    required String restaurantId,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && await _cache.isAllItemsValid(restaurantId)) {
      final cached = await _cache.db.getCachedTopItems(restaurantId, limit: 5);
      return right(cached);
    }

    final syncResult = await ItemsRepo().getAllItems(
      restaurantId: restaurantId,
      forceRefresh: forceRefresh,
    );

    return syncResult.fold(
      left,
      (_) async {
        final top = await _cache.db.getCachedTopItems(restaurantId, limit: 5);
        return right(top);
      },
    );
  }

  /// Returns active non-expired banners from Drift; fetches all banners once
  /// from Supabase on first load or invalidation so Banner Management shares it.
  Future<Either<AppException, List<BannerModel>>> getActiveBanners({
    required String menuId,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && await _cache.isBannersValid(menuId)) {
      final cached = await _cache.db.getCachedActiveBanners(menuId);
      return right(cached);
    }

    final syncResult = await BannerRepo().getBanners(
      menuID: menuId,
      forceRefresh: forceRefresh,
    );

    return syncResult.fold(
      left,
      (_) async {
        final active = await _cache.db.getCachedActiveBanners(menuId);
        return right(active);
      },
    );
  }
}
