import 'package:intl/intl.dart';

/// "12th January", "3rd February" — the ordinal-day + month label used by the
/// calendar's sticky group headers and the task-detail sheet. Shared so the
/// two never drift.
String dayHeaderLabel(DateTime d) =>
    '${d.day}${_ordinalSuffix(d.day)} ${DateFormat('MMMM').format(d)}';

String _ordinalSuffix(int n) {
  if (n >= 11 && n <= 13) return 'th';
  return switch (n % 10) {
    1 => 'st',
    2 => 'nd',
    3 => 'rd',
    _ => 'th',
  };
}
