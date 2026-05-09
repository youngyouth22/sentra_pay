import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/trust_evaluation.dart';

abstract class TrustRepository {
  Future<Either<Failure, TrustEvaluation>> evaluateTrust({
    required String phoneNumber,
    required double transactionAmount,
    required String transactionCurrency,
    String? senderPhone,
    String? deviceId,
  });
  Future<Either<Failure, void>> reportFraud({
    required String phoneNumber,
    required String reason,
    required String category,
  });
}
