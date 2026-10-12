import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/route_suggestions.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/route_suggestion_card.dart';

void main() {
  final suggestion = RouteSuggestion(
    fromZoneId: 'z_1',
    toZoneId: 'z_2',
    count: 4,
    lastAt: DateTime.utc(2026, 10, 12),
    typicalDuration: const Duration(minutes: 23),
  );

  Future<void> pump(WidgetTester tester, {VoidCallback? onAccept, VoidCallback? onDismiss, bool enabled = true}) =>
      tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RouteSuggestionCard(
              title: 'Дом → Работа',
              suggestion: suggestion,
              enabled: enabled,
              onAccept: onAccept ?? () {},
              onDismiss: onDismiss ?? () {},
            ),
          ),
        ),
      );

  testWidgets('shows title and stats', (tester) async {
    await pump(tester);

    expect(find.text('Подсказка: Дом → Работа'), findsOneWidget);
    expect(find.text('4 раза за 14 дней · обычно за 23 мин'), findsOneWidget);
  });

  testWidgets('buttons call their callbacks', (tester) async {
    var accepted = 0;
    var dismissed = 0;
    await pump(tester, onAccept: () => accepted++, onDismiss: () => dismissed++);

    await tester.tap(find.text('Создать'));
    await tester.tap(find.text('Скрыть'));

    expect(accepted, 1);
    expect(dismissed, 1);
  });

  testWidgets('create is disabled when not enabled', (tester) async {
    await pump(tester, enabled: false);

    final button = tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Создать'));
    expect(button.onPressed, isNull);
  });
}
