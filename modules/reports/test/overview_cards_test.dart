import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reports/reports.dart';

/// Размер макета, по которому считаются `.w`/`.h` внутри карточки.
const Size _designSize = Size(390, 844);

/// Ширина плитки в две колонки: за вычетом полей экрана и зазора между
/// карточками. Именно в неё вёрстка должна укладываться.
const double _tileWidth = 169;

Widget _host(Widget child) {
  return ScreenUtilInit(
    designSize: _designSize,
    builder: (context, _) => MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(width: _tileWidth, child: child),
        ),
      ),
    ),
  );
}

void main() {
  // Иначе `.w` считается от дефолтных 800 пикселей ширины и отступы карточки
  // раздуваются вдвое — вёрстка тут ни при чём.
  setUp(() {
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.devicePixelRatio = 1;
    view.physicalSize = _designSize;
  });

  tearDown(() {
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });

  testWidgets('WorkCard: двухстрочный заголовок с иконкой влезает в плитку',
      (tester) async {
    await tester.pumpWidget(
      _host(
        WorkCard(
          title: 'Planned vs Completed',
          value: '120',
          unit: '/ 80',
          bgColor: const Color(0xffFBE2C9),
          icon: const SizedBox.shrink(),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Planned vs Completed'), findsOneWidget);
    expect(find.text('120'), findsOneWidget);
    expect(find.text('/ 80'), findsOneWidget);
  });

  testWidgets('HealthCard: рисует заголовок, значение и единицу',
      (tester) async {
    await tester.pumpWidget(
      _host(
        HealthCard(
          title: 'Calories Today',
          value: '1450',
          unit: 'Kcal',
          bgColor: const Color(0xffC7E9D0),
          icon: const SizedBox.shrink(),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Calories Today'), findsOneWidget);
    expect(find.text('1450'), findsOneWidget);
    expect(find.text('Kcal'), findsOneWidget);
  });

  testWidgets('FamilyCard: «⋯» стоит в шапке справа от иконки', (tester) async {
    await tester.pumpWidget(
      _host(
        FamilyCard(
          title: 'Family',
          percent: '20%',
          bgColor: const Color(0xffBEC8F9),
          icon: const SizedBox.shrink(),
        ),
      ),
    );

    expect(tester.takeException(), isNull);

    final menu = find.byType(RelationshipMenuButton);
    expect(menu, findsOneWidget);
    // Иконка слева, «⋯» справа — иначе шапка собрана неверно.
    expect(
      tester.getTopLeft(find.text('20%')).dx,
      lessThan(tester.getTopLeft(menu).dx),
    );
  });

  testWidgets('FamilyCard: нажатие по «⋯» не уходит в onTap карточки',
      (tester) async {
    var cardTaps = 0;
    var menuTaps = 0;

    await tester.pumpWidget(
      _host(
        FamilyCard(
          title: 'Parents',
          percent: '30%',
          bgColor: const Color(0xffBEC8F9),
          icon: const SizedBox.shrink(),
          onTap: () => cardTaps++,
          onMenuTap: () => menuTaps++,
        ),
      ),
    );

    await tester.tap(find.byType(RelationshipMenuButton));
    await tester.pump();

    expect(menuTaps, 1);
    expect(cardTaps, 0);
  });

  testWidgets('RelaxTimeCard: составное время из двух слагаемых',
      (tester) async {
    await tester.pumpWidget(
      _host(
        const RelaxTimeCard(
          title: 'Leisure Time of day',
          bgColor: Color(0xffD9E2B1),
          height: 96,
          durations: [
            RelaxDuration('1', 'hr'),
            RelaxDuration('34', 'min'),
          ],
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('hr'), findsOneWidget);
    expect(find.text('34'), findsOneWidget);
    expect(find.text('min'), findsOneWidget);
  });

  testWidgets('RelaxCard: обычная плитка активности с иконкой', (tester) async {
    await tester.pumpWidget(
      _host(
        RelaxCard(
          title: 'Daily Activities',
          value: '30',
          unit: 'mins',
          bgColor: const Color(0xffD9E2B1),
          icon: const SizedBox.shrink(),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('30'), findsOneWidget);
    expect(find.text('mins'), findsOneWidget);
  });
}
