import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/trust_evaluation.dart';
import '../../domain/repositories/trust_repository.dart';
import '../datasources/trust_remote_data_source.dart';

class TrustRepositoryImpl implements TrustRepository {
  final TrustRemoteDataSource remoteDataSource;

  TrustRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, TrustEvaluation>> evaluateTrust({
    required String phoneNumber,
    required double transactionAmount,
    required String transactionCurrency,
    String? senderPhone,
    String? deviceId,
  }) async {
    try {
      final remoteTrust = await remoteDataSource.evaluateTrust(
        phoneNumber: phoneNumber,
        transactionAmount: transactionAmount,
        transactionCurrency: transactionCurrency,
        senderPhone: senderPhone,
        deviceId: deviceId,
      );
      return Right(remoteTrust);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> reportFraud({
    required String phoneNumber,
    required String reason,
    required String category,
  }) async {
    try {
      await remoteDataSource.reportFraud(
        phoneNumber: phoneNumber,
        reason: reason,
        category: category,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
