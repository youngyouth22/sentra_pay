import '../../../../core/network/dio_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/trust_evaluation_model.dart';

abstract class TrustRemoteDataSource {
  Future<TrustEvaluationModel> evaluateTrust({
    required String phoneNumber,
    required double transactionAmount,
    required String transactionCurrency,
    String? senderPhone,
    String? deviceId,
  });
  Future<void> reportFraud({
    required String phoneNumber,
    required String reason,
    required String category,
  });
}

class TrustRemoteDataSourceImpl implements TrustRemoteDataSource {
  final DioClient dioClient;

  TrustRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<TrustEvaluationModel> evaluateTrust({
    required String phoneNumber,
    required double transactionAmount,
    required String transactionCurrency,
    String? senderPhone,
    String? deviceId,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/trust/evaluate',
        data: {
          'phone_number': phoneNumber,
          'transaction_amount': transactionAmount,
          'transaction_currency': transactionCurrency,
          'sender_phone':
              senderPhone ??
              phoneNumber, // Use phoneNumber as fallback if senderPhone is null
          'timestamp': DateTime.now().toUtc().toIso8601String(),
          'device_id': deviceId,
        },
      );

      if (response.statusCode == 200) {
        return TrustEvaluationModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to evaluate trust');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> reportFraud({
    required String phoneNumber,
    required String reason,
    required String category,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/trust/report-fraud',
        data: {
          'phoneNumber': phoneNumber,
          'type': _mapCategoryToType(category),
          'severity': 3, // Default intermediate severity
          'description': reason,
        },
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  String _mapCategoryToType(String category) {
    switch (category.toLowerCase()) {
      case 'fraud':
      case 'payment_fraud':
        return 'payment_fraud';
      case 'scam':
        return 'scam';
      case 'identity_theft':
        return 'identity_theft';
      case 'account_takeover':
        return 'account_takeover';
      default:
        return 'scam';
    }
  }
}
