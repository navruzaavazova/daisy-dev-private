import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/zone_draft_panel.dart';
import 'package:geofence_demo/features/geofence/presentation/zone_draft.dart';
import 'package:latlong2/latlong.dart';

void main() {
  const draft = ZoneDraft(center: LatLng(41.3, 69.2), radiusMeters: 150);

  Future<void> pump(
    WidgetTester tester, {
    ValueChanged<double>? onRadiusChanged,
    VoidCallback? onCancel,
    VoidCallback? onSave,
    bool busy = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ZoneDraftPanel(
          draft: draft,
          busy: busy,
          onRadiusChanged: onRadiusChanged ?? (_) {},
          onCancel: onCancel ?? () {},
          onSave: onSave ?? () {},
        ),
      ),
    ),
  );

  Finder saveButton() => find.widgetWithText(FilledButton, 'Сохранить…');

  testWidgets('shows radius', (tester) async {
    await pump(tester);

    expect(find.text('Радиус: 150 м'), findsOneWidget);
  });

  testWidgets('dragging the slider reports radius', (tester) async {
    final values = <double>[];
    await pump(tester, onRadiusChanged: values.add);

    await tester.drag(find.byType(Slider), const Offset(200, 0));

    expect(values, isNotEmpty);
    expect(values.last, greaterThan(150));
  });

  testWidgets('cancel and save call their callbacks', (tester) async {
    var cancelled = 0;
    var saved = 0;
    await pump(tester, onCancel: () => cancelled++, onSave: () => saved++);

    await tester.tap(find.text('Отмена'));
    await tester.tap(saveButton());

    expect(cancelled, 1);
    expect(saved, 1);
  });

  testWidgets('save is disabled while busy', (tester) async {
    await pump(tester, busy: true);

    expect(tester.widget<FilledButton>(saveButton()).onPressed, isNull);
  });
}
