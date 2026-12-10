import 'package:drift/drift.dart';
import 'package:resto_qr/Core/Database/app_database.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Feature/Home/Models/review_model.dart';
import 'package:resto_qr/Feature/Menu/Models/category_model.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/Models/offer_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';

extension CachedProfileRowMapper on CachedProfileRow {
  UserModel toModel() => UserModel(
    id: id,
    userName: userName,
    email: email,
    phone: phone,
    restaurantID: restaurantId,
    restaurantName: restaurantName,
    restaurantAddress: restaurantAddress,
    restaurantLogoURL: restaurantLogoUrl,
    restaurantdescription: restaurantDescription,
    createdAt: createdAt,
    menuId: menuId,
    menuUrl: menuUrl,
    menuTitle: menuTitle,
    themeID: themeId,
    lat: lat,
    lng: lng,
    opensAt: opensAt,
    closesAt: closesAt,
  );
}

extension UserModelCompanionMapper on UserModel {
  CachedProfilesCompanion toCompanion() => CachedProfilesCompanion(
    id: Value(id!),
    userName: Value(userName),
    email: Value(email),
    phone: Value(phone),
    restaurantId: Value(restaurantID),
    restaurantName: Value(restaurantName),
    restaurantAddress: Value(restaurantAddress),
    restaurantLogoUrl: Value(restaurantLogoURL),
    restaurantDescription: Value(restaurantdescription),
    createdAt: Value(createdAt),
    menuId: Value(menuId),
    menuUrl: Value(menuUrl),
    menuTitle: Value(menuTitle),
    themeId: Value(themeID),
    lat: Value(lat),
    lng: Value(lng),
    opensAt: Value(opensAt),
    closesAt: Value(closesAt),
  );
}

extension CachedCategoryRowMapper on CachedCategoryRow {
  CategoryModel toModel() => CategoryModel(
    id: id,
    menuID: menuId,
    name: name,
    imageURL: imageUrl,
    createdAt: createdAt,
    itemsCount: itemsCount,
    isVisible: isVisible,
  );
}

extension CategoryModelCompanionMapper on CategoryModel {
  CachedCategoriesCompanion toCompanion({String? fallbackMenuId}) =>
      CachedCategoriesCompanion(
        id: Value(id!),
        menuId: Value(menuID ?? fallbackMenuId ?? ''),
        name: Value(name),
        imageUrl: Value(imageURL),
        createdAt: Value(createdAt),
        itemsCount: Value(itemsCount),
        isVisible: Value(isVisible),
      );
}

extension CachedItemRowMapper on CachedItemRow {
  ItemModel toModel() {
    final isExpired = expiresAt != null && expiresAt!.isBefore(DateTime.now());
    return ItemModel(
      id: id,
      categoryID: categoryId,
      restaurantID: restaurantId,
      ownerID: ownerId,
      name: name,
      description: description,
      price: price,
      imageURL: List<String>.from(imageUrls),
      createdAt: createdAt,
      viewsCount: viewsCount,
      isVisible: isVisible,
      discount: isExpired ? null : discount,
      expiresAt: isExpired ? null : expiresAt,
      discountPercent: isExpired ? null : discountPercent,
      ingredients: ingredients != null ? List<String>.from(ingredients!) : null,
    );
  }
}

extension ItemModelCompanionMapper on ItemModel {
  CachedItemsCompanion toCompanion({String? fallbackCategoryId}) =>
      CachedItemsCompanion(
        id: Value(id!),
        categoryId: Value(categoryID ?? fallbackCategoryId ?? ''),
        restaurantId: Value(restaurantID ?? ''),
        ownerId: Value(ownerID ?? ''),
        name: Value(name),
        description: Value(description),
        price: Value(price),
        imageUrls: Value(List<String>.from(imageURL)),
        discount: Value(discount),
        discountPercent: Value(discountPercent),
        expiresAt: Value(expiresAt),
        createdAt: Value(createdAt),
        viewsCount: Value(viewsCount),
        ingredients: Value(
          ingredients != null ? List<String>.from(ingredients!) : null,
        ),
        isVisible: Value(isVisible),
      );
}

extension CachedOfferRowMapper on CachedOfferRow {
  OfferModel toModel() => OfferModel(
    id: id,
    menuId: menuId,
    restaurantId: restaurantId,
    ownerId: ownerId,
    items: List<ItemModel>.from(items),
    name: name,
    description: description,
    price: price,
    imageUrl: imageUrl,
    isVisible: isVisible,
    viewsCount: viewsCount,
    startsAt: startsAt,
    endsAt: endsAt,
    createdAt: createdAt,
  );
}

extension OfferModelCompanionMapper on OfferModel {
  CachedOffersCompanion toCompanion() => CachedOffersCompanion(
    id: Value(id!),
    menuId: Value(menuId),
    restaurantId: Value(restaurantId),
    ownerId: Value(ownerId),
    items: Value(List<ItemModel>.from(items)),
    name: Value(name),
    description: Value(description),
    price: Value(price),
    imageUrl: Value(imageUrl),
    isVisible: Value(isVisible),
    viewsCount: Value(viewsCount),
    startsAt: Value(startsAt),
    endsAt: Value(endsAt),
    createdAt: Value(createdAt),
  );
}

extension CachedBannerRowMapper on CachedBannerRow {
  BannerModel toModel() => BannerModel(
    id: id,
    menuId: menuId,
    imageUrl: imageUrl,
    redirectUrl: redirectUrl,
    isLive: isLive,
    interactions: interactions,
    createdAt: createdAt.toLocal(),
    expiresAt: expiresAt?.toLocal(),
  );
}

extension BannerModelCompanionMapper on BannerModel {
  CachedBannersCompanion toCompanion() => CachedBannersCompanion(
    id: Value(id),
    menuId: Value(menuId),
    imageUrl: Value(imageUrl),
    redirectUrl: Value(redirectUrl),
    isLive: Value(isLive),
    interactions: Value(interactions),
    createdAt: Value(createdAt.toUtc()),
    expiresAt: Value(expiresAt?.toUtc()),
  );
}

extension CachedCommentRowMapper on CachedCommentRow {
  ReviewModel toModel({int index = 0}) => ReviewModel(
    id: id,
    reviewerName: reviewerName,
    userPhone: userPhone,
    rating: rating.clamp(1, 5),
    comment: comment,
    createdAt: createdAt,
    useBrandAvatar: index.isEven,
  );
}

extension ReviewModelCompanionMapper on ReviewModel {
  CachedCommentsCompanion toCompanion({required String restaurantId}) =>
      CachedCommentsCompanion(
        id: Value(id),
        restaurantId: Value(restaurantId),
        reviewerName: Value(reviewerName),
        userPhone: Value(userPhone),
        rating: Value(rating.clamp(1, 5)),
        comment: Value(comment),
        createdAt: Value(createdAt?.toUtc()),
      );
}
