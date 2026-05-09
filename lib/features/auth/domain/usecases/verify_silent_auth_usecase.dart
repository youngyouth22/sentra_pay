import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/silent_verify_result.dart';
import '../repositories/auth_repository.dart';

class VerifySilentAuthUseCase
    implements UseCase<SilentVerifyResult, VerifySilentAuthParams> {
  final AuthRepository repository;

  VerifySilentAuthUseCase(this.repository);

  @override
  Future<Either<Failure, SilentVerifyResult>> call(
      VerifySilentAuthParams params) async {
    return await repository.verifySilentAuth(
        params.phoneNumber, params.code, params.state);
  }
}

class VerifySilentAuthParams extends Equatable {
  final String phoneNumber;
  final String code;
  final String state;

  const VerifySilentAuthParams({
    required this.phoneNumber,
    required this.code,
    required this.state,
  });

  @override
  List<Object?> get props => [phoneNumber, code, state];
}
