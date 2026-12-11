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
import 'package:resto_qr/Feature/Menu/Models/category_model.dart';

class CategoryRepo {
  CategoryRepo._() {
    _cacheSub = _cache.events.listen(_handleCacheEvent);
  }

  static CategoryRepo? _instance;

  factory CategoryRepo() => _instance ??= CategoryRepo._();

  final SupabaseRpc _rpc = SupabaseRpc();

  final SupabaseDb _db = SupabaseDb();

  final ImageService _imageService = ImageService();

  final ImageCompress _imageCompress = ImageCompress();

  final CacheManager _cache = CacheManager();

  StreamSubscription<CacheChangeEvent>? _cacheSub;

  final StreamWrapper<List<CategoryModel>> categoriesStream = StreamWrapper(
    initialValue: [],
    broadcast: true,
  );

  List<CategoryModel> _categories = [];
  String? _loadedMenuId;

  void _handleCacheEvent(CacheChangeEvent event) {
    if (event.type == CacheChangeType.cleared) {
      resetMemoryCache();
      return;
    }

    if (event.entityType != CacheEntity.categories) return;

    if (event.type == CacheChangeType.invalidated) {
      if (event.scopeId == null || event.scopeId == _loadedMenuId) {
        _loadedMenuId = null;
      }
      return;
    }

    if (event.type == CacheChangeType.categoryCountAdjusted &&
        event.scopeId != null &&
        event.delta != null) {
      final index = _categories.indexWhere((c) => c.id == event.scopeId);
      if (index != -1) {
        final current = _categories[index];
        current.itemsCount = (current.itemsCount + event.delta!).clamp(
          0,
          1 << 30,
        );
        categoriesStream.update(List.from(_categories));
      }
    }
  }

  Future<Either<AppException, List<CategoryModel>>> getCateogries({
    required String menuID,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && await _cache.isCategoriesValid(menuID)) {
      if (_loadedMenuId == menuID) {
        categoriesStream.update(List.from(_categories));
        return right(_categories);
      }

      final cached = await _cache.db.getCachedCategories(menuID);
      _categories = cached;
      _loadedMenuId = menuID;
      categoriesStream.update(List.from(_categories));
      return right(_categories);
    }

    return _cache.coalesce<Either<AppException, List<CategoryModel>>>(
      CacheKeys.categories(menuID),
      () async {
        try {
          var response = await _rpc
              .call(
                function: 'get_categories',
                params: {'p_menu_id': menuID},
              )
              .timeout(const .new(seconds: 15));

          var data = List<Map<String, dynamic>>.from(response as List);

          _categories = data.map((e) => CategoryModel.fromMap(e)).toList();
          _loadedMenuId = menuID;

          await _cache.db.replaceCategories(
            menuId: menuID,
            categories: _categories,
          );

          categoriesStream.update(List.from(_categories));

          return right(_categories);
        } catch (e, stackTrace) {
          return left(
            ExceptionHandler.handle(
              error: e,
              stackTrace: stackTrace,
              isRpc: true,
            ),
          );
        }
      },
    );
  }

  Future<Either<AppException, Unit>> addCategory({
    required CategoryModel category,
    required String image,
    required String menuID,
  }) async {
    try {
      var newPath = await _imageCompress
          .compressToPath(image)
          .timeout(const .new(seconds: 15));

      if (newPath != null) {
        var imageUrl = await _imageService
            .singleUpload(
              uploadPath: '$menuID/categories',
              image: newPath,
            )
            .timeout(const .new(seconds: 45));

        var response = await _rpc
            .call(
              function: 'add_category',
              params: category.copyWith(imageURL: imageUrl).toRpc(),
            )
            .timeout(const .new(seconds: 15));

        var data = response as Map<String, dynamic>;

        var newCategory = CategoryModel.fromMap(data);

        await _cache.onCategoryAdded(menuId: menuID, category: newCategory);

        _categories.add(newCategory);
        _categories.sort(
          (a, b) => (b.createdAt ?? DateTime(0)).compareTo(
            a.createdAt ?? DateTime(0),
          ),
        );
        _loadedMenuId = menuID;

        categoriesStream.update(List.from(_categories));

        return right(unit);
      }

      return left(
        UnknownException(
          errorDetails: AppLocalization.current.imageCompressionFailed,
        ),
      );
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(
          error: e,
          stackTrace: stackTrace,
          isRpc: true,
        ),
      );
    }
  }

  Future<Either<AppException, Unit>> updateCategory({
    required CategoryModel category,
    String? image,
    required String menuID,
  }) async {
    try {
      if (image != null) {
        var newPath = await _imageCompress
            .compressToPath(image)
            .timeout(const .new(seconds: 15));

        if (newPath != null) {
          var imageUrl = await _imageService
              .singleUpload(
                uploadPath: '$menuID/categories',
                image: newPath,
              )
              .timeout(const .new(seconds: 45));

          await _imageService
              .deleteImage(imageUrl: category.imageURL!)
              .timeout(const .new(seconds: 15));

          category = category.copyWith(imageURL: imageUrl);
        } else {
          return left(
            UnknownException(
              errorDetails: AppLocalization.current.imageCompressionFailed,
            ),
          );
        }
      }
      var response = await _rpc
          .call(
            function: 'update_category',
            params: category.toUpdateRpc(),
          )
          .timeout(const .new(seconds: 15));

      var data = response as Map<String, dynamic>;

      var newCategory = CategoryModel.fromMap(data);

      await _cache.onCategoryUpdated(menuId: menuID, category: newCategory);

      _categories = _categories.map((c) {
        if (c.id == newCategory.id) {
          return newCategory;
        }
        return c;
      }).toList();

      categoriesStream.update(List.from(_categories));

      return right(unit);
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(error: e, stackTrace: stackTrace, isRpc: true),
      );
    }
  }

  Future<Either<AppException, Unit>> deleteCategory({
    required CategoryModel category,
  }) async {
    try {
      await _imageService
          .deleteImage(imageUrl: category.imageURL!)
          .timeout(const .new(seconds: 15));

      await _db
          .delete(table: 'categories', id: category.id!)
          .timeout(const .new(seconds: 15));

      await _cache.onCategoryDeleted(
        categoryId: category.id!,
        menuId: category.menuID ?? _loadedMenuId,
      );

      _categories.removeWhere((c) => c.id == category.id);

      categoriesStream.update(List.from(_categories));

      return right(unit);
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(error: e, stackTrace: stackTrace, isRpc: true),
      );
    }
  }

  Future<Either<AppException, Unit>> toggleCategoryVisibility({
    required CategoryModel category,
    required bool isVisible,
  }) async {
    try {
      await _db
          .update(
            table: 'categories',
            id: category.id!,
            data: {'is_visible': isVisible},
          )
          .timeout(const .new(seconds: 15));

      await _cache.onCategoryVisibilityChanged(
        categoryId: category.id!,
        isVisible: isVisible,
      );

      final index = _categories.indexWhere((c) => c.id == category.id);
      if (index != -1) {
        _categories[index].isVisible = isVisible;
      }

      categoriesStream.update(List.from(_categories));

      return right(unit);
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(error: e, stackTrace: stackTrace),
      );
    }
  }

  void resetMemoryCache() {
    _categories = [];
    _loadedMenuId = null;
    categoriesStream.update(const []);
  }

  void dispose() {
    _cacheSub?.cancel();
    categoriesStream.dispose();
  }
}
