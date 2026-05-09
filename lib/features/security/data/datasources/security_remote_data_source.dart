import '../../../../core/network/dio_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/geofence_result_model.dart';
import '../models/risk_assessment_model.dart';

abstract class SecurityRemoteDataSource {
  Future<GeofenceResultModel> checkGeofence({
    required String phoneNumber,
    required double latitude,
    required double longitude,
    required double radius,
  });

  Future<RiskAssessmentModel> performPreAuthCheck({
    required String phoneNumber,
    required double transactionAmount,
  });

  Future<bool> checkSimSwap(String phoneNumber);
}

class SecurityRemoteDataSourceImpl implements SecurityRemoteDataSource {
  final DioClient dioClient;

  SecurityRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<GeofenceResultModel> checkGeofence({
    required String phoneNumber,
    required double latitude,
    required double longitude,
    required double radius,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/security/geofence',
        data: {
          'phoneNumber': phoneNumber,
          'latitude': latitude,
          'longitude': longitude,
          'radius': radius,
        },
      );

      if (response.statusCode == 200) {
        return GeofenceResultModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to check geofence');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<RiskAssessmentModel> performPreAuthCheck({
    required String phoneNumber,
    required double transactionAmount,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/security/pre-auth-check',
        data: {
          'phoneNumber': phoneNumber,
          'transactionAmount': transactionAmount,
        },
      );

      if (response.statusCode == 200) {
        return RiskAssessmentModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to perform risk assessment');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<bool> checkSimSwap(String phoneNumber) async {
    try {
      final response = await dioClient.post(
        '/v1/security/sim-swap',
        data: {'phoneNumber': phoneNumber},
      );

      if (response.statusCode == 200) {
        return response.data['swapped'] ?? false;
      } else {
        throw ServerException(message: 'Failed to check SIM swap');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
