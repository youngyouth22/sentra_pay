import 'package:equatable/equatable.dart';

/// Result of the hardware binding step.
///
/// [success] indicates the binding call succeeded.
/// [deviceId] is the device identifier (may not be returned by the API).
/// [status] is the binding status (may not be returned by the API).
class DeviceBinding extends Equatable {
  final bool success;
  final String? deviceId;
  final String? status;

  const DeviceBinding({
    required this.success,
    this.deviceId,
    this.status,
  });

  @override
  List<Object?> get props => [success, deviceId, status];
}
