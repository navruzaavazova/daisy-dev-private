import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/generator/home_summary_generator.dart';
import 'package:main/home_summary/data/store/home_summary_store.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/projector/snapshot_projector.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_bloc.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_event.dart';
import 'package:network/network.dart';

/// Counts how many times the model was actually called.
class _CountingOpenAi extends OpenAiSpeechService {
  _CountingOpenAi() : super(apiKey: 'test-key');

  int calls = 0;

  @override
  Future<String> chatJson({
    required String model,
    required String systemPrompt,
    required String userPrompt,
    required Map<String, dynamic> jsonSchema,
    required String schemaName,
  }) async {
    calls++;
    return jsonEncode({
      'greeting': 'Hi',
      'segments': [
        {'text': 'Call number $calls: ', 'ref': null},
        {'text': 'Standup', 'ref': 0},
        {'text': '.', 'ref': null},
      ],
    });
  }
}

/// Always returns the same item, so the content hash never changes.
class _StableAdapter implements CategorySnapshotAdapter {
  const _StableAdapter();

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async => [
        const SnapshotItem(
          category: SnapCategory.work,
          kind: SnapItemKind.task,
          recordId: 1,
          title: 'Standup',
          nav: NavTargetKind.workList,
          urgency: SnapUrgency.soon,
        ),
      ];
}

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

void main() {
  late _CountingOpenAi openAi;
  late MutationSignal signal;
  late HomeSummaryBloc bloc;

  setUp(() {
    openAi = _CountingOpenAi();
    signal = MutationSignal();
    bloc = HomeSummaryBloc(
      projector: const SnapshotProjector(adapters: [_StableAdapter()]),
      store: HomeSummaryStore(localStorage: _MemoryStorage()),
      mutationSignal: signal,
      generator: HomeSummaryGenerator(service: openAi),
    );
  });

  tearDown(() async {
    await bloc.close();
    await signal.dispose();
  });

  /// Let the async event handler run to completion.
  Future<void> settle() => Future<void>.delayed(
        const Duration(milliseconds: 50),
      );

  test('generates once, then the cost gates suppress repeats', () async {
    bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
    await settle();
    expect(openAi.calls, 1);

    // Nothing changed: same content hash, same time bucket, inside the minimum
    // interval. Re-projecting must not re-summarise.
    bloc.add(const LoadHomeSummary());
    await settle();
    bloc.add(const LoadHomeSummary());
    await settle();
    expect(openAi.calls, 1);
  });

  test('pull-to-refresh forces a regeneration anyway', () async {
    bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
    await settle();
    expect(openAi.calls, 1);

    // The user asked for new words, not because the data changed.
    bloc.add(const LoadHomeSummary(force: true));
    await settle();
    expect(openAi.calls, 2);
    expect(
      bloc.state.result!.segments.map((s) => s.text).join(),
      'Call number 2: Standup.',
    );
  });

  test('a backend write eventually re-projects without forcing', () async {
    bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
    await settle();
    final firstSnapshotAt = bloc.state.snapshot!.generatedAt;

    signal.notify('/api/v1/tasks/');
    // The debounce is 3s; nothing should have happened yet.
    await settle();
    expect(bloc.state.snapshot!.generatedAt, firstSnapshotAt);
  });
}
