import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/geofence_result.dart';
import '../../domain/entities/risk_assessment.dart';
import '../../domain/repositories/security_repository.dart';
import '../datasources/security_remote_data_source.dart';

class SecurityRepositoryImpl implements SecurityRepository {
  final SecurityRemoteDataSource remoteDataSource;

  SecurityRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, GeofenceResult>> checkGeofence({
    required String phoneNumber,
    required double latitude,
    required double longitude,
    required double radius,
  }) async {
    try {
      final result = await remoteDataSource.checkGeofence(
        phoneNumber: phoneNumber,
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, RiskAssessment>> performPreAuthCheck({
    required String phoneNumber,
    required double transactionAmount,
  }) async {
    try {
      final result = await remoteDataSource.performPreAuthCheck(
        phoneNumber: phoneNumber,
        transactionAmount: transactionAmount,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> checkSimSwap(String phoneNumber) async {
    try {
      final isSwapped = await remoteDataSource.checkSimSwap(phoneNumber);
      return Right(isSwapped);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
