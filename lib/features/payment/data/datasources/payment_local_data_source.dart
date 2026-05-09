import '../../../../core/local_storage/database_helper.dart';
import '../models/transaction_model.dart';

abstract class PaymentLocalDataSource {
  Future<List<TransactionModel>> getTransactions();
  Future<void> cacheTransaction(TransactionModel transaction);
}

class PaymentLocalDataSourceImpl implements PaymentLocalDataSource {
  final DatabaseHelper databaseHelper;

  PaymentLocalDataSourceImpl({required this.databaseHelper});

  @override
  Future<List<TransactionModel>> getTransactions() async {
    return await databaseHelper.getAllTransactions();
  }

  @override
  Future<void> cacheTransaction(TransactionModel transaction) async {
    await databaseHelper.insertTransaction(transaction);
  }
}
