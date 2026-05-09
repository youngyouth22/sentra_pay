import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/geofence_result.dart';
import '../entities/risk_assessment.dart';

abstract class SecurityRepository {
  Future<Either<Failure, GeofenceResult>> checkGeofence({
    required String phoneNumber,
    required double latitude,
    required double longitude,
    required double radius,
  });

  Future<Either<Failure, RiskAssessment>> performPreAuthCheck({
    required String phoneNumber,
    required double transactionAmount,
  });

  Future<Either<Failure, bool>> checkSimSwap(String phoneNumber);
}
