import 'package:intl/intl.dart';

class FunctionUtils {
  bool validatePhone(String value) {
    String pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = new RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return false;
    }
    return true;
  }

  String formatNumber(double? currency) {
    if (currency != null) {
      if (currency == 0) return '0';
      if (currency.abs() < 1) {
        return NumberFormat('0.000').format(currency);
      } else {
        return NumberFormat('###,###').format(currency);
      }
    } else {
      return '0';
    }
  }

  String formattedStringtoDateTime(String? date) {
    if (date != null && DateTime.tryParse(date) != null)
      return DateFormat('yyyy/MM/dd HH:mm').format(DateTime.parse(date));
    return '-';
  }

  String formattedStringtoTime(String? date) {
    if (date != null && DateTime.tryParse(date) != null)
      return DateFormat('HH:mm').format(DateTime.parse(date));
    return '-';
  }

  bool negativeNumber(double? nums) {
    return (nums ?? 1) >= 0;
  }

  String formatUserName(String? name) {
    if (name == null || name.isEmpty) return 'Program No!';
    List<String> parts = name.split(' ');
    if (parts.length == 1) return name;

    List<String> formattedParts = [];
    for (int i = 0; i < parts.length; i++) {
      if (i == 0) {
        if (parts[i][0].contains(RegExp(r'[^\w\s]'))) {
          formattedParts.add(parts[i].substring(0, 1) + '**');
        } else {
          formattedParts.add(parts[i][0] + '**');
        }
      } else if (i == parts.length - 1) {
        formattedParts.add(parts[i]);
      } else {
        formattedParts.add('***');
      }
    }

    return formattedParts.join(' ');
  }
}
