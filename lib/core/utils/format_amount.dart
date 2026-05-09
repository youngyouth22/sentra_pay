import 'package:intl/intl.dart';

String formatAmount(double amount) {
  return NumberFormat('#,##0').format(amount);
}
