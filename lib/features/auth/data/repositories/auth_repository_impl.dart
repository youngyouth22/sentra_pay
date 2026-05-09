import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/device_binding.dart';
import '../../domain/entities/silent_verify_init.dart';
import '../../domain/entities/silent_verify_result.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, SilentVerifyInit>> initSilentVerify(
      String phoneNumber, String redirectUri) async {
    try {
      final remoteInit =
          await remoteDataSource.initSilentVerify(phoneNumber, redirectUri);
      return Right(remoteInit);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SilentVerifyResult>> verifySilentAuth(
      String phoneNumber, String code, String state) async {
    try {
      final remoteVerify =
          await remoteDataSource.verifySilentAuth(phoneNumber, code, state);
      return Right(remoteVerify);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DeviceBinding>> bindDevice(
      String phoneNumber, String? deviceId) async {
    try {
      final remoteBind =
          await remoteDataSource.bindDevice(phoneNumber, deviceId);
      return Right(remoteBind);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
