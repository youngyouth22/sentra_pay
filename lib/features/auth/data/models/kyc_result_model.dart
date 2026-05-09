import '../../domain/entities/kyc_result.dart';

class KycResultModel extends KycResult {
  const KycResultModel({
    required super.verified,
    required super.matchScore,
    required super.nameMatch,
    required super.idMatch,
  });

  factory KycResultModel.fromJson(Map<String, dynamic> json) {
    return KycResultModel(
      verified: json['match'] as bool? ?? false,
      matchScore: (json['matchScore'] as num? ?? 0.0).toDouble(),
      nameMatch: !(json['mismatchedFields'] as List? ?? []).contains('fullName'),
      idMatch: !(json['mismatchedFields'] as List? ?? []).contains('idNumber'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'match': verified,
      'matchScore': matchScore,
      'mismatchedFields': [
        if (!nameMatch) 'fullName',
        if (!idMatch) 'idNumber',
      ],
    };
  }
}
