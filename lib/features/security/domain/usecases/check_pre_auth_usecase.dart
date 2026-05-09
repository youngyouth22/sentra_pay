import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/risk_assessment.dart';
import '../repositories/security_repository.dart';

class CheckPreAuthUseCase implements UseCase<RiskAssessment, PreAuthParams> {
  final SecurityRepository repository;

  CheckPreAuthUseCase(this.repository);

  @override
  Future<Either<Failure, RiskAssessment>> call(PreAuthParams params) async {
    return await repository.performPreAuthCheck(
      phoneNumber: params.phoneNumber,
      transactionAmount: params.transactionAmount,
    );
  }
}

class PreAuthParams extends Equatable {
  final String phoneNumber;
  final double transactionAmount;

  const PreAuthParams({
    required this.phoneNumber,
    required this.transactionAmount,
  });

  @override
  List<Object?> get props => [phoneNumber, transactionAmount];
}
