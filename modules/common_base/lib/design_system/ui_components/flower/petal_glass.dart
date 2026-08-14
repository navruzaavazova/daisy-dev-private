import 'package:common_base/design_system/ui_components/flower/petal_shape.dart';
import 'package:flutter/widgets.dart';

/// Отрисовка «стекла» одного лепестка.
///
/// Вынесено за интерфейс намеренно: градиентную реализацию
/// (`GradientPetalGlass`) можно заменить на шейдерную поверх
/// [FragmentProgram], не трогая ни painter, ни виджет — достаточно передать
/// другую реализацию в `PetalFlower(glass: ...)`.
///
/// Рисовать нужно в боксе лепестка ([PetalShape.box] — ширина 1, высота
/// `aspect`): painter уже применил перенос, поворот и масштаб. Ширины штрихов и
/// радиусы задаются в тех же долях и потому масштабируются вместе с цветком.
abstract interface class PetalGlass {
  void paint(Canvas canvas, PetalPaintContext context);
}

/// Всё, что нужно реализации [PetalGlass] для одного лепестка на текущем кадре.
class PetalPaintContext {
  const PetalPaintContext({
    required this.shape,
    required this.color,
    required this.backColor,
    required this.progress,
    required this.worldAngle,
    required this.petalWidth,
  });

  final PetalShape shape;

  /// Тинт категории — цвет слоя заполнения (front).
  final Color color;

  /// Цвет бледной чаши (back). Уже разрешён: если у лепестка свой не задан,
  /// сюда приходит [color].
  final Color backColor;

  /// Отображаемое заполнение 0..1 — уже с учётом анимации перехода.
  final double progress;

  /// Суммарный угол поворота лепестка в экранных координатах.
  ///
  /// Ключевой параметр всей затеи: градиенты бликов откручиваются на
  /// `-worldAngle`, поэтому свет остаётся приколот к экрану, а лепесток
  /// проворачивается под ним. Без этого блик крутился бы вместе с формой и
  /// стекло читалось бы как вращающаяся наклейка.
  final double worldAngle;

  /// Ширина бокса лепестка в логических пикселях — на случай, если реализации
  /// нужно перевести доли в пиксели (например, sigma блюра).
  final double petalWidth;
}
