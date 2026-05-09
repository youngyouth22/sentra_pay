import 'package:equatable/equatable.dart';

class TrustEvaluation extends Equatable {
  final String phoneNumber;
  final double riskScore;
  final String riskLevel;
  final String decision;
  final double confidence;
  final Map<String, dynamic>? signals;
  final String? recommendedAction;
  final String? explanation;
  final DateTime evaluatedAt;

  const TrustEvaluation({
    required this.phoneNumber,
    required this.riskScore,
    required this.riskLevel,
    required this.decision,
    required this.confidence,
    this.signals,
    this.recommendedAction,
    this.explanation,
    required this.evaluatedAt,
  });

  @override
  List<Object?> get props => [
        phoneNumber,
        riskScore,
        riskLevel,
        decision,
        confidence,
        signals,
        recommendedAction,
        explanation,
        evaluatedAt,
      ];
}
