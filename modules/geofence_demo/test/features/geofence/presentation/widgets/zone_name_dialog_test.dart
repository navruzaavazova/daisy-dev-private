import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone_exception.dart';
import 'package:geofence_demo/features/geofence/domain/zone_name_rules.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/zone_name_dialog.dart';
import 'package:geofence_demo/features/geofence/presentation/zone_error_text.dart';

const _lengthError = 'Название зоны: от 1 до 40 символов';

String? _validate(String name) {
  try {
    validateZoneName(name);
    return null;
  } on GeofenceZoneException catch (e) {
    return zoneErrorText(e);
  }
}

void main() {
  late List<String> submitted;
  String? result;
  late bool closed;

  /// Opens the dialog from a button; [result]/[closed] capture the outcome.
  Future<void> open(
    WidgetTester tester, {
    String initialName = 'Зона 1',
    String? Function(String)? validate,
    Future<String?> Function(String)? onSubmit,
  }) async {
    submitted = [];
    result = null;
    closed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await showZoneNameDialog(
                  context,
                  title: 'Новая зона',
                  submitLabel: 'Сохранить',
                  initialName: initialName,
                  validate: validate ?? _validate,
                  onSubmit:
                      onSubmit ??
                      (name) async {
                        submitted.add(name);
                        return null;
                      },
                );
                closed = true;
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

  Finder submitButton() => find.widgetWithText(FilledButton, 'Сохранить');

  testWidgets('shows initial name', (tester) async {
    await open(tester);

    expect(find.widgetWithText(TextField, 'Зона 1'), findsOneWidget);
    expect(find.text(_lengthError), findsNothing);
  });

  testWidgets('empty input shows error and does not submit', (tester) async {
    await open(tester);

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(find.text(_lengthError), findsOneWidget);

    await tester.tap(submitButton());
    await tester.pumpAndSettle();

    expect(submitted, isEmpty);
    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('41 characters: error, input is not truncated', (tester) async {
    await open(tester);

    await tester.enterText(find.byType(TextField), 'a' * 41);
    await tester.pump();

    expect(find.text(_lengthError), findsOneWidget);
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, hasLength(41));
  });

  testWidgets('validate error is shown inline', (tester) async {
    await open(tester, validate: (_) => 'Зона «Дом» уже существует');

    await tester.enterText(find.byType(TextField), 'Дом');
    await tester.pump();

    expect(find.text('Зона «Дом» уже существует'), findsOneWidget);
  });

  testWidgets('submit error keeps dialog open', (tester) async {
    await open(tester, onSubmit: (_) async => 'Нет разрешения на геолокацию');

    await tester.tap(submitButton());
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Нет разрешения на геолокацию'), findsOneWidget);
    expect(closed, isFalse);
  });

  testWidgets('success closes with trimmed name', (tester) async {
    await open(tester);

    await tester.enterText(find.byType(TextField), '  Дом  ');
    await tester.tap(submitButton());
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(closed, isTrue);
    expect(result, 'Дом');
    expect(submitted, ['Дом']);
  });

  testWidgets('button is disabled while submitting', (tester) async {
    final completer = Completer<String?>();
    var calls = 0;
    await open(
      tester,
      onSubmit: (_) {
        calls++;
        return completer.future;
      },
    );

    await tester.tap(submitButton());
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.tap(find.byType(FilledButton), warnIfMissed: false);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(calls, 1);

    completer.complete(null);
    await tester.pumpAndSettle();
    expect(result, 'Зона 1');
  });

  testWidgets('cancel returns null', (tester) async {
    await open(tester);

    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();

    expect(closed, isTrue);
    expect(result, isNull);
    expect(submitted, isEmpty);
  });

  testWidgets('shows helperText', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showZoneNameDialog(
                context,
                title: 'Переименовать маршрут',
                submitLabel: 'Переименовать',
                helperText: 'Оставьте пустым — название по зонам',
                validate: (_) => null,
                onSubmit: (_) async => null,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Оставьте пустым — название по зонам'), findsOneWidget);
  });
}
