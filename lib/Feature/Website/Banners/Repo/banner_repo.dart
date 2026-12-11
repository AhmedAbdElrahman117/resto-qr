import 'dart:async';

import 'package:resto_qr/Core/Database/cache_keys.dart';
import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Services/image_service.dart';
import 'package:resto_qr/Core/Services/supabase_db.dart';
import 'package:resto_qr/Core/Services/supabase_rpc.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/either.dart';
import 'package:resto_qr/Core/Utils/image_compress.dart';
import 'package:resto_qr/Core/Utils/stream_wrapper.dart';
import 'package:resto_qr/Feature/Menu/Repo/items_repo.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';

class BannerRepo {
  BannerRepo._() {
    _cacheSub = _cache.events.listen(_handleCacheEvent);
  }

  static BannerRepo? _instance;

  factory BannerRepo() => _instance ??= BannerRepo._();

  final StreamWrapper<List<BannerModel>> _bannersStreamWrapper = StreamWrapper(
    broadcast: true,
  );

  Stream<List<BannerModel>> get stream => _bannersStreamWrapper.stream;

  List<BannerModel> _banners = [];
  String? _loadedMenuId;

  List<Map<String, dynamic>> _cachedItems = [];
  String? _cachedItemsRestaurantId;

  final SupabaseDb _db = SupabaseDb();

  final SupabaseRpc _rpc = SupabaseRpc();

  final ImageCompress _imageCompress = ImageCompress();

  final ImageService _imageService = ImageService();

  final CacheManager _cache = CacheManager();

  StreamSubscription<CacheChangeEvent>? _cacheSub;

  void _handleCacheEvent(CacheChangeEvent event) {
    if (event.type == CacheChangeType.cleared) {
      resetMemoryCache();
      return;
    }

    if (event.type == CacheChangeType.invalidated ||
        event.type == CacheChangeType.updated) {
      if (event.entityType == CacheEntity.banners &&
          event.type == CacheChangeType.invalidated &&
          (event.scopeId == null || event.scopeId == _loadedMenuId)) {
        _loadedMenuId = null;
      } else if (event.entityType == CacheEntity.items) {
        _cachedItems = [];
        _cachedItemsRestaurantId = null;
      }
    }
  }

  Future<Either<AppException, Unit>> getBanners({
    required String menuID,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && await _cache.isBannersValid(menuID)) {
      if (_loadedMenuId == menuID) {
        _bannersStreamWrapper.update(List.from(_banners));
        return right(unit);
      }

      final cached = await _cache.db.getCachedBanners(menuID);
      _banners = cached;
      _loadedMenuId = menuID;
      _bannersStreamWrapper.update(List.from(_banners));
      return right(unit);
    }

    return _cache.coalesce<Either<AppException, Unit>>(
      CacheKeys.banners(menuID),
      () async {
        try {
          final res = await _db
              .get(table: 'banners')
              .eq('menu_id', menuID)
              .order('created_at', ascending: false)
              .timeout(const .new(seconds: 15));

          _banners = (res as List).map((e) => BannerModel.fromMap(e)).toList();
          _loadedMenuId = menuID;

          await _cache.db.replaceBanners(menuId: menuID, banners: _banners);

          _bannersStreamWrapper.update(List.from(_banners));

          return right(unit);
        } catch (e, stackTrace) {
          return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
        }
      },
    );
  }

  Future<Either<AppException, List<Map<String, dynamic>>>> getMenuItems({
    required String restaurantId,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh &&
        _cachedItems.isNotEmpty &&
        _cachedItemsRestaurantId == restaurantId &&
        await _cache.isAllItemsValid(restaurantId)) {
      return right(_cachedItems);
    }

    // Delegate to ItemsRepo so Drift CachedItems is populated once and reused everywhere.
    final result = await ItemsRepo().getAllItems(
      restaurantId: restaurantId,
      forceRefresh: forceRefresh,
    );

    return result.fold(
      left,
      (items) {
        _cachedItems = items
            .where((item) => item.id != null)
            .map((item) => {'id': item.id!, 'name': item.name})
            .toList();
        _cachedItemsRestaurantId = restaurantId;
        return right(_cachedItems);
      },
    );
  }

  Future<Either<AppException, Unit>> addBanner({
    required BannerModel banner,
    required String image,
  }) async {
    try {
      var compressedImage = await _imageCompress
          .compressToPath(image)
          .timeout(const .new(seconds: 15));

      if (compressedImage != null) {
        final imageUrl = await _imageService
            .singleUpload(
              image: compressedImage,
              uploadPath: '${banner.menuId}/banners',
            )
            .timeout(const .new(seconds: 45));

        var res = await _rpc
            .call(
              function: 'add_banner',
              params: banner.copyWith(imageUrl: imageUrl).toAddRPC(),
            )
            .timeout(const .new(seconds: 15));

        final newBanner = BannerModel.fromMap(res);

        await _cache.onBannerAdded(newBanner);

        _banners.add(newBanner);
        _banners.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        _loadedMenuId = banner.menuId;

        _bannersStreamWrapper.update(List.from(_banners));

        return right(unit);
      }

      return left(
        UnknownException(
          errorDetails: AppLocalization.current.imageCompressionFailed,
        ),
      );
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  Future<Either<AppException, Unit>> updateBanner({
    required BannerModel banner,
    String? image,
  }) async {
    try {
      if (image != null) {
        var compressedImage = await _imageCompress
            .compressToPath(image)
            .timeout(const .new(seconds: 15));

        if (compressedImage != null) {
          final newImage = await _imageService
              .singleUpload(
                image: compressedImage,
                uploadPath: '${banner.menuId}/banners',
              )
              .timeout(const .new(seconds: 45));

          await _imageService
              .deleteImage(imageUrl: banner.imageUrl)
              .timeout(const .new(seconds: 15));

          banner = banner.copyWith(imageUrl: newImage);
        } else {
          return left(
            UnknownException(
              errorDetails: AppLocalization.current.imageCompressionFailed,
            ),
          );
        }
      }

      var res = await _rpc
          .call(
            function: 'update_banner',
            params: banner.toUpdateRPC(),
          )
          .timeout(const .new(seconds: 15));

      final updatedBanner = BannerModel.fromMap(res);

      await _cache.onBannerUpdated(updatedBanner);

      final index = _banners.indexWhere((b) => b.id == banner.id);

      if (index != -1) {
        _banners[index] = updatedBanner;
      }

      _bannersStreamWrapper.update(List.from(_banners));

      return right(unit);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  Future<Either<AppException, Unit>> deleteBanner({
    required BannerModel banner,
  }) async {
    try {
      await _imageService
          .deleteImage(
            imageUrl: banner.imageUrl,
          )
          .timeout(const .new(seconds: 15));

      await _db
          .delete(
            table: 'banners',
            id: banner.id,
          )
          .timeout(const .new(seconds: 15));

      await _cache.onBannerDeleted(banner.id, menuId: banner.menuId);

      _banners.removeWhere((b) => b.id == banner.id);

      _bannersStreamWrapper.update(List.from(_banners));

      return right(unit);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  Future<Either<AppException, Unit>> toggleBannerActive({
    required BannerModel banner,
  }) async {
    try {
      final newStatus = !banner.isLive;

      await _db
          .update(
            table: 'banners',
            id: banner.id,
            data: {'is_live': newStatus},
          )
          .timeout(const .new(seconds: 15));

      await _cache.onBannerLiveToggled(
        bannerId: banner.id,
        isLive: newStatus,
        menuId: banner.menuId,
      );

      final index = _banners.indexWhere((b) => b.id == banner.id);

      if (index != -1) {
        _banners[index] = banner.copyWith(isLive: newStatus);
      }

      _bannersStreamWrapper.update(List.from(_banners));

      return right(unit);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  void resetMemoryCache() {
    _banners = [];
    _loadedMenuId = null;
    _cachedItems = [];
    _cachedItemsRestaurantId = null;
    _bannersStreamWrapper.update(const []);
  }

  void dispose() {
    _cacheSub?.cancel();
  }
}
