import 'package:flutter/material.dart' show TimeOfDay;

class TimeRange {
  const TimeRange({required this.from, required this.to});

  final TimeOfDay from;
  final TimeOfDay to;
}
