import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/widgets.dart' show Matrix4;

/// Геометрия одного лепестка цветка.
///
/// Пути живут в боксе шириной 1 и высотой [aspect] и масштабируются одной
/// матрицей на отрисовке — один ассет тянется на любой размер без пересчёта
/// координат и без ScreenUtil.
///
/// Ось лепестка вертикальная: `y = 0` — внешняя макушка, `y = aspect` —
/// носик, которым лепесток смотрит в центр цветка ([pivot]). Именно за счёт
/// сужения к центру пять лепестков читаются цветком, а не пятью отдельными
/// кляксами по кругу.
///
/// [back] — бледная «чаша» постоянного размера. [front] — насыщенная копия
/// того же контура, которая растёт из носика: масштабируется вокруг [pivot]
/// от нуля при прогрессе 0 до полного совпадения с задним при 100%. Копия
/// сохраняет собственные срезы и радиусы контура на любом проценте, поэтому
/// граница покрытия — фигурный край кляксы, как в макете, а не прямая линия.
class PetalShape {
  const PetalShape({
    required this.back,
    required this.front,
    required this.aspect,
    required this.fillOrigin,
  });

  /// Приводит пару путей к боксу шириной 1, сохраняя пропорции: [aspect]
  /// считается из общих границ.
  ///
  /// Через это проходит импорт из Figma — выгруженный SVG конвертируется в
  /// [Path] в своих исходных координатах, нормализацию берёт на себя фабрика.
  factory PetalShape.fitted({
    required Path back,
    required Path front,
    Offset? fillOrigin,
  }) {
    final bounds = back.getBounds().expandToInclude(front.getBounds());
    if (bounds.width <= 0 || bounds.height <= 0) {
      return PetalShape(
        back: back,
        front: front,
        aspect: 1,
        fillOrigin: fillOrigin ?? const Offset(0.5, 0.5),
      );
    }
    final aspect = bounds.height / bounds.width;
    final matrix = Matrix4.diagonal3Values(1 / bounds.width, 1 / bounds.width, 1)
        .multiplied(Matrix4.translationValues(-bounds.left, -bounds.top, 0));
    return PetalShape(
      back: back.transform(matrix.storage),
      front: front.transform(matrix.storage),
      aspect: aspect,
      fillOrigin: fillOrigin ?? Offset(0.5, aspect * _defaultFillOriginY),
    );
  }

  final Path back;
  final Path front;

  /// Высота бокса лепестка при ширине 1.
  final double aspect;

  /// Точка, где виджет ставит иконку категории: широкая часть капли.
  final Offset fillOrigin;

  /// Доля высоты, на которой по умолчанию сидит иконка: чуть ниже середины,
  /// в широкой части капли.
  static const double _defaultFillOriginY = 0.46;

  /// Бокс лепестка. По нему строятся градиенты стекла.
  Rect get box => Rect.fromLTWH(0, 0, 1, aspect);

  /// Носик — точка, которой лепесток смотрит в центр цветка. Painter ставит
  /// её на радиус [PetalFlowerGeometry.tipInset] от центра.
  Offset get pivot => Offset(0.5, aspect);

  /// Во сколько раз ширина копии растёт быстрее длины: в макете передний слой
  /// накрывает лепесток почти во всю ширину уже на средних процентах, длина же
  /// честно следует прогрессу.
  static const double _coverWidthBoost = 2;

  /// Крутизна большой дуги заполнения после [arcSteepenFrom].
  ///
  /// Из-за опережения ширины копия на средних процентах сплющена и её большая
  /// дуга выходит пологой. После порога опережение постепенно отыгрывается —
  /// копия становится пропорциональнее, дуга круче, и заполненный лепесток
  /// читается как стоящий цветок спереди.
  ///
  /// 0 — как раньше (пологая дуга), 1 — к 100% ширина полностью догоняет
  /// длину. Ручка для подгонки под макет.
  static const double arcSteepness = 1.3;

  /// Прогресс, после которого дуга начинает становиться круче.
  static const double arcSteepenFrom = 0.3;

  /// Прогресс, после которого крутизна плавно возвращается к 1.
  ///
  /// [arcSteepness] выше единицы на самом верху шкалы делает копию у́же чаши —
  /// бока бэка оголяются. Поэтому после этого порога крутизна съезжает к 1:
  /// до него дуга живёт с полным [arcSteepness], на 100% ширина ровно
  /// догоняет чашу. Работает только когда [arcSteepness] > 1.
  static const double arcSteepnessCapFrom = 0.85;

  /// Дополнительный множитель ширины заполнения на малых процентах.
  ///
  /// Форму контура не трогает — просто растягивает копию по ширине, чтобы на
  /// старте слой охватывал чашу шире. Действует до [earlyWidthUntil] и к
  /// порогу плавно сходит к 1, дальше работает обычная формула без скачка.
  /// 1 — выключено; больше — шире (потолок всё равно [coverWidthMax]).
  static const double earlyWidthBoost = 2;

  /// Прогресс, до которого действует [earlyWidthBoost].
  static const double earlyWidthUntil = 0.25;

  /// Насколько заполнение может стать шире чаши: потолок ширины копии в долях
  /// ширины бэка. 1 — не шире чаши, как раньше; 1.06 — на высоких процентах
  /// слой выступает за бока чаши на 6%. Ручка для подгонки под макет; клип
  /// заполнения ([fillClip]) расширяется вместе с ней.
  static const double coverWidthMax = 1.06;

  /// Масштаб переднего контура вокруг [pivot] для [progress] в 0..1 — по осям.
  ///
  /// 0% — копия схлопнута в точку носика (покрытия нет), 100% — масштаб 1 и
  /// передний совпадает с задним. Между ними копия растёт из носика к макушке,
  /// сохраняя срезы и радиусы контура; ширина набирается с опережением
  /// ([_coverWidthBoost]), чтобы слой был широким, как в макете, а не узкой
  /// каплей вдоль оси. После [arcSteepenFrom] опережение плавно спадает
  /// ([arcSteepness]) — большая дуга становится круче.
  ({double x, double y}) coverScaleAt(double progress) {
    final p = progress.clamp(0.0, 1.0);
    var boost = _coverWidthBoost;
    if (p > arcSteepenFrom && arcSteepness > 0) {
      final t = (p - arcSteepenFrom) / (1 - arcSteepenFrom);
      var steepness = arcSteepness;
      if (steepness > 1 && p > arcSteepnessCapFrom) {
        // Плавно к единице на самом верху шкалы, чтобы на 100% ширина копии
        // не оказалась меньше ширины чаши, а анимация не дёргалась на пороге.
        final u = (p - arcSteepnessCapFrom) / (1 - arcSteepnessCapFrom);
        steepness += (1 - steepness) * u;
      }
      boost -= (_coverWidthBoost - 1) * t * steepness;
    }
    var width = p * boost;
    if (p < earlyWidthUntil && earlyWidthUntil > 0 && earlyWidthBoost > 0) {
      // Стартовое расширение: у порога множитель ровно 1 — стык с формулой
      // без скачка ширины.
      final t = (p / earlyWidthUntil).clamp(0.0, 1.0);
      width *= earlyWidthBoost + (1 - earlyWidthBoost) * t;
    }
    return (x: math.min(coverWidthMax, width), y: p);
  }

  /// Клип заполнения: чаша, растянутая по ширине до [coverWidthMax] вокруг
  /// [pivot]. Даёт слою выступить за бока бэка ровно настолько, насколько он
  /// может стать шире; при [coverWidthMax] == 1 — прежний клип по чаше.
  Path get fillClip {
    if (coverWidthMax <= 1) return back;
    final matrix = Matrix4.translationValues(pivot.dx, pivot.dy, 0)
        .multiplied(Matrix4.diagonal3Values(coverWidthMax, 1, 1))
        .multiplied(Matrix4.translationValues(-pivot.dx, -pivot.dy, 0));
    return back.transform(matrix.storage);
  }
}

/// Пропорция трассированного лепестка: высота бокса при ширине 1, носик внизу.
const double _tracedAspect = 1.3110;

/// Контур лепестка, снятый с `assets/images/ellipse.png` по альфа-каналу
/// (64 луча из центроида, прорежено до 32 точек) и повёрнутый носиком вниз.
/// Нормализован: ширина 1, верхний левый угол бокса в (0, 0).
const List<Offset> _tracedOutline = [
  Offset(0.0613, 0.2589),
  Offset(0.1283, 0.1667),
  Offset(0.2154, 0.0885),
  Offset(0.3210, 0.0331),
  Offset(0.4379, 0.0049),
  Offset(0.5587, 0.0038),
  Offset(0.6760, 0.0314),
  Offset(0.7819, 0.0868),
  Offset(0.8712, 0.1630),
  Offset(0.9372, 0.2572),
  Offset(0.9814, 0.3593),
  Offset(0.9995, 0.4654),
  Offset(0.9957, 0.5685),
  Offset(0.9790, 0.6649),
  Offset(0.9555, 0.7562),
  Offset(0.9231, 0.8446),
  Offset(0.8840, 0.9341),
  Offset(0.8353, 1.0283),
  Offset(0.7698, 1.1255),
  Offset(0.6817, 1.2224),
  Offset(0.5650, 1.2949),
  Offset(0.4305, 1.3053),
  Offset(0.3096, 1.2392),
  Offset(0.2193, 1.1393),
  Offset(0.1553, 1.0353),
  Offset(0.1089, 0.9371),
  Offset(0.0726, 0.8450),
  Offset(0.0442, 0.7552),
  Offset(0.0209, 0.6645),
  Offset(0.0044, 0.5689),
  Offset(0.0021, 0.4670),
  Offset(0.0198, 0.3618),
];

/// Формы лепестков по умолчанию.
///
/// Контур один — снят с ассета из макета, поворачивается на шаг цветка и
/// перекрашивается под категорию. Список, а не одиночка, чтобы пять разных
/// клякс легли сюда без правок вызывающего кода: painter берёт форму по
/// индексу с обёрткой по модулю.
///
/// Передний путь — тот же контур: на 100% он совпадает с задним и закрывает
/// его целиком, на промежуточных значениях уменьшенная копия, растущая из
/// носика, читается как наложение кляксы на кляксу, как в макете.
final List<PetalShape> defaultPetalShapes = List<PetalShape>.unmodifiable([
  PetalShape(
    back: _closedSpline(_tracedOutline),
    front: _closedSpline(_tracedOutline),
    aspect: _tracedAspect,
    fillOrigin: const Offset(0.5, _tracedAspect * 0.46),
  ),
]);

/// Замкнутый Catmull-Rom-сплайн через точки контура: соседние точки сшиваются
/// кубическими Безье — гладкая клякса без изломов на стыках.
Path _closedSpline(List<Offset> points) {
  final count = points.length;
  final path = Path()..moveTo(points.first.dx, points.first.dy);
  for (var i = 0; i < count; i++) {
    final p0 = points[(i - 1 + count) % count];
    final p1 = points[i];
    final p2 = points[(i + 1) % count];
    final p3 = points[(i + 2) % count];
    final c1 = p1 + (p2 - p0) / 6;
    final c2 = p2 - (p3 - p1) / 6;
    path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
  }
  return path..close();
}

/// Максимальное удаление контура от носика, в долях ширины бокса.
///
/// По нему проверяется, что лепесток не вылезет за пределы виджета и не будет
/// обрезан [Stack]'ом. Контур обходится по точкам, а не по углу bounding box:
/// у капли угол бокса пустой, и оценка по нему завысила бы вылет почти на
/// пятую часть.
///
/// Не для горячего пути — считается в проверках и тестах, не на кадре.
double petalReachOf(PetalShape shape, {int samples = 96}) {
  var maxSquared = 0.0;
  for (final path in [shape.back, shape.front]) {
    for (final metric in path.computeMetrics()) {
      if (metric.length <= 0) continue;
      for (var step = 0; step <= samples; step++) {
        final tangent = metric.getTangentForOffset(metric.length * step / samples);
        if (tangent == null) continue;
        final squared = (tangent.position - shape.pivot).distanceSquared;
        if (squared > maxSquared) maxSquared = squared;
      }
    }
  }
  return math.sqrt(maxSquared);
}
