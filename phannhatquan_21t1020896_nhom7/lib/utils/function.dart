import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class fomatUtils {
  static String formatTimestampToDate(Timestamp timestamp) {
    DateTime dateTime = timestamp.toDate();
    return DateFormat('dd/MM/yyyy').format(dateTime);
  }

  static String formatCurrency(int number) {
    final formatter = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: 'VND',
      decimalDigits: 0,
    );
    return formatter.format(number);
  }
}
