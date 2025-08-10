import 'package:flutter/material.dart';

class ActivityBarData {
  final int done;
  final int total;
  final Widget iconName;

  const ActivityBarData( {
    required this.iconName,
    required this.done,
    required this.total,
  });
}
