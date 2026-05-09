import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/trust_repository.dart';

class ReportFraudUseCase implements UseCase<void, ReportFraudParams> {
  final TrustRepository repository;

  ReportFraudUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ReportFraudParams params) async {
    return await repository.reportFraud(
      phoneNumber: params.phoneNumber,
      reason: params.reason,
      category: params.category,
    );
  }
}

class ReportFraudParams {
  final String phoneNumber;
  final String reason;
  final String category;

  ReportFraudParams({
    required this.phoneNumber,
    required this.reason,
    required this.category,
  });
}
