import 'package:intl/intl.dart';

class DateHelper {
  DateHelper._();

  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatDateShort(DateTime date) {
    return DateFormat('dd MMM').format(date);
  }

  static String formatDateRange(DateTime checkIn, DateTime checkOut) {
    return '${formatDateShort(checkIn)} - ${formatDateShort(checkOut)}';
  }

  static int daysBetween(DateTime from, DateTime to) {
    return to.difference(from).inDays;
  }

  static String formatCurrency(double amount) {
    final formatter = NumberFormat('#,##,###');
    return '₹${formatter.format(amount.round())}';
  }
}
