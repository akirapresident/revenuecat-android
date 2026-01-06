import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yy', 'en_US').format(date).toUpperCase();
  }
  
  static String formatTime(DateTime date) {
    return DateFormat('h:mm a', 'en_US').format(date);
  }
  
  static String formatCurrency(double amount, String currencyCode) {
    final formatter = NumberFormat.currency(
      symbol: _getCurrencySymbol(currencyCode),
      decimalDigits: 2,
    );
    return formatter.format(amount);
  }
  
  static String _getCurrencySymbol(String code) {
    switch (code.toUpperCase()) {
      case 'BRL':
        return 'R\$';
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      default:
        return code;
    }
  }
  
  static String formatNumber(int number) {
    return NumberFormat.decimalPattern('en_US').format(number);
  }
  
  static String formatPercent(double percent) {
    final sign = percent >= 0 ? '+' : '';
    return '$sign${percent.toStringAsFixed(1)}%';
  }
}

