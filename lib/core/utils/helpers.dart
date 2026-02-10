import 'package:intl/intl.dart';

class DateTimeHelper {
  static String formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('yyyy-MM-dd HH:mm').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }
}

class CurrencyHelper {
  static String formatCurrency(double amount, String currencyCode) {
    final formatter = NumberFormat.currency(symbol: currencyCode, decimalDigits: 2);
    return formatter.format(amount);
  }
}
