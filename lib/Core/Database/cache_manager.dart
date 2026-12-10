import 'dart:async';
import 'dart:developer';

import 'package:resto_qr/Core/Database/app_database.dart';
import 'package:resto_qr/Core/Database/cache_keys.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Feature/Menu/Models/category_model.dart';
import 'package:resto_qr/Feature/Menu/Models/item_model.dart';
import 'package:resto_qr/Feature/Menu/Models/offer_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

enum CacheChangeType {
  updated,
  invalidated,
  categoryCountAdjusted,
  cleared,
}

class CacheChangeEvent {
  const CacheChangeEvent({
    required this.entityType,
    required this.type,
    this.scopeId,
    this.delta,
  });

  final String entityType;
  final CacheChangeType type;
  final String? scopeId;
  final int? delta;
}

class CacheManager {
  CacheManager._(this._db);

  factory CacheManager() => _instance ??= CacheManager._(AppDatabase.instance);

  /// Injectable constructor for unit testing with an in-memory [AppDatabase].
  CacheManager.forTesting(AppDatabase db) : _db = db;

  static CacheManager? _instance;

  final AppDatabase _db;

  AppDatabase get db => _db;

  final Map<String, Future<dynamic>> _inFlight = {};
  final Map<String, DateTime> _localWriteTimestamps = {};
  final StreamController<CacheChangeEvent> _eventsController =
      StreamController<CacheChangeEvent>.broadcast();

  static const Duration _localEchoWindow = Duration(milliseconds: 2500);

  RealtimeChannel? _realtimeChannel;
  StreamSubscription<AuthState>? _authSub;
  Future<void>? _activeClearFuture;
  String? _activeUserId;
  String? _activeRestaurantId;
  String? _activeMenuId;

  Stream<CacheChangeEvent> get events => _eventsController.stream;

  // ---------------------------------------------------------------------------
  // Request Coalescing
  // ---------------------------------------------------------------------------

  Future<T> coalesce<T>(String key, Future<T> Function() loader) {
    final existing = _inFlight[key];
    if (existing != null) {
      return existing as Future<T>;
    }

    final future = loader().whenComplete(() {
      _inFlight.remove(key);
    });
    _inFlight[key] = future;
    return future;
  }

  // ---------------------------------------------------------------------------
  // Local Write Echo Suppression
  // ---------------------------------------------------------------------------

  void markLocalWrite(String entityType) {
    _localWriteTimestamps[entityType] = DateTime.now();
  }

  bool _isLocalEcho(String entityType) {
    final lastWrite = _localWriteTimestamps[entityType];
    if (lastWrite == null) return false;
    return DateTime.now().difference(lastWrite) < _localEchoWindow;
  }

  void _emit(CacheChangeEvent event) {
    if (!_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  // ---------------------------------------------------------------------------
  // Smart Validity Checks
  // ---------------------------------------------------------------------------

  Future<bool> isProfileValid(String userId) =>
      _db.isCacheValid(CacheKeys.profile(userId));

  Future<bool> isCategoriesValid(String menuId) =>
      _db.isCacheValid(CacheKeys.categories(menuId));

  Future<bool> isCategoryItemsValid({
    required String categoryId,
    String? restaurantId,
  }) async {
    if (await _db.isCacheValid(CacheKeys.itemsByCategory(categoryId))) {
      return true;
    }
    if (restaurantId != null && restaurantId.isNotEmpty) {
      return _db.isCacheValid(CacheKeys.allItems(restaurantId));
    }
    return false;
  }

  Future<bool> isAllItemsValid(String restaurantId) =>
      _db.isCacheValid(CacheKeys.allItems(restaurantId));

  Future<bool> isOffersValid(String menuId) =>
      _db.isCacheValid(CacheKeys.offers(menuId));

  Future<bool> isBannersValid(String menuId) =>
      _db.isCacheValid(CacheKeys.banners(menuId));

  Future<bool> isAllCommentsValid(String restaurantId) =>
      _db.isCacheValid(CacheKeys.commentsAll(restaurantId));

  Future<bool> isCommentsPageValid({
    required String restaurantId,
    required int offset,
    required int limit,
    int? starFilter,
  }) async {
    if (await _db.isCacheValid(CacheKeys.commentsAll(restaurantId))) {
      return true;
    }
    return _db.isCacheValid(
      CacheKeys.commentsPage(
        restaurantId: restaurantId,
        offset: offset,
        limit: limit,
        starFilter: starFilter,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Write-Through & Cross-Entity Invalidation Handlers
  // ---------------------------------------------------------------------------

  Future<void> onProfileSaved(UserModel user) async {
    final userId = user.id;
    if (userId == null || userId.isEmpty) return;

    // If a different user logs in on the same device, wipe the previous cache.
    final existing = await _db.getLatestCachedProfile();
    if (existing != null && existing.id != null && existing.id != userId) {
      await clearAll();
    }

    markLocalWrite(CacheEntity.profile);
    await _db.upsertProfile(user);
  }

  Future<void> onCategoryAdded({
    required String menuId,
    required CategoryModel category,
  }) async {
    markLocalWrite(CacheEntity.categories);
    await _db.upsertCategory(category, fallbackMenuId: menuId);
  }

  Future<void> onCategoryUpdated({
    required String menuId,
    required CategoryModel category,
  }) async {
    markLocalWrite(CacheEntity.categories);
    await _db.upsertCategory(category, fallbackMenuId: menuId);
  }

  Future<void> onCategoryVisibilityChanged({
    required String categoryId,
    required bool isVisible,
  }) async {
    markLocalWrite(CacheEntity.categories);
    await _db.updateCategoryVisibility(
      categoryId: categoryId,
      isVisible: isVisible,
    );
  }

  Future<void> onCategoryDeleted({
    required String categoryId,
    String? menuId,
    String? restaurantId,
  }) async {
    markLocalWrite(CacheEntity.categories);
    markLocalWrite(CacheEntity.items);
    await _db.deleteCategoryCascade(
      categoryId: categoryId,
      menuId: menuId,
      restaurantId: restaurantId,
    );

    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.items,
        type: CacheChangeType.invalidated,
        scopeId: categoryId,
      ),
    );
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.offers,
        type: CacheChangeType.invalidated,
        scopeId: menuId,
      ),
    );
  }

  Future<void> onItemAdded({
    required String categoryId,
    required ItemModel item,
  }) async {
    markLocalWrite(CacheEntity.items);
    markLocalWrite(CacheEntity.categories);

    await _db.upsertItem(item, fallbackCategoryId: categoryId);
    await _db.adjustCategoryItemCount(categoryId: categoryId, delta: 1);

    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.categories,
        type: CacheChangeType.categoryCountAdjusted,
        scopeId: categoryId,
        delta: 1,
      ),
    );
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.items,
        type: CacheChangeType.updated,
        scopeId: item.restaurantID,
      ),
    );
  }

  Future<void> onItemUpdated({
    required String categoryId,
    required ItemModel item,
  }) async {
    markLocalWrite(CacheEntity.items);
    await _db.upsertItem(item, fallbackCategoryId: categoryId);

    // Sync embedded item snapshot inside cached offers directly in Drift.
    final updatedOffers = await _db.updateEmbeddedItemInOffers(item);
    if (updatedOffers) {
      _emit(
        const CacheChangeEvent(
          entityType: CacheEntity.offers,
          type: CacheChangeType.updated,
        ),
      );
    }

    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.items,
        type: CacheChangeType.updated,
        scopeId: item.restaurantID,
      ),
    );
  }

  Future<void> onItemDeleted({
    required String categoryId,
    required String itemId,
    String? restaurantId,
  }) async {
    markLocalWrite(CacheEntity.items);
    markLocalWrite(CacheEntity.categories);

    await _db.deleteItemById(itemId);
    await _db.adjustCategoryItemCount(categoryId: categoryId, delta: -1);
    await _db.invalidateEntity(CacheEntity.offers);

    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.categories,
        type: CacheChangeType.categoryCountAdjusted,
        scopeId: categoryId,
        delta: -1,
      ),
    );
    _emit(
      const CacheChangeEvent(
        entityType: CacheEntity.offers,
        type: CacheChangeType.invalidated,
      ),
    );
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.items,
        type: CacheChangeType.updated,
        scopeId: restaurantId,
      ),
    );
  }

  Future<void> onItemVisibilityChanged({
    required String itemId,
    required bool isVisible,
    String? restaurantId,
  }) async {
    markLocalWrite(CacheEntity.items);
    await _db.updateItemVisibility(itemId: itemId, isVisible: isVisible);
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.items,
        type: CacheChangeType.updated,
        scopeId: restaurantId,
      ),
    );
  }

  Future<void> onOfferAdded(OfferModel offer) async {
    markLocalWrite(CacheEntity.offers);
    await _db.upsertOffer(offer);
  }

  Future<void> onOfferUpdated(OfferModel offer) async {
    markLocalWrite(CacheEntity.offers);
    await _db.upsertOffer(offer);
  }

  Future<void> onOfferDeleted(int offerId) async {
    markLocalWrite(CacheEntity.offers);
    await _db.deleteOfferById(offerId);
  }

  Future<void> onOfferVisibilityChanged({
    required int offerId,
    required bool isVisible,
  }) async {
    markLocalWrite(CacheEntity.offers);
    await _db.updateOfferVisibility(offerId: offerId, isVisible: isVisible);
  }

  Future<void> onBannerAdded(BannerModel banner) async {
    markLocalWrite(CacheEntity.banners);
    await _db.upsertBanner(banner);
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.banners,
        type: CacheChangeType.updated,
        scopeId: banner.menuId,
      ),
    );
  }

  Future<void> onBannerUpdated(BannerModel banner) async {
    markLocalWrite(CacheEntity.banners);
    await _db.upsertBanner(banner);
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.banners,
        type: CacheChangeType.updated,
        scopeId: banner.menuId,
      ),
    );
  }

  Future<void> onBannerDeleted(String bannerId, {String? menuId}) async {
    markLocalWrite(CacheEntity.banners);
    await _db.deleteBannerById(bannerId);
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.banners,
        type: CacheChangeType.updated,
        scopeId: menuId,
      ),
    );
  }

  Future<void> onBannerLiveToggled({
    required String bannerId,
    required bool isLive,
    String? menuId,
  }) async {
    markLocalWrite(CacheEntity.banners);
    await _db.updateBannerLive(bannerId: bannerId, isLive: isLive);
    _emit(
      CacheChangeEvent(
        entityType: CacheEntity.banners,
        type: CacheChangeType.updated,
        scopeId: menuId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Remote Change Detection (Supabase Realtime Smart Invalidation)
  // ---------------------------------------------------------------------------

  Future<void> startRealtimeSync({
    required String userId,
    required String restaurantId,
    required String menuId,
  }) async {
    if (_activeUserId == userId &&
        _activeRestaurantId == restaurantId &&
        _activeMenuId == menuId &&
        _realtimeChannel != null) {
      return;
    }

    await stopRealtimeSync();

    _activeUserId = userId;
    _activeRestaurantId = restaurantId;
    _activeMenuId = menuId;

    try {
      final client = Supabase.instance.client;
      final channel = client.channel('cache_invalidation_$restaurantId');

      channel
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'categories',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'menu_id',
            value: menuId,
          ),
          callback: (_) async {
            if (_isLocalEcho(CacheEntity.categories)) return;
            await _db.invalidateKey(CacheKeys.categories(menuId));
            _emit(
              CacheChangeEvent(
                entityType: CacheEntity.categories,
                type: CacheChangeType.invalidated,
                scopeId: menuId,
              ),
            );
          },
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'menu_items',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'restaurant_id',
            value: restaurantId,
          ),
          callback: (payload) async {
            if (_isLocalEcho(CacheEntity.items)) return;
            final categoryId =
                (payload.newRecord['category_id'] ??
                        payload.oldRecord['category_id'])
                    ?.toString();

            if (categoryId != null && categoryId.isNotEmpty) {
              await _db.invalidateKey(CacheKeys.itemsByCategory(categoryId));
            } else {
              await _db.invalidateEntity(CacheEntity.items);
            }
            await _db.invalidateKey(CacheKeys.allItems(restaurantId));

            _emit(
              CacheChangeEvent(
                entityType: CacheEntity.items,
                type: CacheChangeType.invalidated,
                scopeId: categoryId ?? restaurantId,
              ),
            );
          },
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'offers',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'menu_id',
            value: menuId,
          ),
          callback: (_) async {
            if (_isLocalEcho(CacheEntity.offers)) return;
            await _db.invalidateKey(CacheKeys.offers(menuId));
            _emit(
              CacheChangeEvent(
                entityType: CacheEntity.offers,
                type: CacheChangeType.invalidated,
                scopeId: menuId,
              ),
            );
          },
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'banners',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'menu_id',
            value: menuId,
          ),
          callback: (_) async {
            if (_isLocalEcho(CacheEntity.banners)) return;
            await _db.invalidateKey(CacheKeys.banners(menuId));
            _emit(
              CacheChangeEvent(
                entityType: CacheEntity.banners,
                type: CacheChangeType.invalidated,
                scopeId: menuId,
              ),
            );
          },
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'users',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'id',
            value: userId,
          ),
          callback: (_) async {
            if (_isLocalEcho(CacheEntity.profile)) return;
            await _db.invalidateProfile(userId);
            _emit(
              CacheChangeEvent(
                entityType: CacheEntity.profile,
                type: CacheChangeType.invalidated,
                scopeId: userId,
              ),
            );
          },
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'restaurants',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'id',
            value: restaurantId,
          ),
          callback: (_) async {
            if (_isLocalEcho(CacheEntity.profile)) return;
            await _db.invalidateProfile(userId);
            _emit(
              CacheChangeEvent(
                entityType: CacheEntity.profile,
                type: CacheChangeType.invalidated,
                scopeId: userId,
              ),
            );
          },
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'comments',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'restaurant_id',
            value: restaurantId,
          ),
          callback: (_) async {
            await _db.invalidateByScope(
              entityType: CacheEntity.comments,
              scopeId: restaurantId,
            );
            _emit(
              CacheChangeEvent(
                entityType: CacheEntity.comments,
                type: CacheChangeType.invalidated,
                scopeId: restaurantId,
              ),
            );
          },
        )
        ..subscribe();

      _realtimeChannel = channel;
    } catch (e) {
      log('CacheManager realtime sync skipped: $e');
    }
  }

  Future<void> stopRealtimeSync() async {
    final channel = _realtimeChannel;
    _realtimeChannel = null;
    _activeUserId = null;
    _activeRestaurantId = null;
    _activeMenuId = null;

    if (channel != null) {
      try {
        await Supabase.instance.client.removeChannel(channel);
      } catch (_) {}
    }
  }

  // ---------------------------------------------------------------------------
  // Auth Lifecycle Hook (Auto-Wipe on Sign Out)
  // ---------------------------------------------------------------------------

  void bindAuthStateListener() {
    if (_authSub != null) return;
    try {
      final auth = Supabase.instance.client.auth;
      if (auth.currentSession == null || auth.currentUser == null) {
        clearAll();
      }
      _authSub = auth.onAuthStateChange.listen((data) {
        handleAuthState(event: data.event, session: data.session);
      });
    } catch (e) {
      log('CacheManager auth listener skipped: $e');
    }
  }

  /// Invalidates and wipes all cache whenever the user signs out or the auth
  /// listener emits a null session / null user.
  Future<void> handleAuthState({
    required AuthChangeEvent event,
    required Session? session,
  }) async {
    if (event == AuthChangeEvent.signedOut || session == null) {
      await clearAll();
    }
  }

  // ---------------------------------------------------------------------------
  // Clear All Cache (Logout / Account Switch)
  // ---------------------------------------------------------------------------

  Future<void> clearAll() {
    final existing = _activeClearFuture;
    if (existing != null) return existing;

    final future = _performClearAll().whenComplete(() {
      _activeClearFuture = null;
    });
    _activeClearFuture = future;
    return future;
  }

  Future<void> _performClearAll() async {
    await stopRealtimeSync();
    _inFlight.clear();
    _localWriteTimestamps.clear();
    await _db.clearAllCache();
    _emit(
      const CacheChangeEvent(
        entityType: '*',
        type: CacheChangeType.cleared,
      ),
    );
  }
}
