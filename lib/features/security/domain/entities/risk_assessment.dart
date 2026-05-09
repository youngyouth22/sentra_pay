import 'package:equatable/equatable.dart';

class RiskAssessment extends Equatable {
  final double riskScore;
  final bool authorized;
  final List<String> reasons;

  const RiskAssessment({
    required this.riskScore,
    required this.authorized,
    required this.reasons,
  });

  @override
  List<Object?> get props => [riskScore, authorized, reasons];
}
