import 'package:equatable/equatable.dart';
import '../../domain/entities/trust_evaluation.dart';

abstract class TrustState extends Equatable {
  const TrustState();

  @override
  List<Object?> get props => [];
}

class TrustInitial extends TrustState {}

class TrustLoading extends TrustState {}

class TrustLoaded extends TrustState {
  final TrustEvaluation evaluation;

  const TrustLoaded(this.evaluation);

  @override
  List<Object?> get props => [evaluation];
}

class TrustError extends TrustState {
  final String message;

  const TrustError(this.message);

  @override
  List<Object?> get props => [message];
}

class FraudReported extends TrustState {
  final String message;

  const FraudReported({this.message = 'Fraud report submitted successfully'});

  @override
  List<Object?> get props => [message];
}
