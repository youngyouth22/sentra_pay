import 'package:equatable/equatable.dart';

enum TrustDecision { allow, challenge, block }
enum Recommendation { proceed, challenge, block }

class SecurityStatus extends Equatable {
  final bool safe;
  final double riskScore;
  final Recommendation recommendation;
  final TrustDecision trustDecision;

  const SecurityStatus({
    required this.safe,
    required this.riskScore,
    required this.recommendation,
    required this.trustDecision,
  });

  @override
  List<Object?> get props => [safe, riskScore, recommendation, trustDecision];
}
