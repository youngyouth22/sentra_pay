import 'package:equatable/equatable.dart';

abstract class TrustEvent extends Equatable {
  const TrustEvent();

  @override
  List<Object> get props => [];
}

class EvaluateTrustEvent extends TrustEvent {
  final String phoneNumber;
  final double transactionAmount;
  final String transactionCurrency;
  final String? senderPhone;
  final String? deviceId;

  const EvaluateTrustEvent({
    required this.phoneNumber,
    required this.transactionAmount,
    required this.transactionCurrency,
    this.senderPhone,
    this.deviceId,
  });

  @override
  List<Object> get props => [
        phoneNumber,
        transactionAmount,
        transactionCurrency,
        if (senderPhone != null) senderPhone!,
        if (deviceId != null) deviceId!,
      ];
}

class ReportFraudEvent extends TrustEvent {
  final String phoneNumber;
  final String reason;
  final String category;

  const ReportFraudEvent({
    required this.phoneNumber,
    required this.reason,
    required this.category,
  });

  @override
  List<Object> get props => [phoneNumber, reason, category];
}
