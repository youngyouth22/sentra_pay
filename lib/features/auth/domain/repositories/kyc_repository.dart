import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/kyc_result.dart';
import '../entities/user_session.dart';

abstract class KycRepository {
  /// Checks KYC (Identity Verification) against telecom records.
  Future<Either<Failure, KycResult>> checkKyc({
    required String phoneNumber,
    required String fullName,
    required String idNumber,
  });

  /// Automatically fetches user's identity profile.
  Future<Either<Failure, UserSession>> autoFillKyc(String phoneNumber);

  /// Fallback: Matches provided name against operator records.
  Future<Either<Failure, bool>> checkKycMatch({required String phoneNumber, required String name});

  /// Fallback: Checks how long the number has been active.
  Future<Either<Failure, int>> checkKycTenure(String phoneNumber);
}
