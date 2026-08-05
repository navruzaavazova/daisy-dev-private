import 'dart:ui';

import 'package:common_base/design_system/ui_components/flower/petal_flower_geometry.dart';
import 'package:common_base/design_system/ui_components/flower/petal_glass.dart';
import 'package:common_base/design_system/ui_components/flower/petal_shape.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/widgets.dart';

/// Рисует лепестки цветка.
///
/// Перерисовка идёт по [Listenable], а не по rebuild'у виджета: угол и
/// заполнение анимируются вне дерева, поэтому кадр стоит только `paint`.
/// Пути строятся один раз в [PetalShape] и здесь лишь трансформируются
/// канвасом — ни одного [Canvas.saveLayer] в горячем пути.
class PetalFlowerPainter extends CustomPainter {
  PetalFlowerPainter({
    required this.colors,
    required this.backColors,
    required this.shapes,
    required this.glass,
    required this.rotation,
    required this.fill,
    required this.fillFrom,
    required this.fillTo,
    required this.maxPetalWidth,
    this.lengthScales = PetalFlowerGeometry.designLengthScales,
  }) : super(repaint: Listenable.merge([rotation, fill]));

  /// Цвета слоя заполнения (front) и чаши (back), по индексу лепестка.
  final List<Color> colors;
  final List<Color> backColors;
  final List<PetalShape> shapes;
  final PetalGlass glass;

  /// Угол поворота цветка в радианах.
  final Animation<double> rotation;

  /// Прогресс перехода заполнения: 0 — значения [fillFrom], 1 — [fillTo].
  final Animation<double> fill;
  final List<double> fillFrom;
  final List<double> fillTo;

  /// Потолок ширины лепестка — см. [PetalFlowerGeometry.maxPetalWidth].
  final double maxPetalWidth;

  /// Высоты слотов — см. [PetalFlowerGeometry.lengthScales].
  final List<double> lengthScales;

  @override
  void paint(Canvas canvas, Size size) {
    if (colors.isEmpty || shapes.isEmpty) return;

    final geometry = PetalFlowerGeometry(
      size: size,
      count: colors.length,
      rotation: rotation.value,
      maxPetalWidth: maxPetalWidth,
      lengthScales: lengthScales,
    );
    final petalWidth = geometry.petalWidth;
    if (petalWidth <= 0) return;

    // Дальние от активного слота рисуются первыми — выбранный лепесток
    // оказывается сверху стопки.
    final order = List<int>.generate(colors.length, (index) => index)
      ..sort((a, b) => geometry.offsetFromSlot(b).compareTo(geometry.offsetFromSlot(a)));

    for (final index in order) {
      final worldAngle = geometry.worldAngleOf(index);
      final shape = shapes[index % shapes.length];

      // Остриё лепестка ставится на радиус tipInset от центра, дальше бокс
      // разворачивается наружу вдоль оси. Масштаб по оси неравномерный —
      // лепесток принимает высоту слота, который проезжает. Порядок обязан
      // совпадать с PetalFlowerGeometry.toWidget, иначе иконки и хит-тест
      // уедут.
      canvas.save();
      canvas.translate(geometry.center.dx, geometry.center.dy);
      canvas.rotate(worldAngle);
      canvas.translate(0, -geometry.tipInset);
      canvas.scale(petalWidth, petalWidth * geometry.lengthScaleOf(index));
      canvas.translate(-shape.pivot.dx, -shape.pivot.dy);

      glass.paint(
        canvas,
        PetalPaintContext(
          shape: shape,
          color: colors[index],
          backColor: index < backColors.length ? backColors[index] : colors[index],
          progress: displayedProgress(index),
          worldAngle: worldAngle,
          petalWidth: petalWidth,
        ),
      );

      canvas.restore();
    }
  }

  /// Заполнение лепестка [index] на текущем кадре, с учётом анимации перехода.
  double displayedProgress(int index) {
    final from = index < fillFrom.length ? fillFrom[index] : 0.0;
    final to = index < fillTo.length ? fillTo[index] : 0.0;
    return lerpDouble(from, to, fill.value) ?? to;
  }

  @override
  bool shouldRepaint(covariant PetalFlowerPainter oldDelegate) {
    return !listEquals(oldDelegate.colors, colors) ||
        !listEquals(oldDelegate.backColors, backColors) ||
        !listEquals(oldDelegate.shapes, shapes) ||
        !listEquals(oldDelegate.fillFrom, fillFrom) ||
        !listEquals(oldDelegate.fillTo, fillTo) ||
        oldDelegate.glass != glass ||
        oldDelegate.maxPetalWidth != maxPetalWidth ||
        !listEquals(oldDelegate.lengthScales, lengthScales);
  }
}
