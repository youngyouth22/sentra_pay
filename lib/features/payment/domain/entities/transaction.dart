import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final double amount;
  final String currency;
  final String status;
  final DateTime createdAt;
  final String? receiverName;
  final String? receiverPhone;
  final double? riskScore;
  final String? riskLevel;
  final String? decision;
  final String? recommendedAction;
  final String? explanation;

  const Transaction({
    required this.id,
    required this.amount,
    required this.currency,
    required this.status,
    required this.createdAt,
    this.receiverName,
    this.receiverPhone,
    this.riskScore,
    this.riskLevel,
    this.decision,
    this.recommendedAction,
    this.explanation,
  });

  @override
  List<Object?> get props => [
        id,
        amount,
        currency,
        status,
        createdAt,
        receiverName,
        receiverPhone,
        riskScore,
        riskLevel,
        decision,
        recommendedAction,
        explanation,
      ];
}
