import 'package:common_base/design_system/ui_components/flower/petal_glass.dart';
import 'package:common_base/design_system/ui_components/flower/petal_shape.dart';
import 'package:flutter/widgets.dart';

/// Стекло на чистых Canvas-градиентах: бледная чаша, насыщенный передний слой
/// и светлые кромки у обоих.
///
/// Здесь нет ни `BackdropFilter`, ни `saveLayer`, ни blur'а — фон за цветком
/// почти плоский, поэтому реальная рефракция бэкдропа не даёт видимой разницы,
/// а стоит полноэкранного блюра на каждый кадр. Весь лепесток — четыре
/// `drawPath`.
///
/// Бордер — размытая кромка ровной плотности по всему контуру, у чаши и слоя
/// заполнения со своими цветом, толщиной и яркостью. Намеренно без градиентов
/// и свечений: любая неравномерность вдоль контура крутилась бы вместе с
/// формой и делала лепестки в разных позициях непохожими друг на друга.
/// Тональные градиенты тела при этом откручиваются на `-worldAngle` через
/// [GradientTransform], так что светлая сторона лепестка остаётся приколота
/// к экрану, пока форма проворачивается под ней.
///
/// Все цвета и толщины вынесены в параметры конструктора — подкрутить палитру
/// можно с экрана, не трогая общий компонент:
/// `PetalFlower(glass: GradientPetalGlass(frontTint: ..., frontOpacity: ...))`.
class GradientPetalGlass implements PetalGlass {
  const GradientPetalGlass({
    this.light = const Alignment(-0.45, -0.55),
    this.frontTint,
    this.backOpacity = 0.32,
    this.backOpacityEdge = 0.16,
    this.frontOpacity = 0.62,
    this.frontOpacityEdge = 0.44,
    this.rimWidth = 0.022,
    this.frontRimWidth = 0.017,
    this.rimOpacity = 0.6,
    this.frontRimOpacity = 0.40,
    this.rimBlur = 0.02,
    this.rimColor = const Color(0xFFFDFDFD),
    this.frontRimColor = const Color.fromARGB(255, 255, 255, 255),
    this.lightRadius = 0.9,
  });

  /// Направление на источник света в координатах бокса лепестка. Управляет
  /// только тональными градиентами тела — кромки от него не зависят.
  final Alignment light;

  /// Цвет переднего слоя. `null` — берётся цвет лепестка ([PetalData.color]),
  /// как у чаши. Задать, если насыщенный слой должен быть другого оттенка, а
  /// не просто плотнее.
  final Color? frontTint;

  /// Плотность бледной чаши: в светлой части и у дальнего края.
  final double backOpacity;
  final double backOpacityEdge;

  /// Плотность переднего слоя: в светлой части и у дальнего края.
  final double frontOpacity;
  final double frontOpacityEdge;

  /// Толщина кромок в долях ширины бокса — масштабируется вместе с цветком.
  final double rimWidth;
  final double frontRimWidth;

  /// Яркость кромок: у чаши и у слоя заполнения.
  final double rimOpacity;
  final double frontRimOpacity;

  /// Размытие кромок, в долях ширины бокса — масштабируется вместе с цветком.
  /// Чёткий штрих превращается в мягкую светлую границу, как в макете.
  /// 0 — резкие линии, как раньше.
  final double rimBlur;

  /// Цвета кромок: у чаши ([rimColor]) и у слоя заполнения ([frontRimColor])
  /// отдельно. По умолчанию белые.
  final Color rimColor;
  final Color frontRimColor;

  /// Радиус светового пятна тональных градиентов тела, в долях бокса
  /// лепестка. Меньше — пятно компактнее и подсветка занимает меньшую
  /// площадь; на кромки не влияет.
  final double lightRadius;

  @override
  void paint(Canvas canvas, PetalPaintContext context) {
    final back = context.shape.back;
    // Пересоздаётся каждый кадр — это дешёвые нативные хендлы, дорогое здесь
    // только saveLayer/blur, которых нет. Если профайлер когда-нибудь укажет
    // сюда — лечится кэшем с квантованием угла до градуса.
    final lock = _LightLock(context.worldAngle);

    _paintBody(canvas, back, context, lock);
    _paintFill(canvas, context, lock);
    _paintRim(canvas, back, rimWidth, rimOpacity, rimColor);
  }

  /// Бледная «чаша» — постоянная часть лепестка. Красится своим цветом
  /// ([PetalData.backColor]), отдельным от слоя заполнения.
  void _paintBody(Canvas canvas, Path back, PetalPaintContext context, GradientTransform lock) {
    canvas.drawPath(
      back,
      Paint()
        ..shader = RadialGradient(
          center: light,
          radius: lightRadius,
          colors: [
            context.backColor.withValues(alpha: backOpacity),
            context.backColor.withValues(alpha: backOpacityEdge),
          ],
          transform: lock,
        ).createShader(context.shape.box),
    );
  }

  /// Насыщенный передний слой: копия контура, растущая из носика, со своей
  /// светлой кромкой.
  ///
  /// Контур не рисуется под масштабом канваса, а трансформируется в новый
  /// [Path]: под неравномерным масштабом (ширина растёт быстрее длины) обводка
  /// расплылась бы в эллипс разной толщины по осям. Градиенты строятся по
  /// границам выросшей копии, поэтому свет и кромка следуют за ней.
  void _paintFill(Canvas canvas, PetalPaintContext context, GradientTransform lock) {
    if (context.progress <= 0) return;

    final shape = context.shape;
    final scale = shape.coverScaleAt(context.progress);
    if (scale.x <= 0 || scale.y <= 0) return;

    final grown = shape.front.transform(_growth(shape, scale).storage);
    final box = grown.getBounds();
    if (box.isEmpty) return;

    final tint = frontTint ?? context.color;

    canvas.save();
    // Клип по чаше, растянутой до [PetalShape.coverWidthMax]: слой может
    // выступить за бока бэка ровно на разрешённую ширину, остальное срезается.
    canvas.clipPath(shape.fillClip);
    canvas.drawPath(
      grown,
      Paint()
        ..shader = RadialGradient(
          center: light,
          radius: lightRadius,
          colors: [
            tint.withValues(alpha: frontOpacity),
            tint.withValues(alpha: frontOpacityEdge),
          ],
          transform: lock,
        ).createShader(box),
    );
    _paintRim(canvas, grown, frontRimWidth, frontRimOpacity, frontRimColor);
    canvas.restore();
  }

  /// Матрица роста переднего контура вокруг носика.
  Matrix4 _growth(PetalShape shape, ({double x, double y}) scale) {
    final pivot = shape.pivot;
    return Matrix4.translationValues(pivot.dx, pivot.dy, 0)
        .multiplied(Matrix4.diagonal3Values(scale.x, scale.y, 1))
        .multiplied(Matrix4.translationValues(-pivot.dx, -pivot.dy, 0));
  }

  /// Размытая кромка по всему контуру — один штрих ровной плотности, без
  /// градиентов и хвостового свечения: у всех лепестков, в любом повороте,
  /// бордер выглядит одинаково.
  void _paintRim(Canvas canvas, Path path, double width, double opacity, Color color) {
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeJoin = StrokeJoin.round
        ..maskFilter = rimBlur > 0 ? MaskFilter.blur(BlurStyle.normal, rimBlur) : null
        ..color = color.withValues(alpha: opacity),
    );
  }
}

/// Откручивает градиент на угол поворота лепестка, оставляя свет в экранных
/// координатах.
class _LightLock extends GradientTransform {
  const _LightLock(this.angle);

  final double angle;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    if (angle == 0) return null;
    final center = bounds.center;
    return Matrix4.translationValues(center.dx, center.dy, 0)
        .multiplied(Matrix4.rotationZ(-angle))
        .multiplied(Matrix4.translationValues(-center.dx, -center.dy, 0));
  }
}
