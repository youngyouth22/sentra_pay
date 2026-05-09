import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/security_repository.dart';

class CheckSimSwapUseCase implements UseCase<bool, String> {
  final SecurityRepository repository;

  CheckSimSwapUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(String phoneNumber) async {
    return await repository.checkSimSwap(phoneNumber);
  }
}
