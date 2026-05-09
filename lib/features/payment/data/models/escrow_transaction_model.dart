import '../../domain/entities/escrow_transaction.dart';

class EscrowTransactionModel extends EscrowTransaction {
  const EscrowTransactionModel({
    required super.escrowId,
    required super.status,
    required super.amount,
    super.transactionId,
  });

  factory EscrowTransactionModel.fromJson(Map<String, dynamic> json) {
    return EscrowTransactionModel(
      escrowId: (json['escrowId'] ?? json['transactionId'] ?? '') as String,
      status: (json['status'] ?? 'PENDING') as String,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      transactionId: json['transactionId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'escrowId': escrowId,
      'status': status,
      'amount': amount,
      'transactionId': transactionId,
    };
  }
}
