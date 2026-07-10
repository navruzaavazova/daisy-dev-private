import 'dart:convert';

import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/store/home_summary_store.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';

class _MemoryStorage implements LocalStorage {
  final _values = <LocalStorageKey, Object>{};

  @override
  String? getString(LocalStorageKey key) => _values[key] as String?;
  @override
  bool? getBool(LocalStorageKey key) => _values[key] as bool?;
  @override
  int? getInt(LocalStorageKey key) => _values[key] as int?;
  @override
  double? getDouble(LocalStorageKey key) => _values[key] as double?;

  @override
  Future<void> setString(LocalStorageKey key, String value) async =>
      _values[key] = value;
  @override
  Future<void> setBool(LocalStorageKey key, bool value) async =>
      _values[key] = value;
  @override
  Future<void> setInt(LocalStorageKey key, int value) async =>
      _values[key] = value;
  @override
  Future<void> setDouble(LocalStorageKey key, double value) async =>
      _values[key] = value;
  @override
  Future<void> remove(LocalStorageKey key) async => _values.remove(key);
}

final _now = DateTime(2026, 7, 10, 14);

HomeSummaryResult _result() => HomeSummaryResult(
      greeting: 'Good afternoon',
      segments: const [
        SummarySegment.text('You have '),
        SummarySegment.item(
          text: 'Standup',
          kind: SnapItemKind.task,
          urgency: SnapUrgency.soon,
          nav: NavTargetKind.workList,
          recordId: 1,
        ),
        SummarySegment.text(' shortly.'),
      ],
      sourceHash: 'abc',
      timeBucket: 'afternoon',
      generatedAt: _now,
    );

void main() {
  late _MemoryStorage storage;
  late HomeSummaryStore store;

  setUp(() {
    storage = _MemoryStorage();
    store = HomeSummaryStore(localStorage: storage);
  });

  test('a result written by this build round-trips', () async {
    await store.writeResult(_result());

    final restored = store.readResult();
    expect(restored, isNotNull);
    expect(
      restored!.segments.map((s) => s.text).join(),
      'You have Standup shortly.',
    );
    expect(restored.matches('abc', 'afternoon'), isTrue);
  });

  test('a result written under older segment rules is discarded', () async {
    // Observed on device: after changing who chooses the bold text, the cached
    // result kept replaying the OLD rules because its hash still matched.
    final stale = _result().toJson()..['schemaVersion'] = 1;
    await storage.setString(
      LocalStorageKey.homeSummaryResult,
      jsonEncode(stale),
    );

    // Discarded outright, so the bloc regenerates once on upgrade.
    expect(store.readResult(), isNull);
  });

  test('a result with no version at all is discarded', () async {
    final ancient = _result().toJson()..remove('schemaVersion');
    await storage.setString(
      LocalStorageKey.homeSummaryResult,
      jsonEncode(ancient),
    );

    expect(store.readResult(), isNull);
  });

  test('corrupt json never throws', () async {
    await storage.setString(LocalStorageKey.homeSummaryResult, '{not json');

    expect(store.readResult(), isNull);
  });
}
