import 'package:common_base/common_base.dart';

class DashboardFormatter {
  static String _daySuffix(int day) => switch (day) {
        11 || 12 || 13 => 'th',
        _ when day % 10 == 1 => 'st',
        _ when day % 10 == 2 => 'nd',
        _ when day % 10 == 3 => 'rd',
        _ => 'th',
      };

  static String formatDayWithSuffix(DateTime date) {
    final monthYear = Formatter.mmmYyyyDateFormat.format(date);
    return '${date.day}${_daySuffix(date.day)} $monthYear';
  }

  /// Day + month only, e.g. "21st Jun" — for the compact stacked header where
  /// the year sits on its own line (see [formatYear]).
  static String formatDayMonth(DateTime date) {
    final month = Formatter.mmmYyyyDateFormat.format(date).split(' ').first;
    return '${date.day}${_daySuffix(date.day)} $month';
  }

  static String formatYear(DateTime date) => '${date.year}';

  static String formatDayOfWeek(DateTime date) {
    return Formatter.eDateFormat.format(date);
  }
}
