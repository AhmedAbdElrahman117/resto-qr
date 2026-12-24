import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/Repo/items_repo.dart';
import 'package:resto_qr/Feature/Menu/View%20Model/Item%20Cubit/item_states.dart';

class ItemCubit extends Cubit<ItemStates> with SafeCubit {
  ItemCubit({required this.categoryID, this.restaurantID})
    : super(ItemInitialState()) {
    getItems();
  }

  final ItemsRepo _itemsRepo = ItemsRepo();

  final String categoryID;
  final String? restaurantID;

  int currentCount = 0;

  StreamSubscription? _subscription;

  Future<void> getItems({bool forceRefresh = false}) async {
    safeEmit(ItemsLoading());

    await _subscription?.cancel();

    _subscription = _itemsRepo.itemsStream.stream.listen(
      (items) {
        currentCount = items.length;
        if (items.isEmpty) {
          safeEmit(ItemsEmpty());
        } else {
          safeEmit(ItemsLoaded(items: items));
        }
      },
      onError: (error, stackTrace) {
        safeEmit(
          ItemsError(
            message: ExceptionHandler.handle(
              error: error,
              stackTrace: stackTrace,
            ).message,
          ),
        );
      },
    );

    final res = await _itemsRepo.getItems(
      categoryID: categoryID,
      restaurantId: restaurantID,
      forceRefresh: forceRefresh,
    );
    res.fold((l) => safeEmit(ItemsError(message: l.message)), (_) {});
  }

  void addItem({
    required ItemModel item,
    required List<String> images,
  }) async {
    safeEmit(ItemsLoading());

    var result = await _itemsRepo.addItem(
      item: item,
      images: images,
      categoryID: categoryID,
    );

    result.fold(
      (l) => safeEmit(ItemAddError(message: l.message)),
      (r) => safeEmit(ItemAdded()),
    );
  }

  Future<void> updateItem({
    required ItemModel item,
    List<String>? images,
    List<String>? deletedImageUrls,
  }) async {
    safeEmit(ItemsLoading());

    var result = await _itemsRepo.updateItem(
      item: item,
      images: images,
      deletedImageUrls: deletedImageUrls,
      categoryID: categoryID,
    );

    result.fold(
      (l) => safeEmit(ItemUpdateError(message: l.message)),
      (r) => safeEmit(ItemUpdated()),
    );
  }

  Future<void> updateItemDiscount({
    required ItemModel item,
    bool isRemoving = false,
  }) async {
    safeEmit(ItemDiscountLoading(isRemoving: isRemoving));

    var result = await _itemsRepo.updateItem(
      item: item,
      categoryID: categoryID,
    );

    result.fold(
      (l) => safeEmit(ItemDiscountError(message: l.message)),
      (r) => safeEmit(ItemDiscountUpdated()),
    );
  }

  Future<void> deleteItem({
    required ItemModel item,
  }) async {
    safeEmit(ItemDeleteLoading());

    var result = await _itemsRepo.deleteItem(item: item);

    result.fold(
      (l) => safeEmit(ItemDeleteError(message: l.message)),
      (r) => safeEmit(ItemDeleted()),
    );
  }

  void toggleAvailability({
    required ItemModel item,
    required bool isVisible,
  }) async {
    safeEmit(ItemToggleLoading());

    var result = await _itemsRepo.toggleItemVisibility(
      item: item,
      isVisible: isVisible,
    );

    result.fold(
      (l) => safeEmit(ItemToggleError(message: l.message)),
      (r) => safeEmit(ItemToggled(isActive: isVisible)),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    _itemsRepo.dispose();
    return super.close();
  }
}
