import 'package:flutter/material.dart';

extension DateTimeEx on DateTime {
  bool isAfterOrEqualTo(DateTime date) {
    return date.isAtSameMomentAs(this) | isAfter(date);
  }

  bool isBeforeOrEqualTo(DateTime date) {
    return date.isAtSameMomentAs(this) | isBefore(date);
  }

  bool isBetween(DateTime start, DateTime end) {
    return isAfterOrEqualTo(start) && isBeforeOrEqualTo(end);
  }

  bool isSameDay(DateTime date) => DateUtils.isSameDay(date, this);
}
