import '../../domain/entities/trust_evaluation.dart';

class TrustEvaluationModel extends TrustEvaluation {
  const TrustEvaluationModel({
    required super.phoneNumber,
    required super.riskScore,
    required super.riskLevel,
    required super.decision,
    required super.confidence,
    super.signals,
    super.recommendedAction,
    super.explanation,
    required super.evaluatedAt,
  });

  factory TrustEvaluationModel.fromJson(Map<String, dynamic> json) {
    return TrustEvaluationModel(
      phoneNumber: json['phone_number'] as String,
      riskScore: (json['risk_score'] as num).toDouble(),
      riskLevel: json['risk_level'] as String,
      decision: json['decision'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      signals: json['signals'] as Map<String, dynamic>?,
      recommendedAction: json['recommended_action'] as String?,
      explanation: json['explanation'] as String?,
      evaluatedAt: DateTime.parse(json['evaluated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone_number': phoneNumber,
      'risk_score': riskScore,
      'risk_level': riskLevel,
      'decision': decision,
      'confidence': confidence,
      'signals': signals,
      'recommended_action': recommendedAction,
      'explanation': explanation,
      'evaluated_at': evaluatedAt.toIso8601String(),
    };
  }
}
