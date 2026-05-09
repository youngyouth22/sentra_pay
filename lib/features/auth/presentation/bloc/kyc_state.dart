import 'package:equatable/equatable.dart';
import '../../domain/entities/kyc_result.dart';

abstract class KycState extends Equatable {
  const KycState();

  @override
  List<Object?> get props => [];
}

class KycInitial extends KycState {}

class KycLoading extends KycState {}

class KycVerified extends KycState {
  final KycResult result;

  const KycVerified({required this.result});

  @override
  List<Object?> get props => [result];
}

class KycFailed extends KycState {
  final KycResult result;

  const KycFailed({required this.result});

  @override
  List<Object?> get props => [result];
}

class KycError extends KycState {
  final String message;

  const KycError({required this.message});

  @override
  List<Object?> get props => [message];
}
