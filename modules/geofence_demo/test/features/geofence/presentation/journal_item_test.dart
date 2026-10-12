import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/route_completion.dart';
import 'package:geofence_demo/features/geofence/presentation/journal_item.dart';

void main() {
  final t0 = DateTime.utc(2026, 10, 12, 8);
  DateTime at(int minutes) => t0.add(Duration(minutes: minutes));

  GeofenceLogEntry entry(String zoneId, int minutes) =>
      GeofenceLogEntry(type: GeofenceLogType.enter, timestamp: at(minutes), zoneId: zoneId);

  RouteCompletion completion(String id, int departed, int arrived) =>
      RouteCompletion(routeId: id, fromZoneId: 'a', toZoneId: 'b', departedAt: at(departed), arrivedAt: at(arrived));

  String label(JournalItem item) => switch (item) {
    ZoneEventItem(:final entry) => 'zone ${entry.zoneId}',
    RouteCompletionItem(:final completion) => 'route ${completion.routeId}',
  };

  test('mixed feed is newest first', () {
    final journal = buildJournal(
      [entry('z3', 30), entry('z2', 20), entry('z1', 0)],
      [completion('r2', 15, 25), completion('r1', 0, 10)],
    );

    expect(journal.map(label), ['zone z3', 'route r2', 'zone z2', 'route r1', 'zone z1']);
  });

  test('at equal time the completion goes above the zone event', () {
    final journal = buildJournal([entry('b', 20), entry('a', 0)], [completion('r1', 0, 20)]);

    expect(journal.map(label), ['route r1', 'zone b', 'zone a']);
  });

  test('overlap completion is placed at the exit time', () {
    final item = RouteCompletionItem(completion('r1', 15, 10));

    expect(item.at, at(15));
  });

  test('empty', () {
    expect(buildJournal(const [], const []), isEmpty);
  });
}
