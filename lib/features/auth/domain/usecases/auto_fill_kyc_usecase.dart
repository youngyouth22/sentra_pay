import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_session.dart';
import '../repositories/kyc_repository.dart';

class AutoFillKycUseCase {
  final KycRepository repository;

  AutoFillKycUseCase(this.repository);

  Future<Either<Failure, UserSession>> call(String phoneNumber) async {
    // 1. Attempt operator-certified auto-fill (NaC KYC Fill-in)
    final autoFillResult = await repository.autoFillKyc(phoneNumber);

    return autoFillResult.fold(
      (failure) async {
        // 2. Fallback: Check line tenure if auto-fill is unavailable
        // This helps decide if we can trust the number for manual entry fallback
        final tenureResult = await repository.checkKycTenure(phoneNumber);
        
        return tenureResult.fold(
          (_) => Left(failure), // If both fail, return original failure
          (days) {
            if (days < 30) {
              return const Left(KycFailure('Identity retrieval failed and account is too new for secure onboarding.'));
            }
            // Return failure but with specific context for UI to trigger Manual Entry + KYC Match
            return const Left(KycFailure('AUTO_FILL_UNAVAILABLE'));
          },
        );
      },
      (session) async {
        // 3. Enhancement: Even if auto-fill works, check tenure for extra security score
        final tenureResult = await repository.checkKycTenure(phoneNumber);
        final tenureDays = tenureResult.getOrElse(() => 0);
        
        // Return enriched session
        return Right(session.copyWith(
          isVerified: true,
          // In a real app, we'd store tenure in the session model
        ));
      },
    );
  }
}
