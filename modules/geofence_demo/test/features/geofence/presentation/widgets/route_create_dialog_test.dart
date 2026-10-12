import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/route_create_dialog.dart';

typedef _Submitted = ({String from, String to, String? name});

void main() {
  GeofenceZone zone(String id, String name) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026),
  );

  final zones = [zone('home', 'Дом'), zone('work', 'Работа')];
  late List<_Submitted> submitted;
  bool? result;

  String? validate(String? from, String? to) =>
      from != null && from == to ? 'Начало и конец маршрута должны отличаться' : null;

  Future<void> open(WidgetTester tester, {Future<String?> Function(String, String, String?)? onSubmit}) async {
    submitted = [];
    result = null;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await showRouteCreateDialog(
                  context,
                  zones: zones,
                  validate: validate,
                  validateName: (n) => n.trim().length > 40 ? 'Слишком длинно' : null,
                  autoName: (f, t) => '$f → $t',
                  onSubmit:
                      onSubmit ??
                      (from, to, name) async {
                        submitted.add((from: from, to: to, name: name));
                        return null;
                      },
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> select(WidgetTester tester, String key, String name) async {
    await tester.tap(find.byKey(ValueKey(key)));
    await tester.pumpAndSettle();
    await tester.tap(find.text(name).last);
    await tester.pumpAndSettle();
  }

  Finder createButton() => find.widgetWithText(FilledButton, 'Создать');

  FilledButton button(WidgetTester tester) => tester.widget<FilledButton>(createButton());

  testWidgets('create is disabled until both zones are selected', (tester) async {
    await open(tester);
    expect(button(tester).onPressed, isNull);

    await select(tester, 'route-from', 'Дом');
    expect(button(tester).onPressed, isNull);

    await select(tester, 'route-to', 'Работа');
    expect(button(tester).onPressed, isNotNull);
    // Hint shows the automatic name.
    expect(find.text('home → work'), findsOneWidget);
  });

  testWidgets('same zone shows an inline error', (tester) async {
    await open(tester);

    await select(tester, 'route-from', 'Дом');
    await select(tester, 'route-to', 'Дом');

    expect(find.text('Начало и конец маршрута должны отличаться'), findsOneWidget);
    await tester.tap(createButton());
    await tester.pumpAndSettle();
    expect(submitted, isEmpty);
    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('submit error keeps the dialog open', (tester) async {
    await open(tester, onSubmit: (_, _, _) async => 'Такой маршрут уже существует');
    await select(tester, 'route-from', 'Дом');
    await select(tester, 'route-to', 'Работа');

    await tester.tap(createButton());
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Такой маршрут уже существует'), findsOneWidget);
    expect(result, isNull);
  });

  testWidgets('success closes with true; trimmed name', (tester) async {
    await open(tester);
    await select(tester, 'route-from', 'Дом');
    await select(tester, 'route-to', 'Работа');
    await tester.enterText(find.byType(TextField), '  На работу ');

    await tester.tap(createButton());
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(result, isTrue);
    expect(submitted, [(from: 'home', to: 'work', name: 'На работу')]);
  });

  testWidgets('empty name is passed as null', (tester) async {
    await open(tester);
    await select(tester, 'route-from', 'Работа');
    await select(tester, 'route-to', 'Дом');
    await tester.enterText(find.byType(TextField), '   ');

    await tester.tap(createButton());
    await tester.pumpAndSettle();

    expect(submitted, [(from: 'work', to: 'home', name: null)]);
  });

  testWidgets('repeated submit is blocked while submitting', (tester) async {
    final completer = Completer<String?>();
    var calls = 0;
    await open(
      tester,
      onSubmit: (_, _, _) {
        calls++;
        return completer.future;
      },
    );
    await select(tester, 'route-from', 'Дом');
    await select(tester, 'route-to', 'Работа');

    await tester.tap(createButton());
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
    await tester.tap(find.byType(FilledButton), warnIfMissed: false);
    await tester.pump();
    expect(calls, 1);

    completer.complete(null);
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('cancel returns false', (tester) async {
    await open(tester);

    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();

    expect(result, isFalse);
    expect(submitted, isEmpty);
  });
}
