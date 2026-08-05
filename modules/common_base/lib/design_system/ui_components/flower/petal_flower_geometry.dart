import 'dart:math' as math;
import 'dart:ui';

import 'package:common_base/design_system/ui_components/flower/petal_shape.dart';

/// Раскладка цветка: где стоит каждый лепесток при текущем угле поворота.
///
/// Лепестки сходятся остриями к центру и расходятся широкими краями наружу —
/// отсюда форма цветка. Остриё лепестка ставится на радиус [tipInset] от
/// центра, дальше он растёт вдоль своей оси.
///
/// Единственный источник правды по геометрии — им пользуются и painter (чтобы
/// рисовать), и виджет (чтобы расставить иконки и попасть пальцем в лепесток).
/// Разъедься эти две формулы — иконки уползут с лепестков, а хит-тест начнёт
/// врать.
class PetalFlowerGeometry {
  const PetalFlowerGeometry({
    required this.size,
    required this.count,
    required this.rotation,
    this.maxPetalWidth = defaultMaxPetalWidth,
    this.lengthScales = designLengthScales,
  });

  final Size size;
  final int count;

  /// Текущий угол поворота цветка в радианах.
  final double rotation;

  /// Множители длины лепестка по слотам: элемент `k` — слот на угле `k·step`
  /// от верхнего, по часовой. Высота в макете — свойство позиции, а не
  /// лепестка: проезжая слот, лепесток плавно принимает его высоту
  /// (см. [lengthScaleOf]).
  final List<double> lengthScales;

  /// Высоты слотов из макета: верх 140, право-верх 154, право-низ 147,
  /// лево-низ 149, лево-верх 150 — относительно базовой длины 148.
  static const List<double> designLengthScales = [
    140 / 150,
    140 / 147,
    140 / 147,
    140 / 147,
    140 / 147,
  ];

  /// Потолок ширины лепестка в логических пикселях.
  ///
  /// На больших экранах цветок перестаёт расти вместе с областью — лепесток
  /// из макета имеет максимальный размер 148×113, что при носике вниз даёт
  /// ширину 113 и длину `aspect · 113 ≈ 148`.
  final double maxPetalWidth;

  /// 113 — короткая сторона лепестка из макета (148 × 113).
  static const double defaultMaxPetalWidth = 113;

  /// Ширина лепестка в долях меньшей стороны виджета.
  ///
  /// Подобрано под макет: хорда между осями соседних лепестков на радиусе их
  /// самой широкой части (`2·R·sin36° ≈ 1.18·R`) должна быть чуть меньше
  /// ширины — тогда лепестки едва перекрываются, как в макете. Шире — цветок
  /// слипается в один шар, уже — распадается на хоровод отдельных клякс.
  static const double petalWidthFactor = 0.33;

  /// Отступ носика от центра цветка, в тех же долях.
  ///
  /// Вместе с [petalWidthFactor] держит внешний край на `0.49` от центра, то
  /// есть внутри виджета: `tipInset + reach · petalWidth ≤ 0.5`, где `reach`
  /// у трассированного контура ≈ его aspect (1.31).
  static const double tipInsetFactor = 0.1;

  Offset get center => size.center(Offset.zero);

  double get petalWidth => math.min(size.shortestSide * petalWidthFactor, maxPetalWidth);

  double get tipInset => size.shortestSide * tipInsetFactor;

  /// Угловой шаг между лепестками.
  double get step => count > 0 ? 2 * math.pi / count : 0;

  /// Угол лепестка [index] в экранных координатах.
  double worldAngleOf(int index) => rotation + index * step;

  /// Множитель длины лепестка [index] на текущем угле.
  ///
  /// Косинусная интерполяция между высотами соседних слотов: на самом слоте
  /// лепесток принимает ровно его высоту, между слотами плавно перетекает без
  /// излома в точке снапа.
  double lengthScaleOf(int index) {
    final scales = lengthScales;
    if (scales.isEmpty || step <= 0) return 1;
    final n = scales.length;
    final position = (worldAngleOf(index) / step) % n;
    final t = position < 0 ? position + n : position;
    final i = t.floor();
    final ease = (1 - math.cos((t - i) * math.pi)) / 2;
    final from = scales[i % n];
    final to = scales[(i + 1) % n];
    return from + (to - from) * ease;
  }

  /// Точка из бокса лепестка в координаты виджета.
  Offset toWidget(int index, PetalShape shape, Offset unit) {
    final scale = lengthScaleOf(index);
    final local = Offset(
          (unit.dx - shape.pivot.dx) * petalWidth,
          (unit.dy - shape.pivot.dy) * petalWidth * scale,
        ) +
        Offset(0, -tipInset);
    return center + _rotate(local, worldAngleOf(index));
  }

  /// Центр иконки лепестка [index] в координатах виджета.
  ///
  /// [distanceFromTip] — расстояние от носика до центра иконки вдоль оси
  /// лепестка, в логических пикселях. `null` — иконка сидит в
  /// [PetalShape.fillOrigin], широкой части капли, как раньше.
  Offset iconCenter(int index, PetalShape shape, double? distanceFromTip) {
    if (distanceFromTip == null) return toWidget(index, shape, shape.fillOrigin);
    final axis = petalWidth * lengthScaleOf(index);
    if (axis <= 0) return toWidget(index, shape, shape.fillOrigin);
    return toWidget(index, shape, Offset(0.5, shape.aspect - distanceFromTip / axis));
  }

  /// Обратное преобразование — точка виджета в бокс лепестка.
  Offset toUnit(int index, PetalShape shape, Offset point) {
    final scale = lengthScaleOf(index);
    if (petalWidth <= 0 || scale <= 0) return Offset.zero;
    final local = _rotate(point - center, -worldAngleOf(index)) - Offset(0, -tipInset);
    return Offset(
      local.dx / petalWidth + shape.pivot.dx,
      local.dy / (petalWidth * scale) + shape.pivot.dy,
    );
  }

  /// Помещается ли лепесток [shape] в виджет целиком, включая самый высокий
  /// слот.
  ///
  /// [Stack] клипает по своим границам, так что вылезший контур будет срезан.
  bool fitsInside(PetalShape shape) {
    var maxScale = 1.0;
    for (final scale in lengthScales) {
      maxScale = math.max(maxScale, scale);
    }
    return tipInset + petalReachOf(shape) * petalWidth * maxScale <= size.shortestSide / 2;
  }

  /// Ближайший угол, при котором лепесток встаёт ровно в активный слот.
  double nearestSlot(double angle) => step > 0 ? (angle / step).round() * step : angle;

  /// Угол, при котором в активный слот встаёт лепесток [index], ближайший к
  /// текущему повороту — чтобы доводка шла коротким путём, а не через круг.
  double slotFor(int index) {
    if (step <= 0) return rotation;
    final turns = ((rotation + index * step) / (2 * math.pi)).round();
    return turns * 2 * math.pi - index * step;
  }

  /// Индекс лепестка, стоящего в активном слоте при повороте [angle].
  int selectedAt(double angle) {
    if (count <= 0 || step <= 0) return 0;
    final raw = (-angle / step).round() % count;
    return raw < 0 ? raw + count : raw;
  }

  /// Насколько лепесток [index] отклонён от активного слота, в радианах 0..π.
  /// Painter рисует по убыванию этой величины, чтобы выбранный лёг сверху.
  double offsetFromSlot(int index) {
    final angle = worldAngleOf(index) % (2 * math.pi);
    final normalized = angle < 0 ? angle + 2 * math.pi : angle;
    return normalized > math.pi ? 2 * math.pi - normalized : normalized;
  }

  static Offset _rotate(Offset point, double angle) {
    final cos = math.cos(angle);
    final sin = math.sin(angle);
    return Offset(point.dx * cos - point.dy * sin, point.dx * sin + point.dy * cos);
  }
}
