import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/route_suggestions.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/routes_panel.dart';

void main() {
  GeofenceRoute route(String id, {String? name}) =>
      GeofenceRoute(id: id, fromZoneId: 'z_1', toZoneId: 'z_2', name: name, createdAt: DateTime.utc(2026));

  final suggestion = RouteSuggestion(
    fromZoneId: 'z_2',
    toZoneId: 'z_3',
    count: 3,
    lastAt: DateTime.utc(2026, 10, 12),
    typicalDuration: const Duration(minutes: 10),
  );

  final routes = [route('r1'), route('r2', name: 'На работу')];

  Future<void> pump(
    WidgetTester tester, {
    List<GeofenceRoute>? routesOverride,
    List<RouteSuggestion> suggestions = const [],
    bool canAdd = true,
    int zoneCount = 3,
    VoidCallback? onAdd,
    ValueChanged<GeofenceRoute>? onRename,
    ValueChanged<GeofenceRoute>? onDelete,
    ValueChanged<RouteSuggestion>? onAccept,
    ValueChanged<RouteSuggestion>? onDismiss,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: RoutesPanel(
          routes: routesOverride ?? routes,
          suggestions: suggestions,
          routeName: (r) => r.name ?? 'Дом → Работа',
          routeSubtitle: (r) => r.name == null ? null : 'Дом → Работа',
          suggestionTitle: (_) => 'Работа → Зал',
          maxRoutes: 20,
          canAdd: canAdd,
          onAdd: onAdd ?? () {},
          zoneCount: zoneCount,
          onRename: onRename ?? (_) {},
          onDelete: onDelete ?? (_) {},
          onAcceptSuggestion: onAccept,
          onDismissSuggestion: onDismiss,
        ),
      ),
    ),
  );

  // Flutter 3.35: FilledButton.tonalIcon builds a private FilledButton subclass, and
  // widgetWithText matches the exact runtimeType, so match by `is` instead.
  Finder addButton() =>
      find.ancestor(of: find.text('Добавить'), matching: find.byWidgetPredicate((w) => w is FilledButton));

  testWidgets('counter', (tester) async {
    await pump(tester);

    expect(find.text('Маршруты: 2 из 20'), findsOneWidget);
    expect(find.text('Нужно минимум две зоны'), findsNothing);
  });

  testWidgets('add calls onAdd; disabled when !canAdd', (tester) async {
    var added = 0;
    await pump(tester, onAdd: () => added++);
    await tester.tap(addButton());
    expect(added, 1);

    await pump(tester, canAdd: false);
    expect(tester.widget<FilledButton>(addButton()).onPressed, isNull);
  });

  testWidgets('suggestion buttons', (tester) async {
    RouteSuggestion? accepted;
    RouteSuggestion? dismissed;
    await pump(tester, suggestions: [suggestion], onAccept: (s) => accepted = s, onDismiss: (s) => dismissed = s);

    expect(find.byKey(const ValueKey('route-suggestion-z_2-z_3')), findsOneWidget);
    expect(find.text('Подсказка: Работа → Зал'), findsOneWidget);
    await tester.tap(find.text('Создать'));
    await tester.tap(find.text('Скрыть'));

    expect(accepted, suggestion);
    expect(dismissed, suggestion);
  });

  testWidgets('menu calls onRename and onDelete', (tester) async {
    GeofenceRoute? renamed;
    GeofenceRoute? deleted;
    await pump(tester, onRename: (r) => renamed = r, onDelete: (r) => deleted = r);

    await tester.tap(find.byTooltip('Действия с маршрутом «Дом → Работа»'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Переименовать'));
    await tester.pumpAndSettle();
    expect(renamed?.id, 'r1');

    await tester.tap(find.byTooltip('Действия с маршрутом «На работу»'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    expect(deleted?.id, 'r2');
  });

  testWidgets('custom name has the zones as subtitle', (tester) async {
    await pump(tester);

    final custom = find.byKey(const ValueKey('route-tile-r2'));
    expect(find.descendant(of: custom, matching: find.text('На работу')), findsOneWidget);
    expect(find.descendant(of: custom, matching: find.text('Дом → Работа')), findsOneWidget);
    final auto = tester.widget<ListTile>(find.byKey(const ValueKey('route-tile-r1')));
    expect(auto.subtitle, isNull);
  });

  testWidgets('empty state', (tester) async {
    await pump(tester, routesOverride: const []);

    expect(find.textContaining('Маршрутов пока нет'), findsOneWidget);
    expect(find.text('Маршруты: 0 из 20'), findsOneWidget);
  });

  testWidgets('fewer than two zones', (tester) async {
    await pump(tester, routesOverride: const [], zoneCount: 1, canAdd: false);

    expect(find.text('Нужно минимум две зоны'), findsOneWidget);
    // The call to action can't be followed with fewer than two zones.
    expect(find.textContaining('Маршрутов пока нет'), findsNothing);
  });
}
