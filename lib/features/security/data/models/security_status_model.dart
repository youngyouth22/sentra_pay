import '../../domain/entities/security_status.dart';

class SecurityStatusModel extends SecurityStatus {
  const SecurityStatusModel({
    required super.safe,
    required super.riskScore,
    required super.recommendation,
    required super.trustDecision,
  });

  factory SecurityStatusModel.fromJson(Map<String, dynamic> json) {
    return SecurityStatusModel(
      safe: json['safe'] as bool,
      riskScore: (json['riskScore'] as num).toDouble(),
      recommendation: Recommendation.values.firstWhere(
        (e) => e.name.toLowerCase() == json['recommendation']?.toString().toLowerCase(),
        orElse: () => Recommendation.challenge,
      ),
      trustDecision: TrustDecision.values.firstWhere(
        (e) => e.name.toLowerCase() == json['trustDecision']?.toString().toLowerCase(),
        orElse: () => TrustDecision.challenge,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'safe': safe,
      'riskScore': riskScore,
      'recommendation': recommendation.name,
      'trustDecision': trustDecision.name,
    };
  }
}
