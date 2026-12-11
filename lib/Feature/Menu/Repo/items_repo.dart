import 'dart:async';

import 'package:resto_qr/Core/Database/cache_keys.dart';
import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Services/image_service.dart';
import 'package:resto_qr/Core/Services/supabase_db.dart';
import 'package:resto_qr/Core/Services/supabase_function.dart';
import 'package:resto_qr/Core/Services/supabase_rpc.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/either.dart';
import 'package:resto_qr/Core/Utils/image_compress.dart';
import 'package:resto_qr/Core/Utils/stream_wrapper.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';

class ItemsRepo {
  ItemsRepo._() {
    _cacheSub = _cache.events.listen(_handleCacheEvent);
  }

  static ItemsRepo? _instance;

  factory ItemsRepo() => _instance ??= ItemsRepo._();

  final SupabaseRpc _rpc = SupabaseRpc();

  final SupabaseDb _db = SupabaseDb();

  final SupabaseFunction _function = SupabaseFunction();

  final ImageService _imageService = ImageService();

  final ImageCompress _imageCompress = ImageCompress();

  final CacheManager _cache = CacheManager();

  // ignore: unused_field
  StreamSubscription<CacheChangeEvent>? _cacheSub;

  final StreamWrapper<List<ItemModel>> itemsStream = StreamWrapper(
    initialValue: [],
    broadcast: true,
  );

  final Map<String, List<ItemModel>> _itemsByCategory = {};
  final Map<String, List<ItemModel>> _allItemsByRestaurant = {};
  String? _activeCategoryId;

  void _handleCacheEvent(CacheChangeEvent event) {
    if (event.type == CacheChangeType.cleared) {
      resetMemoryCache();
      return;
    }

    if (event.entityType != CacheEntity.items) return;

    if (event.type == CacheChangeType.invalidated) {
      if (event.scopeId == null) {
        _itemsByCategory.clear();
        _allItemsByRestaurant.clear();
      } else {
        _itemsByCategory.remove(event.scopeId);
        _allItemsByRestaurant.remove(event.scopeId);
      }
    }
  }

  Future<Either<AppException, Unit>> getItems({
    required String categoryID,
    String? restaurantId,
    bool forceRefresh = false,
  }) async {
    _activeCategoryId = categoryID;

    if (!forceRefresh &&
        await _cache.isCategoryItemsValid(
          categoryId: categoryID,
          restaurantId: restaurantId,
        )) {
      final memoryList = _itemsByCategory[categoryID];
      if (memoryList != null) {
        itemsStream.update(List.from(memoryList));
        return right(unit);
      }

      final cached = await _cache.db.getCachedItemsByCategory(categoryID);
      _itemsByCategory[categoryID] = cached;
      itemsStream.update(List.from(cached));
      return right(unit);
    }

    return _cache.coalesce<Either<AppException, Unit>>(
      CacheKeys.itemsByCategory(categoryID),
      () async {
        try {
          var response = await _rpc
              .call(
                function: 'get_items',
                params: {'p_category_id': categoryID},
              )
              .timeout(const .new(seconds: 15));

          var data = List<Map<String, dynamic>>.from(response as List);

          final items = data.map((e) => ItemModel.fromMap(e)).toList();
          _itemsByCategory[categoryID] = items;

          await _cache.db.replaceCategoryItems(
            categoryId: categoryID,
            items: items,
          );

          if (_activeCategoryId == categoryID) {
            itemsStream.update(List.from(items));
          }

          return right(unit);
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

  Future<Either<AppException, List<ItemModel>>> getAllItems({
    required String restaurantId,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && await _cache.isAllItemsValid(restaurantId)) {
      final memoryAll = _allItemsByRestaurant[restaurantId];
      if (memoryAll != null) {
        return right(List.from(memoryAll));
      }

      final cached = await _cache.db.getCachedAllItems(restaurantId);
      _allItemsByRestaurant[restaurantId] = cached;
      return right(List.from(cached));
    }

    return _cache.coalesce<Either<AppException, List<ItemModel>>>(
      CacheKeys.allItems(restaurantId),
      () async {
        try {
          var response = await _db
              .get(table: 'menu_items')
              .eq('restaurant_id', restaurantId)
              .order('views_count', ascending: false)
              .select()
              .timeout(const .new(seconds: 15));

          var data = List<Map<String, dynamic>>.from(response as List);

          final allItems = data.map((e) => ItemModel.fromMap(e)).toList();
          _allItemsByRestaurant[restaurantId] = allItems;

          await _cache.db.replaceAllItems(
            restaurantId: restaurantId,
            items: allItems,
          );

          return right(List.from(allItems));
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

  Future<Either<AppException, Unit>> addItem({
    required ItemModel item,
    required List<String> images,
    required String categoryID,
  }) async {
    try {
      List<String?> imagePaths = await Future.wait(
        images.map((image) async {
          var newPath = await _imageCompress.compressToPath(image);
          return newPath;
        }),
      ).timeout(const .new(seconds: 15));

      imagePaths.removeWhere((path) => path == null);

      if (imagePaths.isNotEmpty) {
        List<String> imageUrls = await _imageService
            .multiUpload(
              uploadPath: '$categoryID/items',
              image: imagePaths.cast<String>(),
            )
            .timeout(const .new(seconds: 45));

        var data = await _rpc
            .call(
              function: 'add_item',
              params: item.copyWith(imageURL: imageUrls).toRpc(),
            )
            .timeout(const .new(seconds: 15));

        var newItem = ItemModel.fromMap(data as Map<String, dynamic>);

        await _cache.onItemAdded(categoryId: categoryID, item: newItem);

        final list = List<ItemModel>.from(_itemsByCategory[categoryID] ?? []);
        list.add(newItem);
        list.sort(
          (a, b) => (b.createdAt ?? DateTime(0)).compareTo(
            a.createdAt ?? DateTime(0),
          ),
        );
        _itemsByCategory[categoryID] = list;

        final restaurantId = newItem.restaurantID;
        if (restaurantId != null &&
            _allItemsByRestaurant.containsKey(restaurantId)) {
          final allList = List<ItemModel>.from(
            _allItemsByRestaurant[restaurantId]!,
          )..add(newItem);
          allList.sort((a, b) => b.viewsCount.compareTo(a.viewsCount));
          _allItemsByRestaurant[restaurantId] = allList;
        }

        if (_activeCategoryId == categoryID) {
          itemsStream.update(List.from(list));
        }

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

  Future<Either<AppException, Unit>> updateItem({
    required ItemModel item,
    required String categoryID,
    List<String>? images,
    List<String>? deletedImageUrls,
  }) async {
    try {
      if (images != null && images.isNotEmpty) {
        List<String?> imagePaths = await Future.wait(
          images.map((image) async {
            var newPath = await _imageCompress.compressToPath(image);
            return newPath;
          }),
        ).timeout(const .new(seconds: 15));

        imagePaths.removeWhere((path) => path == null);

        if (imagePaths.isNotEmpty) {
          List<String> imageUrls = await _imageService
              .multiUpload(
                uploadPath: '$categoryID/items',
                image: imagePaths.cast<String>(),
              )
              .timeout(const .new(seconds: 45));

          item = item.mergeImage(imageUrls);
        }
      }

      if (deletedImageUrls != null && deletedImageUrls.isNotEmpty) {
        await _function
            .call(
              name: 'delete_multiple_images',
              body: {'image_urls': deletedImageUrls},
            )
            .timeout(const .new(seconds: 15));

        final remaining = List<String>.from(item.imageURL)
          ..removeWhere((element) => deletedImageUrls.contains(element));
        item = item.copyWith(imageURL: remaining);
      }

      var response = await _rpc
          .call(
            function: 'update_item',
            params: item.toUpdateRpc(),
          )
          .timeout(const .new(seconds: 15));

      var newItem = ItemModel.fromMap(response as Map<String, dynamic>);

      await _cache.onItemUpdated(categoryId: categoryID, item: newItem);

      final existing = _itemsByCategory[categoryID];
      if (existing != null) {
        final updated = existing
            .map((i) => i.id == newItem.id ? newItem : i)
            .toList();
        _itemsByCategory[categoryID] = updated;
        if (_activeCategoryId == categoryID) {
          itemsStream.update(List.from(updated));
        }
      }

      final restaurantId = newItem.restaurantID;
      if (restaurantId != null &&
          _allItemsByRestaurant.containsKey(restaurantId)) {
        _allItemsByRestaurant[restaurantId] =
            _allItemsByRestaurant[restaurantId]!
                .map((i) => i.id == newItem.id ? newItem : i)
                .toList();
      }

      return right(unit);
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

  Future<Either<AppException, Unit>> deleteItem({
    required ItemModel item,
  }) async {
    try {
      await _imageService
          .deleteImages(
            imageUrls: item.imageURL,
          )
          .timeout(const .new(seconds: 15));

      await _db
          .delete(table: 'menu_items', id: item.id!)
          .timeout(const .new(seconds: 15));

      final categoryId = item.categoryID ?? _activeCategoryId ?? '';

      await _cache.onItemDeleted(
        categoryId: categoryId,
        itemId: item.id!,
        restaurantId: item.restaurantID,
      );

      final existing = _itemsByCategory[categoryId];
      if (existing != null) {
        existing.removeWhere((i) => i.id == item.id);
        if (_activeCategoryId == categoryId) {
          itemsStream.update(List.from(existing));
        }
      }

      final restaurantId = item.restaurantID;
      if (restaurantId != null &&
          _allItemsByRestaurant.containsKey(restaurantId)) {
        _allItemsByRestaurant[restaurantId]!.removeWhere(
          (i) => i.id == item.id,
        );
      }

      return right(unit);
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

  Future<Either<AppException, Unit>> toggleItemVisibility({
    required ItemModel item,
    required bool isVisible,
  }) async {
    try {
      await _db
          .update(
            table: 'menu_items',
            id: item.id!,
            data: {'is_visible': isVisible},
          )
          .timeout(const .new(seconds: 15));

      await _cache.onItemVisibilityChanged(
        itemId: item.id!,
        isVisible: isVisible,
        restaurantId: item.restaurantID,
      );

      final categoryId = item.categoryID ?? _activeCategoryId ?? '';
      final existing = _itemsByCategory[categoryId];
      if (existing != null) {
        final index = existing.indexWhere((i) => i.id == item.id);
        if (index != -1) {
          existing[index].isVisible = isVisible;
        }
        if (_activeCategoryId == categoryId) {
          itemsStream.update(List.from(existing));
        }
      }

      final restaurantId = item.restaurantID;
      if (restaurantId != null &&
          _allItemsByRestaurant.containsKey(restaurantId)) {
        final all = _allItemsByRestaurant[restaurantId]!;
        final index = all.indexWhere((i) => i.id == item.id);
        if (index != -1) {
          all[index].isVisible = isVisible;
        }
      }

      return right(unit);
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(error: e, stackTrace: stackTrace),
      );
    }
  }

  void resetMemoryCache() {
    _itemsByCategory.clear();
    _allItemsByRestaurant.clear();
    _activeCategoryId = null;
    itemsStream.update(const []);
  }

  /// Called when an [ItemCubit] closes — keeps cached items intact for instant re-entry.
  void dispose() {
    _activeCategoryId = null;
  }
}
