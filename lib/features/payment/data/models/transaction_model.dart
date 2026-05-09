import '../../domain/entities/transaction.dart';

class TransactionModel extends Transaction {
  const TransactionModel({
    required super.id,
    required super.amount,
    required super.currency,
    required super.status,
    required super.createdAt,
    super.receiverName,
    super.receiverPhone,
    super.riskScore,
    super.riskLevel,
    super.decision,
    super.recommendedAction,
    super.explanation,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] ?? json['transactionId'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] ?? 'XAF',
      status: json['status'] ?? (json['approved'] == true ? 'APPROVED' : 'FAILED'),
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      receiverName: json['receiverName'] as String?,
      receiverPhone: json['receiverPhone'] as String?,
      riskScore: (json['risk_score'] as num?)?.toDouble(),
      riskLevel: json['risk_level'] as String?,
      decision: json['decision'] as String?,
      recommendedAction: json['recommended_action'] as String?,
      explanation: json['explanation'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'currency': currency,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'receiverName': receiverName,
      'receiverPhone': receiverPhone,
      'risk_score': riskScore,
      'risk_level': riskLevel,
      'decision': decision,
      'recommended_action': recommendedAction,
      'explanation': explanation,
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'currency': currency,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'receiverName': receiverName,
      'receiverPhone': receiverPhone,
      'riskScore': riskScore,
      'riskLevel': riskLevel,
      'decision': decision,
      'recommendedAction': recommendedAction,
      'explanation': explanation,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      amount: map['amount'] as double,
      currency: map['currency'] as String,
      status: map['status'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      receiverName: map['receiverName'] as String?,
      receiverPhone: map['receiverPhone'] as String?,
      riskScore: map['riskScore'] as double?,
      riskLevel: map['riskLevel'] as String?,
      decision: map['decision'] as String?,
      recommendedAction: map['recommendedAction'] as String?,
      explanation: map['explanation'] as String?,
    );
  }
}
