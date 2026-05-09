import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/geofence_result.dart';
import '../repositories/security_repository.dart';

class CheckGeofenceParams {
  final String phoneNumber;
  final double latitude;
  final double longitude;
  final double radius;

  CheckGeofenceParams({
    required this.phoneNumber,
    required this.latitude,
    required this.longitude,
    required this.radius,
  });
}

class CheckGeofenceUseCase implements UseCase<GeofenceResult, CheckGeofenceParams> {
  final SecurityRepository repository;

  CheckGeofenceUseCase(this.repository);

  @override
  Future<Either<Failure, GeofenceResult>> call(CheckGeofenceParams params) async {
    return await repository.checkGeofence(
      phoneNumber: params.phoneNumber,
      latitude: params.latitude,
      longitude: params.longitude,
      radius: params.radius,
    );
  }
}
