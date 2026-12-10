import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) {
    if (fromDb.isEmpty) return const [];
    final decoded = jsonDecode(fromDb);
    if (decoded is List) {
      return decoded.map((e) => e.toString()).toList();
    }
    return const [];
  }

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

class NullableStringListConverter
    extends TypeConverter<List<String>?, String?> {
  const NullableStringListConverter();

  @override
  List<String>? fromSql(String? fromDb) {
    if (fromDb == null || fromDb.isEmpty) return null;
    final decoded = jsonDecode(fromDb);
    if (decoded is List) {
      return decoded.map((e) => e.toString()).toList();
    }
    return null;
  }

  @override
  String? toSql(List<String>? value) {
    if (value == null) return null;
    return jsonEncode(value);
  }
}

class OfferItemsConverter extends TypeConverter<List<ItemModel>, String> {
  const OfferItemsConverter();

  @override
  List<ItemModel> fromSql(String fromDb) {
    if (fromDb.isEmpty) return const [];
    final decoded = jsonDecode(fromDb);
    if (decoded is! List) return const [];

    return decoded.map((raw) {
      final map = Map<String, dynamic>.from(raw as Map);
      final parsedExpiresAt = map['expires_at'] != null
          ? DateTime.tryParse(map['expires_at'].toString())
          : null;
      final isExpired =
          parsedExpiresAt != null && parsedExpiresAt.isBefore(DateTime.now());

      return ItemModel(
        id: map['id']?.toString(),
        categoryID: map['category_id']?.toString(),
        restaurantID: map['restaurant_id']?.toString(),
        ownerID: map['owner_id']?.toString(),
        name: map['name']?.toString() ?? '',
        description: map['description']?.toString() ?? '',
        price: map['price']?.toString() ?? '0',
        imageURL: map['image_urls'] is List
            ? List<String>.from(
                (map['image_urls'] as List).map((e) => e.toString()),
              )
            : const [],
        createdAt: map['created_at'] != null
            ? DateTime.tryParse(map['created_at'].toString())
            : null,
        viewsCount: (map['views_count'] as num?)?.toInt() ?? 0,
        isVisible: map['is_visible'] as bool? ?? true,
        discount: isExpired ? null : map['discount']?.toString(),
        expiresAt: isExpired ? null : parsedExpiresAt,
        discountPercent: isExpired ? null : map['discount_percent']?.toString(),
        ingredients: map['ingredients'] is List
            ? List<String>.from(
                (map['ingredients'] as List).map((e) => e.toString()),
              )
            : null,
      );
    }).toList();
  }

  @override
  String toSql(List<ItemModel> value) {
    return jsonEncode(
      value
          .map(
            (item) => {
              'id': item.id,
              'category_id': item.categoryID,
              'restaurant_id': item.restaurantID,
              'owner_id': item.ownerID,
              'name': item.name,
              'description': item.description,
              'price': item.price,
              'image_urls': item.imageURL,
              'created_at': item.createdAt?.toIso8601String(),
              'views_count': item.viewsCount,
              'is_visible': item.isVisible,
              'discount': item.discount,
              'discount_percent': item.discountPercent,
              'expires_at': item.expiresAt?.toIso8601String(),
              'ingredients': item.ingredients,
            },
          )
          .toList(),
    );
  }
}
