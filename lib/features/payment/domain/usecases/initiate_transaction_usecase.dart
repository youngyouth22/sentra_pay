import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/transaction_initiation.dart';
import '../repositories/payment_repository.dart';

class InitiateTransactionParams {
  final String phoneNumber;
  final double amount;

  InitiateTransactionParams({required this.phoneNumber, required this.amount});
}

class InitiateTransactionUseCase implements UseCase<TransactionInitiation, InitiateTransactionParams> {
  final PaymentRepository repository;

  InitiateTransactionUseCase(this.repository);

  @override
  Future<Either<Failure, TransactionInitiation>> call(InitiateTransactionParams params) async {
    return await repository.initiateTransaction(
      phoneNumber: params.phoneNumber,
      amount: params.amount,
    );
  }
}
