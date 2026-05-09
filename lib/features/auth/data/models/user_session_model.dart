import '../../domain/entities/user_session.dart';

class UserSessionModel extends UserSession {
  const UserSessionModel({
    required super.fullName,
    required super.address,
    super.email,
    required super.dateOfBirth,
    required super.phoneNumber,
    super.isVerified,
  });

  factory UserSessionModel.fromJson(Map<String, dynamic> json, String phoneNumber) {
    return UserSessionModel(
      fullName: json['fullName'] as String? ?? '',
      address: json['address'] as String? ?? '',
      email: json['email'] as String?,
      dateOfBirth: json['dateOfBirth'] as String? ?? '',
      phoneNumber: phoneNumber,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'address': address,
      'email': email,
      'dateOfBirth': dateOfBirth,
      'phoneNumber': phoneNumber,
    };
  }
}
