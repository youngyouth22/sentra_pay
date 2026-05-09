import 'package:equatable/equatable.dart';

class GeofenceResult extends Equatable {
  final bool withinArea;
  final double distanceFromCenter;
  final String? error;

  const GeofenceResult({
    required this.withinArea,
    required this.distanceFromCenter,
    this.error,
  });

  @override
  List<Object?> get props => [withinArea, distanceFromCenter, error];
}
