import 'package:equatable/equatable.dart';

abstract class KycEvent extends Equatable {
  const KycEvent();

  @override
  List<Object> get props => [];
}

class CheckKycEvent extends KycEvent {
  final String phoneNumber;
  final String fullName;
  final String idNumber;

  const CheckKycEvent({
    required this.phoneNumber,
    required this.fullName,
    required this.idNumber,
  });

  @override
  List<Object> get props => [phoneNumber, fullName, idNumber];
}
