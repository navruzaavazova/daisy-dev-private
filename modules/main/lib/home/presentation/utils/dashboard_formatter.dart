import 'package:common_base/common_base.dart';

class DashboardFormatter {
  static String formatDayWithSuffix(DateTime date) {
    final day = date.day;
    final suffix = switch (day) {
      11 || 12 || 13 => 'th',
      _ when day % 10 == 1 => 'st',
      _ when day % 10 == 2 => 'nd',
      _ when day % 10 == 3 => 'rd',
      _ => 'th',
    };

    final monthYear = Formatter.mmmYyyyDateFormat.format(date);
    return '$day$suffix $monthYear';
  }

  static String formatDayOfWeek(DateTime date) {
    return Formatter.eDateFormat.format(date);
  }
}
