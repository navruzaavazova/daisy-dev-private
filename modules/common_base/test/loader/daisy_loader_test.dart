import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Фирменный лоадер заменил системный спиннер, который без явного цвета
/// красился в фиолетовый seed Material 3.
Widget host(Widget child, {bool reduceMotion = false}) => MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: Directionality(textDirection: TextDirection.ltr, child: Center(child: child)),
    );

AnimationController? spinOf(WidgetTester tester) {
  final rotation = tester.widget<RotationTransition>(find.byType(RotationTransition));
  return rotation.turns as AnimationController?;
}

void main() {
  testWidgets('занимает ровно заданный размер', (tester) async {
    await tester.pumpWidget(host(const DaisyLoader(size: 36)));
    expect(tester.getSize(find.byType(DaisyLoader)), const Size(36, 36));
  });

  testWidgets('компактный вариант влезает в 24-px слот догрузки списка', (tester) async {
    await tester.pumpWidget(host(const DaisyLoader.compact()));
    expect(tester.getSize(find.byType(DaisyLoader)), const Size.square(DaisyLoader.compactSize));
  });

  testWidgets('крутится', (tester) async {
    await tester.pumpWidget(host(const DaisyLoader()));
    expect(spinOf(tester)!.isAnimating, isTrue);
    final before = spinOf(tester)!.value;
    await tester.pump(const Duration(milliseconds: 300));
    expect(spinOf(tester)!.value, isNot(before));
  });

  testWidgets('при «уменьшить движение» стоит на месте', (tester) async {
    await tester.pumpWidget(host(const DaisyLoader(), reduceMotion: true));
    expect(spinOf(tester)!.isAnimating, isFalse);
    // Нет бесконечной анимации — кадр устаканивается.
    await tester.pumpAndSettle();
  });

  testWidgets('молчит для скринридера, пока не задана подпись', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(host(const DaisyLoader()));
    expect(find.bySemanticsLabel('Loading'), findsNothing);

    await tester.pumpWidget(host(const DaisyLoader(semanticsLabel: 'Loading')));
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    handle.dispose();
  });
}
