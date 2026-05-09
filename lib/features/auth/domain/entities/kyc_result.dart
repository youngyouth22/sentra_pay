import 'package:equatable/equatable.dart';

/// Domain entity returned by the KYC check endpoint.
///
/// [verified]   — whether the identity was successfully confirmed.
/// [matchScore] — confidence score in the range [0.0, 1.0].
/// [nameMatch]  — whether the full name matched the telecom record.
/// [idMatch]    — whether the ID number matched the telecom record.
class KycResult extends Equatable {
  final bool verified;
  final double matchScore;
  final bool nameMatch;
  final bool idMatch;

  const KycResult({
    required this.verified,
    required this.matchScore,
    required this.nameMatch,
    required this.idMatch,
  });

  @override
  List<Object?> get props => [verified, matchScore, nameMatch, idMatch];
}
