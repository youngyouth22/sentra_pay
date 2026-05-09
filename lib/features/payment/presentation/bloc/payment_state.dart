import 'package:equatable/equatable.dart';
import '../../domain/entities/transaction_initiation.dart';
import '../../domain/entities/escrow_transaction.dart';
import '../../domain/entities/transaction.dart';

abstract class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object?> get props => [];
}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentSuccess extends PaymentState {
  final TransactionInitiation initiation;

  const PaymentSuccess(this.initiation);

  @override
  List<Object?> get props => [initiation];
}

class EscrowSuccess extends PaymentState {
  final EscrowTransaction escrow;

  const EscrowSuccess(this.escrow);

  @override
  List<Object?> get props => [escrow];
}

class EscrowReleased extends PaymentState {
  final EscrowTransaction escrow;

  const EscrowReleased(this.escrow);

  @override
  List<Object?> get props => [escrow];
}

class TransactionsLoaded extends PaymentState {
  final List<Transaction> transactions;

  const TransactionsLoaded(this.transactions);

  @override
  List<Object?> get props => [transactions];
}

class PaymentError extends PaymentState {
  final String message;

  const PaymentError(this.message);

  @override
  List<Object?> get props => [message];
}
