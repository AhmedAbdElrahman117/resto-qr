import 'dart:async';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Core/Database/cache_keys.dart';
import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Feature/Auth/Repo/login_repo.dart';
import 'package:resto_qr/Feature/Auth/View%20Model/Login%20Cubit/login_state.dart';

class LoginCubit extends HydratedCubit<LoginState> with SafeCubit {
  LoginCubit() : super(LoginInitialState()) {
    _cacheSub = _cache.events.listen(_handleCacheEvent);
  }

  final LoginRepo _repo = LoginRepo();
  final CacheManager _cache = CacheManager();
  StreamSubscription<CacheChangeEvent>? _cacheSub;

  void _handleCacheEvent(CacheChangeEvent event) {
    if (event.entityType == CacheEntity.profile &&
        event.type == CacheChangeType.invalidated) {
      syncProfileIfInvalidated();
    }
  }

  void loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    safeEmit(LoginLoading());

    var user = await _repo.loginWithEmailAndPassword(
      email: email,
      password: password,
    );

    user.fold(
      (l) => safeEmit(LoginFailed(message: l.message)),
      (r) {
        safeEmit(LoginSuccess(user: r, openHome: true));
      },
    );
  }

  void quickLogin({required UserModel user, required bool openHome}) {
    _cache.onProfileSaved(user);
    safeEmit(LoginSuccess(user: user, openHome: openHome));
  }

  /// Syncs profile info from Drift cache, hitting Supabase only if invalidated.
  Future<void> syncProfileIfInvalidated({bool forceRefresh = false}) async {
    final currentUser = state.user;
    final userId = currentUser.id;
    if (userId == null || userId.isEmpty) return;

    // Seed Drift on first run for already-logged-in users hydrated via HydratedBloc.
    if (!forceRefresh) {
      final hasDriftRow = await _cache.db.getCachedProfile(userId);
      if (hasDriftRow == null) {
        await _cache.onProfileSaved(currentUser);
        return;
      }

      if (await _cache.isProfileValid(userId)) {
        safeEmit(LoginSuccess(user: hasDriftRow, openHome: false));
        return;
      }
    }

    final res = await _repo.getProfile(
      userId: userId,
      forceRefresh: forceRefresh,
    );

    res.fold(
      (_) {},
      (freshUser) => safeEmit(LoginSuccess(user: freshUser, openHome: false)),
    );
  }

  void logout() async {
    safeEmit(SignOutLoading());

    var res = await _repo.logout();

    res.fold(
      (l) => safeEmit(SignOutFailed(message: l.message)),
      (r) async {
        await clear();
        safeEmit(SignOutSuccess());
        safeEmit(LoginInitialState());
      },
    );
  }

  @override
  LoginState? fromJson(Map<String, dynamic> json) {
    try {
      return LoginSuccess(
        user: UserModel.fromJson(json),
        openHome: true,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(LoginState state) {
    if (state is LoginSuccess) {
      return state.user.toJson();
    }
    return null;
  }

  @override
  Future<void> close() {
    _cacheSub?.cancel();
    return super.close();
  }
}
