import 'package:equatable/equatable.dart';

/// Result of Step A of the Silent Auth flow.
///
/// Contains the [authorizationUrl] to open in the browser and the
/// [state] token required for the subsequent verification step.
class SilentVerifyInit extends Equatable {
  final String authorizationUrl;
  final String state;

  const SilentVerifyInit({
    required this.authorizationUrl,
    required this.state,
  });

  @override
  List<Object?> get props => [authorizationUrl, state];
}
