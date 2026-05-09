import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/transaction_initiation.dart';
import '../../domain/entities/escrow_transaction.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_remote_data_source.dart';
import '../datasources/payment_local_data_source.dart';
import '../models/transaction_model.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDataSource remoteDataSource;
  final PaymentLocalDataSource localDataSource;

  PaymentRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, TransactionInitiation>> initiateTransaction({
    required String phoneNumber,
    required double amount,
  }) async {
    try {
      final result = await remoteDataSource.initiateTransaction(
        phoneNumber: phoneNumber,
        amount: amount,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, EscrowTransaction>> createEscrow({
    required String senderPhone,
    required String receiverPhone,
    required double amount,
  }) async {
    try {
      final result = await remoteDataSource.createEscrow(
        senderPhone: senderPhone,
        receiverPhone: receiverPhone,
        amount: amount,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, EscrowTransaction>> releaseEscrow({
    required String escrowId,
  }) async {
    try {
      final result = await remoteDataSource.releaseEscrow(
        escrowId: escrowId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions() async {
    try {
      final result = await localDataSource.getTransactions();
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveTransaction(Transaction transaction) async {
    try {
      final model = TransactionModel(
        id: transaction.id,
        amount: transaction.amount,
        currency: transaction.currency,
        status: transaction.status,
        createdAt: transaction.createdAt,
        receiverName: transaction.receiverName,
        receiverPhone: transaction.receiverPhone,
        riskScore: transaction.riskScore,
        riskLevel: transaction.riskLevel,
        decision: transaction.decision,
        recommendedAction: transaction.recommendedAction,
        explanation: transaction.explanation,
      );
      await localDataSource.cacheTransaction(model);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
