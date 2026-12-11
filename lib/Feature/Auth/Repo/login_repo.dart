import 'dart:developer';

import 'package:resto_qr/Core/Database/cache_keys.dart';
import 'package:resto_qr/Core/Database/cache_manager.dart';
import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Core/Services/supabase_auth.dart';
import 'package:resto_qr/Core/Services/supabase_rpc.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/either.dart';

class LoginRepo {
  LoginRepo._();

  static LoginRepo? _instance;

  factory LoginRepo() => _instance ??= LoginRepo._();

  final SupabaseAuth _auth = SupabaseAuth();

  final SupabaseRpc _rpc = SupabaseRpc();

  final CacheManager _cache = CacheManager();

  Future<Either<AppException, UserModel>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      var user = await _auth
          .loginWithEmailAndPassword(
            email: email,
            password: password,
          )
          .timeout(const .new(seconds: 15));

      if (user != null) {
        var data = await _rpc
            .call(function: 'user_login', params: {'p_id': user.id})
            .timeout(const .new(seconds: 15));

        final loggedUser = UserModel.fromJson(data);
        await _cache.onProfileSaved(loggedUser);
        return right(loggedUser);
      }

      return left(
        UnknownException(errorDetails: AppLocalization.current.accountNotFound),
      );
    } catch (e, stackTrace) {
      log(e.toString());
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }

  /// Returns cached profile from Drift when valid; otherwise fetches via RPC and caches it.
  Future<Either<AppException, UserModel>> getProfile({
    required String userId,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && await _cache.isProfileValid(userId)) {
      final cached = await _cache.db.getCachedProfile(userId);
      if (cached != null) {
        return right(cached);
      }
    }

    return _cache.coalesce<Either<AppException, UserModel>>(
      CacheKeys.profile(userId),
      () async {
        try {
          final data = await _rpc
              .call(function: 'user_login', params: {'p_id': userId})
              .timeout(const .new(seconds: 15));

          final freshUser = UserModel.fromJson(data);
          await _cache.onProfileSaved(freshUser);
          return right(freshUser);
        } catch (e, stackTrace) {
          return left(
            ExceptionHandler.handle(error: e, stackTrace: stackTrace),
          );
        }
      },
    );
  }

  Future<Either<AppException, Unit>> logout() async {
    try {
      await _auth.logout().timeout(const .new(seconds: 15));
      await _cache.clearAll();
      return right(unit);
    } catch (e, stackTrace) {
      return left(ExceptionHandler.handle(error: e, stackTrace: stackTrace));
    }
  }
}
