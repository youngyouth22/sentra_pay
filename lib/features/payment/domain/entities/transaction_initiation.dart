import 'package:equatable/equatable.dart';

class TransactionInitiation extends Equatable {
  final String transactionId;
  final bool approved;
  final double riskScore;
  final String? riskLevel;
  final String? decision;
  final String? recommendedAction;
  final String? explanation;
  final bool requiresChallenge;
  final String? status; // Keep for backward compatibility if needed

  const TransactionInitiation({
    required this.transactionId,
    required this.approved,
    required this.riskScore,
    this.riskLevel,
    this.decision,
    this.recommendedAction,
    this.explanation,
    this.requiresChallenge = false,
    this.status,
  });

  @override
  List<Object?> get props => [
        transactionId,
        approved,
        riskScore,
        riskLevel,
        decision,
        recommendedAction,
        explanation,
        requiresChallenge,
        status,
      ];
}
