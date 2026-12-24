import 'dart:async';
import 'dart:developer';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EntitlementState {
  const EntitlementState({
    required this.entitlement,
    this.isLoaded = false,
    this.isRefreshing = false,
    this.isOfflineStale = false,
  });

  final EntitlementModel entitlement;
  final bool isLoaded;
  final bool isRefreshing;

  /// True when offline past the 72h TTL — existing data stays readable while
  /// Pro mutations require reconnecting to re-verify entitlement.
  final bool isOfflineStale;

  EntitlementState copyWith({
    EntitlementModel? entitlement,
    bool? isLoaded,
    bool? isRefreshing,
    bool? isOfflineStale,
  }) {
    return EntitlementState(
      entitlement: entitlement ?? this.entitlement,
      isLoaded: isLoaded ?? this.isLoaded,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isOfflineStale: isOfflineStale ?? this.isOfflineStale,
    );
  }
}

class EntitlementCubit extends Cubit<EntitlementState> with SafeCubit {
  EntitlementCubit({
    CacheManager? cacheManager,
    this._remoteFetcher,
  }) : _cache = cacheManager ?? CacheManager(),
       super(EntitlementState(entitlement: EntitlementModel.freeFallback())) {
    _cacheSub = _cache.events.listen((event) {
      if (event.type == CacheChangeType.cleared) {
        reset();
      }
    });
  }

  final CacheManager _cache;
  final Future<Map<String, dynamic>?> Function()? _remoteFetcher;
  final math.Random _random = math.Random();

  StreamSubscription<CacheChangeEvent>? _cacheSub;
  RealtimeChannel? _userChannel;
  RealtimeChannel? _globalConfigChannel;
  Timer? _jitterTimer;
  Timer? _cutoffTimer;
  String? _activeUserId;

  EntitlementModel get current => state.entitlement;

  bool canUse(AppFeature feature) {
    if (state.isOfflineStale) return false;
    return state.entitlement.hasFeature(feature);
  }

  int? limitOf(PlanLimitKey key) => state.entitlement.limitOf(key);

  bool isAtLimit(PlanLimitKey key, int currentCount) =>
      state.entitlement.isAtLimit(key, currentCount);

  /// Loads cached entitlement immediately from Drift (instant startup),
  /// refreshes from Supabase `get_my_entitlement()`, and wires Realtime + cutoff timer.
  Future<void> loadForUser(String userId) async {
    if (userId.isEmpty) return;
    final switchedUser = _activeUserId != null && _activeUserId != userId;
    _activeUserId = userId;

    if (switchedUser) {
      await _stopRealtime();
    }

    // 1. Instant read from Drift cache
    final cachedRow = await _cache.db.getCachedEntitlementRow(userId);
    if (cachedRow != null) {
      final cachedModel = EntitlementModel.fromJsonString(
        cachedRow.entitlementJson,
        fetchedAt: cachedRow.fetchedAt,
      );
      final validOffline = cachedModel.isOfflineCacheValid();
      safeEmit(
        state.copyWith(
          entitlement: validOffline
              ? cachedModel
              : EntitlementModel.freeFallback(fetchedAt: cachedRow.fetchedAt),
          isLoaded: true,
          isOfflineStale: !validOffline,
        ),
      );
      _scheduleCutoffTimer(cachedModel);
    }

    // 2. Bind user-scoped (0ms) + global config (jittered) Realtime channels
    _startRealtime(userId);

    // 3. Refresh authoritative entitlement from Supabase
    await refresh();
  }

  Future<void> refresh() async {
    final userId = _activeUserId ?? _currentAuthUserId();
    if (userId == null || userId.isEmpty) return;
    _activeUserId = userId;

    safeEmit(state.copyWith(isRefreshing: true));

    try {
      final raw = _remoteFetcher != null
          ? await _remoteFetcher()
          : await _fetchFromSupabase();

      if (raw != null && raw.isNotEmpty) {
        final now = DateTime.now().toUtc();
        final model = EntitlementModel.fromJson(raw, fetchedAt: now);
        await _cache.db.upsertEntitlement(
          userId: userId,
          entitlementJson: model.toJsonString(),
          fetchedAt: now,
        );
        safeEmit(
          state.copyWith(
            entitlement: model,
            isLoaded: true,
            isRefreshing: false,
            isOfflineStale: false,
          ),
        );
        _scheduleCutoffTimer(model);
        return;
      }
      safeEmit(state.copyWith(isRefreshing: false, isLoaded: true));
    } catch (e) {
      log('EntitlementCubit.refresh fallback to cache: $e');
      final stillValidOffline = state.entitlement.isOfflineCacheValid();
      safeEmit(
        state.copyWith(
          isRefreshing: false,
          isLoaded: true,
          isOfflineStale: !stillValidOffline && state.entitlement.isProTier,
        ),
      );
    }
  }

  /// Directly applies a fresh entitlement payload returned by `verify-subscription`.
  Future<void> applyServerPayload(Map<String, dynamic> payload) async {
    final userId = _activeUserId ?? _currentAuthUserId();
    final now = DateTime.now().toUtc();
    final model = EntitlementModel.fromJson(payload, fetchedAt: now);
    if (userId != null && userId.isNotEmpty) {
      await _cache.db.upsertEntitlement(
        userId: userId,
        entitlementJson: model.toJsonString(),
        fetchedAt: now,
      );
    }
    safeEmit(
      state.copyWith(
        entitlement: model,
        isLoaded: true,
        isRefreshing: false,
        isOfflineStale: false,
      ),
    );
    _scheduleCutoffTimer(model);
  }

  Future<void> reset() async {
    _activeUserId = null;
    _jitterTimer?.cancel();
    _jitterTimer = null;
    _cutoffTimer?.cancel();
    _cutoffTimer = null;
    await _stopRealtime();
    safeEmit(EntitlementState(entitlement: EntitlementModel.freeFallback()));
  }

  Future<Map<String, dynamic>?> _fetchFromSupabase() async {
    final res = await Supabase.instance.client.rpc('get_my_entitlement');
    if (res is Map<String, dynamic>) return res;
    if (res is Map) return Map<String, dynamic>.from(res);
    return null;
  }

  String? _currentAuthUserId() {
    try {
      return Supabase.instance.client.auth.currentUser?.id;
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // Realtime (0ms for User-Scoped Tables, 0-15s Jitter for Global Config Tables)
  // ---------------------------------------------------------------------------

  void _startRealtime(String userId) {
    if (_userChannel != null && _globalConfigChannel != null) return;
    try {
      final client = Supabase.instance.client;

      _userChannel ??= client.channel('entitlement_user:$userId')
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'user_subscriptions',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (_) => refresh(),
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'subscription_overrides',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (_) => refresh(),
        )
        ..subscribe();

      _globalConfigChannel ??= client.channel('entitlement_global:$userId')
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'billing_settings',
          callback: (_) => _scheduleJitteredRefresh(),
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'subscription_plans',
          callback: (_) => _scheduleJitteredRefresh(),
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'app_features',
          callback: (_) => _scheduleJitteredRefresh(),
        )
        ..onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'plan_features',
          callback: (_) => _scheduleJitteredRefresh(),
        )
        ..subscribe();
    } catch (e) {
      log('EntitlementCubit realtime skipped: $e');
    }
  }

  void _scheduleJitteredRefresh() {
    if (_jitterTimer?.isActive == true) return;
    final delayMs = _random.nextInt(15000);
    _jitterTimer = Timer(Duration(milliseconds: delayMs), () {
      _jitterTimer = null;
      refresh();
    });
  }

  void _scheduleCutoffTimer(EntitlementModel model) {
    _cutoffTimer?.cancel();
    _cutoffTimer = null;

    final cutoff = model.nextCutoffTimestamp;
    if (cutoff == null) return;

    final diff = cutoff.difference(DateTime.now().toUtc());
    // Avoid scheduling absurdly long timers (> 7 days) — app resume refreshes anyway.
    if (diff.isNegative || diff > const Duration(days: 7)) return;

    final jitterMs = model.isFreePromo ? _random.nextInt(15000) : 1000;
    _cutoffTimer = Timer(diff + Duration(milliseconds: jitterMs), () {
      refresh();
    });
  }

  Future<void> _stopRealtime() async {
    final userCh = _userChannel;
    final globalCh = _globalConfigChannel;
    _userChannel = null;
    _globalConfigChannel = null;

    try {
      final client = Supabase.instance.client;
      if (userCh != null) await client.removeChannel(userCh);
      if (globalCh != null) await client.removeChannel(globalCh);
    } catch (_) {}
  }

  @override
  Future<void> close() async {
    _jitterTimer?.cancel();
    _cutoffTimer?.cancel();
    await _cacheSub?.cancel();
    await _stopRealtime();
    return super.close();
  }
}
