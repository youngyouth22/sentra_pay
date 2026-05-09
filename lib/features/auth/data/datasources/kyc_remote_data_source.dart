import '../../../../core/network/dio_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/kyc_result_model.dart';
import '../models/user_session_model.dart';

abstract class KycRemoteDataSource {
  Future<KycResultModel> checkKyc({
    required String phoneNumber,
    required String fullName,
    required String idNumber,
  });
  Future<UserSessionModel> autoFillKyc(String phoneNumber);
  Future<bool> checkKycMatch({required String phoneNumber, required String name});
  Future<int> checkKycTenure(String phoneNumber);
}

class KycRemoteDataSourceImpl implements KycRemoteDataSource {
  final DioClient dioClient;

  KycRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<KycResultModel> checkKyc({
    required String phoneNumber,
    required String fullName,
    required String idNumber,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/kyc/check',
        data: {
          'phoneNumber': phoneNumber,
          'fullName': fullName,
          'idNumber': idNumber,
        },
      );

      if (response.statusCode == 200) {
        return KycResultModel.fromJson(response.data);
      } else {
        throw KycException(message: 'Failed to check KYC');
      }
    } catch (e) {
      throw KycException(message: e.toString());
    }
  }

  @override
  Future<UserSessionModel> autoFillKyc(String phoneNumber) async {
    try {
      final response = await dioClient.get(
        '/v1/kyc/auto-fill',
        queryParameters: {'phoneNumber': phoneNumber},
      );

      if (response.statusCode == 200) {
        return UserSessionModel.fromJson(response.data, phoneNumber);
      } else {
        throw KycException(message: 'Failed to auto-fill KYC');
      }
    } catch (e) {
      throw KycException(message: e.toString());
    }
  }

  @override
  Future<bool> checkKycMatch({required String phoneNumber, required String name}) async {
    try {
      final response = await dioClient.post(
        '/v1/kyc/match',
        data: {'phoneNumber': phoneNumber, 'name': name},
      );
      return response.data['match'] ?? false;
    } catch (e) {
      throw KycException(message: e.toString());
    }
  }

  @override
  Future<int> checkKycTenure(String phoneNumber) async {
    try {
      final response = await dioClient.get(
        '/v1/kyc/tenure',
        queryParameters: {'phoneNumber': phoneNumber},
      );
      return response.data['tenureDays'] ?? 0;
    } catch (e) {
      throw KycException(message: e.toString());
    }
  }
}
