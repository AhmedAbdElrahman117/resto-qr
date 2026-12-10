import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Services/supabase_db.dart';
import 'package:resto_qr/Core/Services/supabase_rpc.dart';
import 'package:resto_qr/Core/Utils/either.dart';
import 'package:resto_qr/Feature/Home/Models/analytics_model.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';

class HomeRepo {
  HomeRepo._();

  static final HomeRepo _instance = HomeRepo._();

  factory HomeRepo() => _instance;

  final _supabase = SupabaseDb();

  final _rpc = SupabaseRpc();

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

  /// Fetches the top 5 most viewed items for a specific restaurant.
  Future<Either<AppException, List<ItemModel>>> getTop5Items({
    required String restaurantId,
  }) async {
    try {
      final response = await _supabase
          .get(table: 'menu_items')
          .eq('restaurant_id', restaurantId)
          .order('views_count', ascending: false)
          .limit(5)
          .select()
          .timeout(const .new(seconds: 15));

      final items = (response as List);

      final itemModels = items
          .map((item) => ItemModel.fromMap(item as Map<String, dynamic>))
          .toList();

      return right(itemModels);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  /// Fetches all active/live banners for a specific menu.
  Future<Either<AppException, List<BannerModel>>> getActiveBanners({
    required String menuId,
  }) async {
    try {
      final response = await _rpc
          .call(
            function: 'get_active_banners',
            params: {'p_menu_id': menuId},
          )
          .timeout(const .new(seconds: 15));

      final bannerModels = (response as List)
          .map((banner) => BannerModel.fromMap(banner as Map<String, dynamic>))
          .toList();

      return right(bannerModels);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }
}
