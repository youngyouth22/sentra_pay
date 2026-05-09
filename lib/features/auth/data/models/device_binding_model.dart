import '../../domain/entities/device_binding.dart';

class DeviceBindingModel extends DeviceBinding {
  const DeviceBindingModel({
    required super.success,
    super.deviceId,
    super.status,
  });

  factory DeviceBindingModel.fromJson(Map<String, dynamic> json) {
    return DeviceBindingModel(
      success: json['success'] as bool,
      deviceId: json['deviceId'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      if (deviceId != null) 'deviceId': deviceId,
      if (status != null) 'status': status,
    };
  }
}
