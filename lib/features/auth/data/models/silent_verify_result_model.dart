import '../../domain/entities/silent_verify_result.dart';

class SilentVerifyResultModel extends SilentVerifyResult {
  const SilentVerifyResultModel({
    required super.success,
    required super.verified,
  });

  factory SilentVerifyResultModel.fromJson(Map<String, dynamic> json) {
    return SilentVerifyResultModel(
      success: json['success'] as bool,
      verified: json['verified'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'verified': verified,
    };
  }
}
