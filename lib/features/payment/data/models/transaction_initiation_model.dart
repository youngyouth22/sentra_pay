import '../../domain/entities/transaction_initiation.dart';

class TransactionInitiationModel extends TransactionInitiation {
  const TransactionInitiationModel({
    required super.transactionId,
    required super.approved,
    required super.riskScore,
    super.riskLevel,
    super.decision,
    super.recommendedAction,
    super.explanation,
    super.requiresChallenge,
    super.status,
  });

  factory TransactionInitiationModel.fromJson(Map<String, dynamic> json) {
    return TransactionInitiationModel(
      transactionId: (json['transactionId'] ?? '') as String,
      approved: (json['approved'] ?? true) as bool,
      riskScore: (json['risk_score'] as num?)?.toDouble() ?? 0.0,
      riskLevel: json['risk_level'] as String?,
      decision: json['decision'] as String?,
      recommendedAction: json['recommended_action'] as String?,
      explanation: json['explanation'] as String?,
      requiresChallenge: json['decision'] == 'STEP_UP' || json['risk_level'] == 'MEDIUM' || (json['requiresChallenge'] ?? false) as bool,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transactionId': transactionId,
      'approved': approved,
      'risk_score': riskScore,
      'risk_level': riskLevel,
      'decision': decision,
      'recommended_action': recommendedAction,
      'explanation': explanation,
      'requiresChallenge': requiresChallenge,
      'status': status,
    };
  }
}
