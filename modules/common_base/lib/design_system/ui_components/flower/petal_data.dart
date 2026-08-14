import 'package:flutter/widgets.dart';

/// Один лепесток цветка: категория, её цвет, прогресс и иконка.
class PetalData {
  const PetalData({
    required this.color,
    required this.progress,
    required this.icon,
    required this.label,
    this.backColor,
  });

  /// Тинт категории — цвет слоя заполнения (front).
  final Color color;

  /// Цвет бледной чаши (back). `null` — берётся [color], как раньше.
  final Color? backColor;

  /// Заполнение 0..1. Значения за границами обрезаются при отрисовке.
  final double progress;

  /// Иконка в центре лепестка. Не вращается — при повороте цветка она только
  /// переезжает вместе с лепестком, оставаясь вертикальной, как в макете.
  final Widget icon;

  /// Название категории для screen reader'а.
  final String label;
}
