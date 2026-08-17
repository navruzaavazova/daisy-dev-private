import 'package:main/dashboard/domain/models/day_window.dart';
import 'package:main/dashboard/domain/models/petal_stat.dart';
import 'package:main/dashboard/domain/task_day_scope.dart';

/// Turns domain values into the strings the three slots render.
///
/// Pure Dart on purpose: these are the rules most likely to be argued about
/// ("why does it say 23:59?"), so they are unit-testable without a widget tree
/// and without a locale delegate.
abstract final class PetalValueFormatter {
  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  /// `09:00`, 24-hour, zero-padded — matches the range format in the mock.
  static String time(DateTime moment) {
    final local = moment.toLocal();
    final h = local.hour.toString().padLeft(2, '0');
    final m = local.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  /// `14 Aug` — short enough for a slot that also has to fit a label.
  static String shortDate(DateTime moment) {
    final local = moment.toLocal();
    return '${local.day} ${_months[local.month - 1]}';
  }

  /// `09:00 – 18:00`, en dash as in the spec.
  static String timingRange(TimingRange range) =>
      '${time(range.start)} – ${time(range.end)}';

  /// The Due slot.
  ///
  /// Today → a time. Any other day → a short date. A whole-day task → a date
  /// whichever day it falls on, because "23:59" is an artefact of how undated
  /// tasks are stored, not something the user ever typed.
  static String due(
    DateTime dueAt, {
    required DateTime now,
    required bool isAllDay,
  }) {
    final local = dueAt.toLocal();
    if (isAllDay) return shortDate(local);
    return DashboardWindows.isSameDay(local, now) ? time(local) : shortDate(local);
  }

  /// The Due slot when the deadline has already passed. Carries the date so
  /// "how late" is answerable, and a state the card can style on.
  static PetalStat overdueStat(
    String label,
    DateTime dueAt, {
    required bool isAllDay,
  }) =>
      PetalStat(
        label: label,
        value: 'Overdue ${shortDate(dueAt)}',
        state: PetalStatState.overdue,
      );

  /// `2h 30m`, `45m`, `3h`. Never `0m` — a zero duration is absence, and the
  /// caller should be emitting an em dash instead.
  static String duration(Duration value) {
    final hours = value.inHours;
    final minutes = value.inMinutes.remainder(60).abs();
    if (hours != 0 && minutes != 0) return '${hours}h ${minutes}m';
    if (hours != 0) return '${hours}h';
    return '${minutes}m';
  }

  /// Signed hours to one decimal, trailing `.0` trimmed: `+2.5h`, `-1h`, `0h`.
  ///
  /// The sign is the point of the slot, so a positive value keeps its `+`.
  static String signedHours(Duration value) {
    final hours = value.inMinutes / 60;
    final rounded = (hours * 10).round() / 10;
    if (rounded == 0) return '0h';
    final magnitude = rounded.abs();
    final text = magnitude == magnitude.roundToDouble()
        ? magnitude.toStringAsFixed(0)
        : magnitude.toStringAsFixed(1);
    return '${rounded > 0 ? '+' : '-'}${text}h';
  }

  /// Whole numbers unformatted, thousands separated: `7,412`.
  static String count(num value) {
    final digits = value.round().abs().toString();
    final buffer = StringBuffer(value < 0 ? '-' : '');
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  /// `4.2 km`.
  static String km(double value) => '${(value * 10).round() / 10} km';
}
