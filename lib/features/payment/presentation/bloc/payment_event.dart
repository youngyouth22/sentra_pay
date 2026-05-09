import 'package:equatable/equatable.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object> get props => [];
}

class InitiateTransactionEvent extends PaymentEvent {
  final double amount;
  final String phoneNumber;
  final String? receiverName;

  const InitiateTransactionEvent({
    required this.amount,
    required this.phoneNumber,
    this.receiverName,
  });

  @override
  List<Object> get props => [amount, phoneNumber];
}

class CreateEscrowEvent extends PaymentEvent {
  final double amount;
  final String receiverPhone;

  const CreateEscrowEvent({
    required this.amount,
    required this.receiverPhone,
  });

  @override
  List<Object> get props => [amount, receiverPhone];
}

class ReleaseEscrowEvent extends PaymentEvent {
  final String escrowId;

  const ReleaseEscrowEvent({required this.escrowId});

  @override
  List<Object> get props => [escrowId];
}

class LoadTransactionsEvent extends PaymentEvent {}

class ApproveTransactionEvent extends PaymentEvent {
  final String transactionId;

  const ApproveTransactionEvent({required this.transactionId});

  @override
  List<Object> get props => [transactionId];
}
