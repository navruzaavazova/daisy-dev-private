import 'package:flutter/material.dart';

/// Описание одного лепестка
class PetalSpec {
  final int      size;
  final double   gap;
  final int    color;
  final Widget icon;
  final double   angle;

  const PetalSpec({
    required this.size,
    required this.gap,
    required this.color,
    required this.icon,
    required this.angle,
  });

  PetalSpec copyWith({double? R}) => PetalSpec(
        size:   size,
        gap:    gap,
        color:  color,
        icon:   icon,
        angle:  angle,
      );
}
