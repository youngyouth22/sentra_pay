import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/trust_evaluation.dart';
import '../repositories/trust_repository.dart';

class EvaluateTrustUseCase implements UseCase<TrustEvaluation, EvaluateTrustParams> {
  final TrustRepository repository;

  EvaluateTrustUseCase(this.repository);

  @override
  Future<Either<Failure, TrustEvaluation>> call(EvaluateTrustParams params) async {
    return await repository.evaluateTrust(
      phoneNumber: params.phoneNumber,
      transactionAmount: params.transactionAmount,
      transactionCurrency: params.transactionCurrency,
      senderPhone: params.senderPhone,
      deviceId: params.deviceId,
    );
  }
}

class EvaluateTrustParams {
  final String phoneNumber;
  final double transactionAmount;
  final String transactionCurrency;
  final String? senderPhone;
  final String? deviceId;

  const EvaluateTrustParams({
    required this.phoneNumber,
    required this.transactionAmount,
    required this.transactionCurrency,
    this.senderPhone,
    this.deviceId,
  });
}
