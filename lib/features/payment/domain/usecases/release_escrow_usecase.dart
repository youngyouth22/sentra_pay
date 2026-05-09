import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/escrow_transaction.dart';
import '../repositories/payment_repository.dart';

class ReleaseEscrowUseCase implements UseCase<EscrowTransaction, String> {
  final PaymentRepository repository;

  ReleaseEscrowUseCase(this.repository);

  @override
  Future<Either<Failure, EscrowTransaction>> call(String escrowId) async {
    return await repository.releaseEscrow(escrowId: escrowId);
  }
}
