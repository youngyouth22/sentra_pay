import '../../domain/entities/risk_assessment.dart';

class RiskAssessmentModel extends RiskAssessment {
  const RiskAssessmentModel({
    required super.riskScore,
    required super.authorized,
    required super.reasons,
  });

  factory RiskAssessmentModel.fromJson(Map<String, dynamic> json) {
    return RiskAssessmentModel(
      riskScore: (json['riskScore'] as num).toDouble(),
      authorized: json['authorized'] as bool,
      reasons: List<String>.from(json['reasons'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'riskScore': riskScore,
      'authorized': authorized,
      'reasons': reasons,
    };
  }
}
