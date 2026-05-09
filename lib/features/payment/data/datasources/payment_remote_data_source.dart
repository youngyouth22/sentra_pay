import '../../../../core/network/dio_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/transaction_initiation_model.dart';
import '../models/escrow_transaction_model.dart';

abstract class PaymentRemoteDataSource {
  Future<TransactionInitiationModel> initiateTransaction({
    required String phoneNumber,
    required double amount,
  });

  Future<EscrowTransactionModel> createEscrow({
    required String senderPhone,
    required String receiverPhone,
    required double amount,
  });

  Future<EscrowTransactionModel> releaseEscrow({
    required String escrowId,
  });
}

class PaymentRemoteDataSourceImpl implements PaymentRemoteDataSource {
  final DioClient dioClient;

  PaymentRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<TransactionInitiationModel> initiateTransaction({
    required String phoneNumber,
    required double amount,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/transaction/initiate',
        data: {
          'phoneNumber': phoneNumber,
          'amount': amount,
        },
      );

      if (response.statusCode == 200) {
        return TransactionInitiationModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to initiate transaction');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<EscrowTransactionModel> createEscrow({
    required String senderPhone,
    required String receiverPhone,
    required double amount,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/escrow/create',
        data: {
          'senderPhone': senderPhone,
          'receiverPhone': receiverPhone,
          'amount': amount,
        },
      );

      if (response.statusCode == 201) {
        return EscrowTransactionModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to create escrow');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<EscrowTransactionModel> releaseEscrow({
    required String escrowId,
  }) async {
    try {
      final response = await dioClient.post(
        '/v1/escrow/release',
        data: {
          'escrowId': escrowId,
        },
      );

      if (response.statusCode == 200) {
        return EscrowTransactionModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to release escrow');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
