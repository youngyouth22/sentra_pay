import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/escrow_transaction.dart';
import '../repositories/payment_repository.dart';

class CreateEscrowParams {
  final String senderPhone;
  final String receiverPhone;
  final double amount;

  CreateEscrowParams({
    required this.senderPhone,
    required this.receiverPhone,
    required this.amount,
  });
}

class CreateEscrowUseCase implements UseCase<EscrowTransaction, CreateEscrowParams> {
  final PaymentRepository repository;

  CreateEscrowUseCase(this.repository);

  @override
  Future<Either<Failure, EscrowTransaction>> call(CreateEscrowParams params) async {
    return await repository.createEscrow(
      senderPhone: params.senderPhone,
      receiverPhone: params.receiverPhone,
      amount: params.amount,
    );
  }
}
