import 'dart:math' as math;

import 'package:common_base/design_system/ui_components/flower/flower.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Размер поля цветка в тестах — от него считаются orbit и сторона лепестка.
const Size _viewport = Size(360, 360);

List<PetalData> _petals({double progress = 0.5}) => List<PetalData>.generate(
      5,
      (index) => PetalData(
        color: const Color(0xFF54C756),
        progress: progress,
        icon: const SizedBox.shrink(),
        label: 'petal $index',
      ),
    );

Widget _host({
  required ValueChanged<int> onPetalTap,
  ValueChanged<int>? onSelectedChanged,
  double progress = 0.5,
}) {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: _viewport.width,
          height: _viewport.height,
          child: PetalFlower(
            petals: _petals(progress: progress),
            onPetalTap: onPetalTap,
            onSelectedChanged: onSelectedChanged,
          ),
        ),
      ),
    ),
  );
}

/// Текущий угол поворота, прочитанный прямо у painter'а.
double _rotationOf(WidgetTester tester) {
  final paint = tester.widget<CustomPaint>(
    find.descendant(of: find.byType(PetalFlower), matching: find.byType(CustomPaint)).first,
  );
  final painter = paint.painter;
  if (painter is! PetalFlowerPainter) throw StateError('ожидался PetalFlowerPainter');
  return painter.rotation.value;
}

/// Тянет по горизонтали от [from] на [by] пикселей.
///
/// Таймстемпы проставляются явно: у [TestGesture.moveTo] по умолчанию
/// `timeStamp: Duration.zero`, и тогда velocity tracker получает все сэмплы в
/// один и тот же момент времени и выдаёт нулевую скорость — инерция в тесте
/// просто не возникает.
Future<void> _dragTangentially(
  WidgetTester tester, {
  required Offset from,
  required double by,
  int steps = 10,
}) async {
  const frame = Duration(milliseconds: 16);
  var elapsed = Duration.zero;
  final gesture = await tester.startGesture(from);
  for (var step = 1; step <= steps; step++) {
    elapsed += frame;
    await gesture.moveTo(from + Offset(by * step / steps, 0), timeStamp: elapsed);
    await tester.pump(frame);
  }
  await gesture.up();
}

void main() {
  group('PetalFlowerGeometry', () {
    const geometry = PetalFlowerGeometry(size: _viewport, count: 5, rotation: 0);

    test('прямое и обратное преобразование сходятся', () {
      const unit = Offset(0.42, 0.63);
      final shape = defaultPetalShapes.first;
      for (var index = 0; index < 5; index++) {
        final roundTrip = geometry.toUnit(index, shape, geometry.toWidget(index, shape, unit));
        expect(roundTrip.dx, closeTo(unit.dx, 1e-9));
        expect(roundTrip.dy, closeTo(unit.dy, 1e-9));
      }
    });

    test('остриё лепестка смотрит в центр цветка', () {
      // Форма цветка держится на этом: острия сходятся у середины, широкие
      // края расходятся наружу. Если pivot уедет, получится хоровод отдельных
      // клякс вместо цветка.
      final shape = defaultPetalShapes.first;
      final tip = geometry.toWidget(0, shape, shape.pivot);
      expect((tip - geometry.center).distance, closeTo(geometry.tipInset, 1e-9));

      final crown = geometry.toWidget(0, shape, const Offset(0.5, 0));
      expect(
        (crown - geometry.center).distance,
        greaterThan((tip - geometry.center).distance),
        reason: 'макушка обязана быть дальше от центра, чем остриё',
      );
    });

    test('nearestSlot притягивает к кратному шагу', () {
      final step = geometry.step;
      expect(geometry.nearestSlot(step * 0.4), closeTo(0, 1e-9));
      expect(geometry.nearestSlot(step * 0.6), closeTo(step, 1e-9));
    });

    test('selectedAt возвращает лепесток в верхнем слоте', () {
      final step = geometry.step;
      expect(geometry.selectedAt(0), 0);
      // Провернули цветок на шаг назад — наверх встал первый лепесток.
      expect(geometry.selectedAt(-step), 1);
      // И на полный оборот вперёд — снова нулевой.
      expect(geometry.selectedAt(2 * math.pi), 0);
    });

    test('лепестки не вылезают за бокс цветка', () {
      // Stack клипает по своим границам, поэтому дальняя точка контура — с
      // учётом самого высокого слота — обязана укладываться в половину меньшей
      // стороны. Сторожит подбор petalWidthFactor/tipInsetFactor/высот слотов.
      // Габариты — реальная область цветка на дашборде (ширина телефона), а не
      // квадрат: на ней ширина лепестка упирается в кап 113.
      const dashboardArea = PetalFlowerGeometry(
        size: Size(390, 520),
        count: 5,
        rotation: 0,
      );
      for (final shape in defaultPetalShapes) {
        expect(dashboardArea.fitsInside(shape), isTrue);
      }
    });

    test('лепесток принимает высоту слота, который проезжает', () {
      // Высота — свойство позиции, а не лепестка: на каждом слоте лепесток
      // обязан принять ровно его высоту из макета, между слотами — плавно
      // перетекать в границах соседних высот.
      final scales = PetalFlowerGeometry.designLengthScales;
      for (var slot = 0; slot < scales.length; slot++) {
        expect(geometry.lengthScaleOf(slot), closeTo(scales[slot], 1e-9));
      }

      // Полшага между слотами 0 и 1 — строго между их высотами.
      final half = PetalFlowerGeometry(
        size: _viewport,
        count: 5,
        rotation: geometry.step / 2,
      ).lengthScaleOf(0);
      final low = math.min(scales.first, scales[1]);
      final high = math.max(scales.first, scales[1]);
      expect(half, greaterThan(low));
      expect(half, lessThan(high));
    });

    test('slotFor выбирает короткий путь, а не через круг', () {
      const turned = PetalFlowerGeometry(size: _viewport, count: 5, rotation: 0);
      final step = turned.step;
      // Чтобы наверх встал лепесток 1, крутить нужно на -step, а не на +4*step.
      expect(turned.slotFor(1), closeTo(-step, 1e-9));
    });
  });

  group('PetalFlower', () {
    testWidgets('в Column + Expanded занимает всю выданную область', (tester) async {
      // Раскладка экрана дашборда. Ловушка: без fit: expand у Stack
      // единственным непозиционированным ребёнком остаётся кнопка снизу, Stack
      // ужимается до её ширины, и цветок рисуется в узкой полоске у края.
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 200),
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      PetalFlower(petals: _petals(), onPetalTap: (_) {}),
                      const Positioned(
                        left: 0,
                        right: 0,
                        bottom: 8,
                        child: Center(child: SizedBox(width: 72, height: 72)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      final screen = tester.getSize(find.byType(Scaffold));
      final flower = tester.getSize(find.byType(PetalFlower));
      expect(flower.width, screen.width);
      expect(flower.height, screen.height - 200);
    });

    testWidgets('рисуется без исключений', (tester) async {
      await tester.pumpWidget(_host(onPetalTap: (_) {}));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(PetalFlower), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('перетаскивание крутит цветок и доводит его ровно до слота', (tester) async {
      final selected = <int>[];
      await tester.pumpWidget(_host(onPetalTap: (_) {}, onSelectedChanged: selected.add));
      await tester.pump();

      final center = tester.getCenter(find.byType(PetalFlower));
      // Тянем по касательной у верхнего лепестка дальше половины шага, чтобы
      // доводка ушла на соседний слот, а не вернулась назад.
      await _dragTangentially(tester, from: center + const Offset(0, -90), by: 140);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(selected, isNotEmpty, reason: 'после доводки должен смениться выбранный лепесток');

      // Пружина обязана осесть ровно на кратном шагу угле, иначе лепесток
      // замрёт между позициями.
      const geometry = PetalFlowerGeometry(size: _viewport, count: 5, rotation: 0);
      final rotation = _rotationOf(tester);
      expect(rotation, closeTo(geometry.nearestSlot(rotation), 0.01));
      expect(rotation, greaterThan(0.1), reason: 'цветок не должен откатиться в исходное положение');
    });

    testWidgets('удержание крутит в сторону нажатой половины и тормозит на отпускании', (tester) async {
      await tester.pumpWidget(_host(onPetalTap: (_) {}));
      await tester.pump();

      final center = tester.getCenter(find.byType(PetalFlower));

      Future<double> holdAt(Offset point) async {
        final gesture = await tester.startGesture(point);
        await tester.pump(kLongPressTimeout + const Duration(milliseconds: 32));
        await tester.pump(const Duration(milliseconds: 400));
        final held = _rotationOf(tester);
        await gesture.up();
        // Если бы удержание не тормозилось, симуляция крутилась бы вечно и
        // pumpAndSettle не завершился бы.
        await tester.pumpAndSettle();
        return held;
      }

      final start = _rotationOf(tester);
      final leftHeld = await holdAt(center + const Offset(-120, 0));
      expect(leftHeld, lessThan(start), reason: 'удержание слева крутит против часовой');

      final afterLeft = _rotationOf(tester);
      final rightHeld = await holdAt(center + const Offset(120, 0));
      expect(rightHeld, greaterThan(afterLeft), reason: 'удержание справа крутит по часовой');

      expect(tester.takeException(), isNull);
    });

    testWidgets('тап по активному лепестку открывает категорию', (tester) async {
      final taps = <int>[];
      await tester.pumpWidget(_host(onPetalTap: taps.add));
      await tester.pump();

      // Верхний лепесток при нулевом повороте — нулевой.
      final center = tester.getCenter(find.byType(PetalFlower));
      await tester.tapAt(center + const Offset(0, -90));
      await tester.pumpAndSettle();

      expect(taps, [0]);
    });

    testWidgets('тап мимо лепестков ничего не открывает', (tester) async {
      final taps = <int>[];
      await tester.pumpWidget(_host(onPetalTap: taps.add));
      await tester.pump();

      // Угол поля — туда ни один лепесток не дотягивается.
      final topLeft = tester.getTopLeft(find.byType(PetalFlower));
      await tester.tapAt(topLeft + const Offset(4, 4));
      await tester.pumpAndSettle();

      expect(taps, isEmpty);
    });

    testWidgets('смена прогресса не роняет отрисовку', (tester) async {
      await tester.pumpWidget(_host(onPetalTap: (_) {}));
      await tester.pump();

      await tester.pumpWidget(_host(onPetalTap: (_) {}, progress: 1));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });
}
