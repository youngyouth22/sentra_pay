import '../../domain/entities/silent_verify_init.dart';

class SilentVerifyInitModel extends SilentVerifyInit {
  const SilentVerifyInitModel({
    required super.authorizationUrl,
    required super.state,
  });

  factory SilentVerifyInitModel.fromJson(Map<String, dynamic> json) {
    return SilentVerifyInitModel(
      authorizationUrl: json['authorizationUrl'] as String,
      state: json['state'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'authorizationUrl': authorizationUrl,
      'state': state,
    };
  }
}
