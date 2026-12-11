import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Core/Services/supabase_function.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/either.dart';

class OtpRepo {
  OtpRepo._();

  static OtpRepo? _instance;

  factory OtpRepo() => _instance ??= OtpRepo._();

  final SupabaseFunction _function = .new();

  Future<Either<AppException, Unit>> sendOTP({required String email}) async {
    try {
      var res = await _function
          .call(
            name: 'send_otp',
            body: {'email': email},
          )
          .timeout(const .new(seconds: 15));

      if (res.status == 200) {
        return right(unit);
      } else {
        return left(
          UnknownException(errorDetails: AppLocalization.current.otpSendFailed),
        );
      }
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(
          error: e,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<AppException, Unit>> verifyOTP({
    required String email,
    required String code,
  }) async {
    try {
      var res = await _function
          .call(
            name: 'verify_otp',
            body: {'email': email, 'code': code},
          )
          .timeout(const .new(seconds: 15));

      if (res.status == 200) {
        return right(unit);
      } else {
        return left(
          UnknownException(
            errorDetails: AppLocalization.current.otpVerificationFailed,
          ),
        );
      }
    } catch (e, stackTrace) {
      return left(
        ExceptionHandler.handle(
          error: e,
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
