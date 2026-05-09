import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/transaction_initiation.dart';
import '../entities/escrow_transaction.dart';
import '../entities/transaction.dart';

abstract class PaymentRepository {
  Future<Either<Failure, TransactionInitiation>> initiateTransaction({
    required String phoneNumber,
    required double amount,
  });

  Future<Either<Failure, EscrowTransaction>> createEscrow({
    required String senderPhone,
    required String receiverPhone,
    required double amount,
  });

  Future<Either<Failure, EscrowTransaction>> releaseEscrow({
    required String escrowId,
  });

  Future<Either<Failure, List<Transaction>>> getTransactions();

  Future<Either<Failure, void>> saveTransaction(Transaction transaction);
}
