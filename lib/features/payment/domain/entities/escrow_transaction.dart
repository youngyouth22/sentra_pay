import 'package:equatable/equatable.dart';

class EscrowTransaction extends Equatable {
  final String escrowId;
  final String status;
  final double amount;
  final String? transactionId; // Added for release response

  const EscrowTransaction({
    required this.escrowId,
    required this.status,
    required this.amount,
    this.transactionId,
  });

  @override
  List<Object?> get props => [escrowId, status, amount, transactionId];
}
