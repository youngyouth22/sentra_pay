import 'package:equatable/equatable.dart';

class UserSession extends Equatable {
  final String fullName;
  final String address;
  final String? email;
  final String dateOfBirth;
  final String phoneNumber;
  final bool isVerified;

  const UserSession({
    required this.fullName,
    required this.address,
    this.email,
    required this.dateOfBirth,
    required this.phoneNumber,
    this.isVerified = false,
  });

  UserSession copyWith({
    String? fullName,
    String? address,
    String? email,
    String? dateOfBirth,
    String? phoneNumber,
    bool? isVerified,
  }) {
    return UserSession(
      fullName: fullName ?? this.fullName,
      address: address ?? this.address,
      email: email ?? this.email,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  @override
  List<Object?> get props => [
        fullName,
        address,
        email,
        dateOfBirth,
        phoneNumber,
        isVerified,
      ];
}
