import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/device_binding.dart';
import '../entities/silent_verify_init.dart';
import '../entities/silent_verify_result.dart';

abstract class AuthRepository {
  /// Initiates the silent verification flow.
  /// Returns the [SilentVerifyInit] containing the auth URL and state token.
  Future<Either<Failure, SilentVerifyInit>> initSilentVerify(
      String phoneNumber, String redirectUri);

  /// Completes the silent verification using the code received via deep link.
  Future<Either<Failure, SilentVerifyResult>> verifySilentAuth(
      String phoneNumber, String code, String state);

  /// Binds the current device to the authenticated phone number.
  Future<Either<Failure, DeviceBinding>> bindDevice(
      String phoneNumber, String? deviceId);
}
