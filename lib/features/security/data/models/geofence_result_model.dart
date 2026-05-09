import '../../domain/entities/geofence_result.dart';

class GeofenceResultModel extends GeofenceResult {
  const GeofenceResultModel({
    required super.withinArea,
    required super.distanceFromCenter,
    super.error,
  });

  factory GeofenceResultModel.fromJson(Map<String, dynamic> json) {
    return GeofenceResultModel(
      withinArea: json['withinArea'] as bool,
      distanceFromCenter: (json['distanceFromCenter'] as num).toDouble(),
      error: json['error'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'withinArea': withinArea,
      'distanceFromCenter': distanceFromCenter,
      'error': error,
    };
  }
}
