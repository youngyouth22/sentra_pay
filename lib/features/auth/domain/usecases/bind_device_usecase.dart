import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/device_binding.dart';
import '../repositories/auth_repository.dart';

class BindDeviceUseCase implements UseCase<DeviceBinding, BindDeviceParams> {
  final AuthRepository repository;

  BindDeviceUseCase(this.repository);

  @override
  Future<Either<Failure, DeviceBinding>> call(BindDeviceParams params) async {
    return await repository.bindDevice(params.phoneNumber, params.deviceId);
  }
}

class BindDeviceParams extends Equatable {
  final String phoneNumber;
  final String? deviceId;

  const BindDeviceParams({
    required this.phoneNumber,
    this.deviceId,
  });

  @override
  List<Object?> get props => [phoneNumber, deviceId];
}
