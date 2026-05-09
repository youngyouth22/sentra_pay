import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/kyc_result.dart';
import '../repositories/kyc_repository.dart';

class CheckKycUseCase implements UseCase<KycResult, CheckKycParams> {
  final KycRepository repository;

  CheckKycUseCase(this.repository);

  @override
  Future<Either<Failure, KycResult>> call(CheckKycParams params) async {
    return await repository.checkKyc(
      phoneNumber: params.phoneNumber,
      fullName: params.fullName,
      idNumber: params.idNumber,
    );
  }
}

class CheckKycParams extends Equatable {
  final String phoneNumber;
  final String fullName;
  final String idNumber;

  const CheckKycParams({
    required this.phoneNumber,
    required this.fullName,
    required this.idNumber,
  });

  @override
  List<Object?> get props => [phoneNumber, fullName, idNumber];
}
