import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/kyc_result.dart';
import '../../domain/entities/user_session.dart';
import '../../domain/repositories/kyc_repository.dart';
import '../datasources/kyc_remote_data_source.dart';

class KycRepositoryImpl implements KycRepository {
  final KycRemoteDataSource remoteDataSource;

  KycRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, KycResult>> checkKyc({
    required String phoneNumber,
    required String fullName,
    required String idNumber,
  }) async {
    try {
      final remoteKyc = await remoteDataSource.checkKyc(
        phoneNumber: phoneNumber,
        fullName: fullName,
        idNumber: idNumber,
      );
      return Right(remoteKyc);
    } on KycException catch (e) {
      return Left(KycFailure(e.message));
    } catch (e) {
      return Left(KycFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserSession>> autoFillKyc(String phoneNumber) async {
    try {
      final remoteSession = await remoteDataSource.autoFillKyc(phoneNumber);
      return Right(remoteSession);
    } on KycException catch (e) {
      return Left(KycFailure(e.message));
    } catch (e) {
      return Left(KycFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> checkKycMatch({required String phoneNumber, required String name}) async {
    try {
      final match = await remoteDataSource.checkKycMatch(phoneNumber: phoneNumber, name: name);
      return Right(match);
    } on KycException catch (e) {
      return Left(KycFailure(e.message));
    } catch (e) {
      return Left(KycFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> checkKycTenure(String phoneNumber) async {
    try {
      final tenure = await remoteDataSource.checkKycTenure(phoneNumber);
      return Right(tenure);
    } on KycException catch (e) {
      return Left(KycFailure(e.message));
    } catch (e) {
      return Left(KycFailure(e.toString()));
    }
  }
}
