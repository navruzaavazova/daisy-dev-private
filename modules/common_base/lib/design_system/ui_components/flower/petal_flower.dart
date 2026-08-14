import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:common_base/design_system/ui_components/flower/gradient_petal_glass.dart';
import 'package:common_base/design_system/ui_components/flower/petal_data.dart';
import 'package:common_base/design_system/ui_components/flower/petal_flower_geometry.dart';
import 'package:common_base/design_system/ui_components/flower/petal_flower_painter.dart';
import 'package:common_base/design_system/ui_components/flower/petal_glass.dart';
import 'package:common_base/design_system/ui_components/flower/petal_shape.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/physics.dart';
import 'package:flutter/widgets.dart';

/// Цветок из лепестков-категорий, который крутится как спиннер.
///
/// Управление:
/// * перетаскивание — угол следует за пальцем, на отпускании инерция гасится
///   пружиной и лепесток доводится в активный слот (наверху);
/// * удержание слева или справа — цветок крутится в эту сторону с постоянной
///   скоростью, на отпускании так же доводится;
/// * тап по активному лепестку — [onPetalTap]; тап по любому другому —
///   доводка этого лепестка в активный слот.
///
/// Никаких rebuild'ов на кадр: угол и заполнение живут в контроллерах, painter
/// подписан на них через `repaint`, а перестраивается только слой иконок.
class PetalFlower extends StatefulWidget {
  const PetalFlower({
    super.key,
    required this.petals,
    required this.onPetalTap,
    this.onSelectedChanged,
    this.shapes,
    this.glass = const GradientPetalGlass(),
    this.holdSpeed = 1.7,
    this.maxPetalWidth = PetalFlowerGeometry.defaultMaxPetalWidth,
    this.iconDistanceFromTip,
  });

  final List<PetalData> petals;

  /// Тап по лепестку, который уже стоит в активном слоте.
  final ValueChanged<int> onPetalTap;

  /// Срабатывает, когда вращение осело на новом лепестке.
  final ValueChanged<int>? onSelectedChanged;

  /// Формы лепестков. По умолчанию — [defaultPetalShapes]; если форм меньше,
  /// чем лепестков, они переиспользуются по кругу.
  final List<PetalShape>? shapes;

  final PetalGlass glass;

  /// Угловая скорость при удержании, рад/с.
  final double holdSpeed;

  /// Потолок ширины лепестка в логических пикселях — лепесток из макета не
  /// растёт бесконечно вместе с областью. Экран может передать значение через
  /// ScreenUtil (`113.w`), чтобы масштабировалось с дизайн-сеткой.
  final double maxPetalWidth;

  /// Расстояние от носика лепестка (кончика, смотрящего в центр цветка) до
  /// центра иконки, в логических пикселях. Экран может передать значение из
  /// дизайн-сетки (`80.h`), чтобы масштабировалось вместе с ней. `null` —
  /// иконка сидит в [PetalShape.fillOrigin], широкой части капли (сейчас это
  /// ≈80px при ширине лепестка 113).
  final double? iconDistanceFromTip;

  @override
  State<PetalFlower> createState() => _PetalFlowerState();
}

class _PetalFlowerState extends State<PetalFlower> with TickerProviderStateMixin {
  /// Сопротивление свободного хода: по нему предсказывается, куда докатился бы
  /// цветок, и уже оттуда выбирается слот для доводки.
  static const double _frictionDrag = 0.12;

  /// Доля бокса лепестка, которую занимает иконка.
  static const double _iconFactor = 0.35;

  static final SpringDescription _spring = SpringDescription.withDampingRatio(
    mass: 1,
    stiffness: 90,
    ratio: 0.85,
  );

  late final AnimationController _rotation = AnimationController.unbounded(vsync: this);

  late final AnimationController _fill = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
    value: 1,
  );

  late List<double> _fillFrom = _targets();
  late List<double> _fillTo = _targets();

  Size _size = Size.zero;
  Offset _pointer = Offset.zero;
  double _pointerAngle = 0;

  /// Последний индекс, о котором сообщили наружу. Сравнивать нужно именно с
  /// ним, а не с текущим углом: к концу жеста угол уже стоит у целевого слота,
  /// и сравнение с ним всегда давало бы «ничего не изменилось».
  int _reported = 0;

  List<PetalShape> get _shapes {
    final shapes = widget.shapes;
    return shapes == null || shapes.isEmpty ? defaultPetalShapes : shapes;
  }

  PetalFlowerGeometry get _geometry => PetalFlowerGeometry(
        size: _size,
        count: widget.petals.length,
        rotation: _rotation.value,
        maxPetalWidth: widget.maxPetalWidth,
      );

  @override
  void didUpdateWidget(covariant PetalFlower oldWidget) {
    super.didUpdateWidget(oldWidget);
    final targets = _targets();
    if (listEquals(targets, _fillTo)) return;
    // Стартуем перекат с того, что видно сейчас, а не с прошлой цели — иначе
    // обновление посреди анимации дёрнет лепесток назад.
    _fillFrom = List<double>.generate(targets.length, _displayedProgress);
    _fillTo = targets;
    _fill.forward(from: 0);
  }

  @override
  void dispose() {
    _rotation.dispose();
    _fill.dispose();
    super.dispose();
  }

  List<double> _targets() => widget.petals.map((petal) => petal.progress.clamp(0.0, 1.0)).toList();

  double _displayedProgress(int index) {
    final from = index < _fillFrom.length ? _fillFrom[index] : 0.0;
    final to = index < _fillTo.length ? _fillTo[index] : 0.0;
    return lerpDouble(from, to, _fill.value) ?? to;
  }

  double _angleOf(Offset point) {
    final vector = point - _geometry.center;
    return math.atan2(vector.dy, vector.dx);
  }

  void _onPanStart(DragStartDetails details) {
    _rotation.stop();
    _pointer = details.localPosition;
    _pointerAngle = _angleOf(details.localPosition);
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final angle = _angleOf(details.localPosition);
    var delta = angle - _pointerAngle;
    // Разворачиваем переход через ±π, иначе на границе цветок прыгнет на оборот.
    if (delta > math.pi) delta -= 2 * math.pi;
    if (delta < -math.pi) delta += 2 * math.pi;
    _pointer = details.localPosition;
    _pointerAngle = angle;
    _rotation.value += delta;
  }

  /// Угловая скорость из линейной: ω = (r × v) / |r|².
  double _angularVelocity(Offset linear) {
    final radius = _pointer - _geometry.center;
    final squared = radius.distanceSquared;
    if (squared < 1) return 0;
    return (radius.dx * linear.dy - radius.dy * linear.dx) / squared;
  }

  void _onLongPressStart(LongPressStartDetails details) {
    final direction = details.localPosition.dx < _geometry.center.dx ? -1.0 : 1.0;
    _rotation.animateWith(
      _HoldSpinSimulation(start: _rotation.value, velocity: direction * widget.holdSpeed),
    );
  }

  /// Гасит вращение и доводит ближайший лепесток в активный слот.
  void _settle(double velocity) {
    final geometry = _geometry;
    if (geometry.step <= 0) return;
    // Сначала считаем, куда докатился бы свободный ход: если целиться пружиной
    // сразу в ближайший слот, быстрый флик перелетит через несколько лепестков.
    final predicted = FrictionSimulation(_frictionDrag, _rotation.value, velocity).finalX;
    _animateTo(geometry.nearestSlot(predicted), velocity);
  }

  void _animateTo(double angle, double velocity) {
    final target = _geometry.selectedAt(angle);
    _rotation.animateWith(SpringSimulation(_spring, _rotation.value, angle, velocity));
    // Цель известна заранее, поэтому подписчику сообщаем сразу — ждать осадки
    // пружины ради подписи под цветком незачем.
    if (target == _reported) return;
    _reported = target;
    widget.onSelectedChanged?.call(target);
  }

  void _onTapUp(TapUpDetails details) {
    final index = _hitTest(details.localPosition);
    if (index == null) return;
    final geometry = _geometry;
    if (index == geometry.selectedAt(_rotation.value)) {
      widget.onPetalTap(index);
      return;
    }
    _rotation.stop();
    _animateTo(geometry.slotFor(index), 0);
  }

  /// Точка тапа переводится в бокс каждого лепестка и проверяется по его пути.
  /// Порядок обхода обратный порядку отрисовки — сверху стопки вниз.
  int? _hitTest(Offset point) {
    final geometry = _geometry;
    if (geometry.petalWidth <= 0) return null;
    final order = List<int>.generate(widget.petals.length, (index) => index)
      ..sort((a, b) => geometry.offsetFromSlot(a).compareTo(geometry.offsetFromSlot(b)));
    for (final index in order) {
      final shape = _shapes[index % _shapes.length];
      if (shape.back.contains(geometry.toUnit(index, shape, point))) return index;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = constraints.biggest;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: _onTapUp,
          onPanStart: _onPanStart,
          onPanUpdate: _onPanUpdate,
          onPanEnd: (details) => _settle(_angularVelocity(details.velocity.pixelsPerSecond)),
          onLongPressStart: _onLongPressStart,
          onLongPressEnd: (_) => _settle(_rotation.velocity),
          child: Stack(
            children: [
              Positioned.fill(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: PetalFlowerPainter(
                      colors: widget.petals.map((petal) => petal.color).toList(),
                      backColors: widget.petals
                          .map((petal) => petal.backColor ?? petal.color)
                          .toList(),
                      shapes: _shapes,
                      glass: widget.glass,
                      rotation: _rotation,
                      fill: _fill,
                      fillFrom: _fillFrom,
                      fillTo: _fillTo,
                      maxPetalWidth: widget.maxPetalWidth,
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _rotation,
                  builder: (context, _) => _buildIcons(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildIcons() {
    final geometry = _geometry;
    final iconSide = geometry.petalWidth * _iconFactor;
    return Stack(
      children: [
        for (var index = 0; index < widget.petals.length; index++) _buildIcon(geometry, index, iconSide),
      ],
    );
  }

  Widget _buildIcon(PetalFlowerGeometry geometry, int index, double iconSide) {
    final petal = widget.petals[index];
    final shape = _shapes[index % _shapes.length];
    final position = geometry.iconCenter(index, shape, widget.iconDistanceFromTip);
    return Positioned(
      left: position.dx - iconSide / 2,
      top: position.dy - iconSide / 2,
      width: iconSide,
      height: iconSide,
      child: Semantics(
        label: petal.label,
        button: true,
        onTap: () => widget.onPetalTap(index),
        child: Center(child: petal.icon),
      ),
    );
  }
}

/// Постоянное вращение при удержании, со сглаженным разгоном.
///
/// Скорость выходит на полку по экспоненте — старт без рывка, а формулы
/// аналитические, поэтому симуляцию можно скармливать контроллеру напрямую.
class _HoldSpinSimulation extends Simulation {
  _HoldSpinSimulation({required this.start, required this.velocity});

  /// Постоянная времени разгона в секундах.
  static const double _ramp = 0.28;

  final double start;
  final double velocity;

  @override
  double x(double time) => start + velocity * (time - _ramp * (1 - math.exp(-time / _ramp)));

  @override
  double dx(double time) => velocity * (1 - math.exp(-time / _ramp));

  /// Крутится, пока палец на экране: останавливает контроллер сам жест.
  @override
  bool isDone(double time) => false;
}
