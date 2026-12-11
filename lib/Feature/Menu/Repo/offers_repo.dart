import 'dart:async';
import 'dart:developer';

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
import 'package:resto_qr/Feature/Menu/Models/offer_model.dart';

class OffersRepo {
  OffersRepo._() {
    _cacheSub = _cache.events.listen(_handleCacheEvent);
  }

  static OffersRepo? _instance;

  factory OffersRepo() => _instance ??= OffersRepo._();

  final SupabaseRpc _rpc = SupabaseRpc();

  final SupabaseDb _db = SupabaseDb();

  final ImageService _imageService = ImageService();

  final ImageCompress _imageCompress = ImageCompress();

  final CacheManager _cache = CacheManager();

  // ignore: unused_field
  StreamSubscription<CacheChangeEvent>? _cacheSub;

  final StreamWrapper<List<OfferModel>> offersStream = StreamWrapper(
    initialValue: [],
    broadcast: true,
  );

  List<OfferModel> _offers = [];
  String? _loadedMenuId;

  void _handleCacheEvent(CacheChangeEvent event) {
    if (event.type == CacheChangeType.cleared) {
      resetMemoryCache();
      return;
    }

    if (event.entityType == CacheEntity.offers) {
      if (event.type == CacheChangeType.invalidated) {
        if (event.scopeId == null || event.scopeId == _loadedMenuId) {
          _loadedMenuId = null;
        }
      } else if (event.type == CacheChangeType.updated &&
          _loadedMenuId != null) {
        _cache.db.getCachedOffers(_loadedMenuId!).then((cached) {
          _offers = cached;
          offersStream.update(List.from(_offers));
        });
      }
    }
  }

  Future<Either<AppException, Unit>> getOffers({
    required String menuID,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && await _cache.isOffersValid(menuID)) {
      if (_loadedMenuId == menuID) {
        offersStream.update(List.from(_offers));
        return right(unit);
      }

      final cached = await _cache.db.getCachedOffers(menuID);
      _offers = cached;
      _loadedMenuId = menuID;
      offersStream.update(List.from(_offers));
      return right(unit);
    }

    return _cache.coalesce<Either<AppException, Unit>>(
      CacheKeys.offers(menuID),
      () async {
        try {
          var response = await _rpc
              .call(
                function: 'get_offers',
                params: {'p_menu_id': menuID},
              )
              .timeout(const .new(seconds: 15));

          var data = List<Map<String, dynamic>>.from(response as List);

          _offers = data.map((e) => OfferModel.fromJson(e)).toList();
          _loadedMenuId = menuID;

          await _cache.db.replaceOffers(menuId: menuID, offers: _offers);

          offersStream.update(List.from(_offers));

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

  Future<Either<AppException, Unit>> addItem({
    required OfferModel offer,
    required String image,
  }) async {
    try {
      var compress = await _imageCompress
          .compressToPath(image)
          .timeout(const .new(seconds: 15));

      if (compress != null) {
        String imageUrl = await _imageService
            .singleUpload(
              uploadPath: '${offer.menuId}/offers',
              image: compress,
            )
            .timeout(const .new(seconds: 45));

        var data = await _rpc
            .call(
              function: 'add_offer',
              params: offer.copyWith(imageUrl: imageUrl).toRpc(),
            )
            .timeout(const .new(seconds: 15));

        final newOffer = OfferModel.fromJson(data as Map<String, dynamic>);

        await _cache.onOfferAdded(newOffer);

        _offers.add(newOffer);
        _offers.sort(
          (a, b) => (b.createdAt ?? DateTime(0)).compareTo(
            a.createdAt ?? DateTime(0),
          ),
        );
        _loadedMenuId = offer.menuId;

        offersStream.update(List.from(_offers));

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

  Future<Either<AppException, Unit>> updateOffer({
    required OfferModel offer,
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
                uploadPath: '$menuID/offers',
                image: newPath,
              )
              .timeout(const .new(seconds: 45));

          await _imageService
              .deleteImage(imageUrl: offer.imageUrl)
              .timeout(const .new(seconds: 15));

          offer = offer.copyWith(imageUrl: imageUrl);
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
            function: 'update_offer',
            params: offer.toUpdateRpc(),
          )
          .timeout(const .new(seconds: 15));

      var newOffer = OfferModel.fromJson(response as Map<String, dynamic>);

      await _cache.onOfferUpdated(newOffer);

      _offers = _offers.map((o) {
        if (o.id == newOffer.id) {
          return newOffer;
        }
        return o;
      }).toList();

      offersStream.update(List.from(_offers));

      return right(unit);
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(error: e, stackTrace: stackTrace, isRpc: true),
      );
    }
  }

  Future<Either<AppException, Unit>> deleteOffer({
    required OfferModel offer,
  }) async {
    try {
      await _imageService
          .deleteImage(
            imageUrl: offer.imageUrl,
          )
          .timeout(const .new(seconds: 15));

      await _db
          .delete(table: 'offers', id: offer.id)
          .timeout(const .new(seconds: 15));

      if (offer.id != null) {
        await _cache.onOfferDeleted(offer.id!);
      }

      _offers.removeWhere((o) => o.id == offer.id);

      offersStream.update(List.from(_offers));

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

  Future<Either<AppException, Unit>> toggleOfferVisibility({
    required OfferModel offer,
    required bool isVisible,
  }) async {
    try {
      await _db
          .update(
            table: 'offers',
            id: offer.id,
            data: {'is_visible': isVisible},
          )
          .timeout(const .new(seconds: 15));

      if (offer.id != null) {
        await _cache.onOfferVisibilityChanged(
          offerId: offer.id!,
          isVisible: isVisible,
        );
      }

      _offers = _offers.map((o) {
        if (o.id == offer.id) {
          return o.copyWith(isVisible: isVisible);
        }
        return o;
      }).toList();

      offersStream.update(List.from(_offers));

      return right(unit);
    } catch (e, stackTrace) {
      log('Error toggling offer visibility: $e');
      return left(
        ExceptionHandler.handle(error: e, stackTrace: stackTrace),
      );
    }
  }

  void resetMemoryCache() {
    _offers = [];
    _loadedMenuId = null;
    offersStream.update(const []);
  }

  /// Keeps cached offers intact when [OfferCubit] closes for instant re-entry.
  void dispose() {}
}
