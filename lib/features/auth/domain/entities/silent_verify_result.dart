import 'package:equatable/equatable.dart';

/// Result of Step D of the Silent Auth flow.
///
/// [success] indicates the call succeeded; [verified] indicates the phone
/// number was positively confirmed by the telecom operator.
class SilentVerifyResult extends Equatable {
  final bool success;
  final bool verified;

  const SilentVerifyResult({
    required this.success,
    required this.verified,
  });

  @override
  List<Object?> get props => [success, verified];
}
