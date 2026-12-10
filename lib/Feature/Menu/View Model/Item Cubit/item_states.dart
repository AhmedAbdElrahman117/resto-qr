import 'package:resto_qr/Core/Base%20State/base_state.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';

class ItemStates {}

class ItemInitialState extends ItemStates {}

class ItemsLoading extends ItemStates implements DataLoading {}

class ItemsLoaded extends ItemStates implements DataLoaded<List<ItemModel>> {
  final List<ItemModel> items;

  ItemsLoaded({required this.items});

  @override
  List<ItemModel> get data => items;
}

class ItemsError extends ItemStates implements DataError {
  final String message;

  ItemsError({required this.message});

  @override
  String get errorMessage => message;
}

class ItemsEmpty extends ItemStates implements DataEmpty {}

class ItemAdded extends ItemStates {}

class ItemAddError extends ItemStates implements DataError {
  final String message;

  ItemAddError({required this.message});

  @override
  String get errorMessage => message;
}

class ItemUpdated extends ItemStates {}

class ItemUpdateError extends ItemStates implements DataError {
  final String message;

  ItemUpdateError({required this.message});

  @override
  String get errorMessage => message;
}

class ItemDiscountLoading extends ItemStates {
  final bool isRemoving;

  ItemDiscountLoading({this.isRemoving = false});
}

class ItemDiscountUpdated extends ItemStates {}

class ItemDiscountError extends ItemStates implements DataError {
  final String message;

  ItemDiscountError({required this.message});

  @override
  String get errorMessage => message;
}

class ItemDeleteLoading extends ItemStates {}

class ItemDeleted extends ItemStates {}

class ItemDeleteError extends ItemStates implements DataError {
  final String message;

  ItemDeleteError({required this.message});

  @override
  String get errorMessage => message;
}

class ItemToggleLoading extends ItemStates {}

class ItemToggled extends ItemStates {
  final bool isActive;

  ItemToggled({required this.isActive});
}

class ItemToggleError extends ItemStates implements DataError {
  final String message;

  ItemToggleError({required this.message});

  @override
  String get errorMessage => message;
}
