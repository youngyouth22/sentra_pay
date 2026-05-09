import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/silent_verify_init.dart';
import '../repositories/auth_repository.dart';

class InitSilentVerifyUseCase
    implements UseCase<SilentVerifyInit, InitSilentVerifyParams> {
  final AuthRepository repository;

  InitSilentVerifyUseCase(this.repository);

  @override
  Future<Either<Failure, SilentVerifyInit>> call(
      InitSilentVerifyParams params) async {
    return await repository.initSilentVerify(
        params.phoneNumber, params.redirectUri);
  }
}

class InitSilentVerifyParams extends Equatable {
  final String phoneNumber;
  final String redirectUri;

  const InitSilentVerifyParams({
    required this.phoneNumber,
    required this.redirectUri,
  });

  @override
  List<Object?> get props => [phoneNumber, redirectUri];
}
