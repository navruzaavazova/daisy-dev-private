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
        {'text': "You've got ", 'ref': null},
        {'text': 'Standup', 'ref': 0},
        {'text': ' shortly.', 'ref': null},
      ],
    });
  }
}

/// Flips from healthy to failing, so one bloc can experience an outage.
class _FlakyAdapter implements CategorySnapshotAdapter {
  bool fails = false;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async {
    if (fails) throw const ServerFailure(statusCode: 500);
    return const [
      SnapshotItem(
        category: SnapCategory.work,
        kind: SnapItemKind.task,
        recordId: 1,
        title: 'Standup',
        nav: NavTargetKind.workList,
        urgency: SnapUrgency.soon,
      ),
    ];
  }
}

class _MemoryStorage implements LocalStorage {
  final values = <LocalStorageKey, Object>{};

  @override
  String? getString(LocalStorageKey key) => values[key] as String?;
  @override
  bool? getBool(LocalStorageKey key) => values[key] as bool?;
  @override
  int? getInt(LocalStorageKey key) => values[key] as int?;
  @override
  double? getDouble(LocalStorageKey key) => values[key] as double?;

  @override
  Future<void> setString(LocalStorageKey key, String value) async =>
      values[key] = value;
  @override
  Future<void> setBool(LocalStorageKey key, bool value) async =>
      values[key] = value;
  @override
  Future<void> setInt(LocalStorageKey key, int value) async =>
      values[key] = value;
  @override
  Future<void> setDouble(LocalStorageKey key, double value) async =>
      values[key] = value;
  @override
  Future<void> remove(LocalStorageKey key) async => values.remove(key);
}

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 50));

void main() {
  late _FlakyAdapter adapter;
  late _CountingOpenAi openAi;
  late _MemoryStorage storage;
  late MutationSignal signal;
  late HomeSummaryBloc bloc;

  setUp(() {
    adapter = _FlakyAdapter();
    openAi = _CountingOpenAi();
    storage = _MemoryStorage();
    signal = MutationSignal();
    bloc = HomeSummaryBloc(
      projector: SnapshotProjector(adapters: [adapter]),
      store: HomeSummaryStore(localStorage: storage),
      mutationSignal: signal,
      generator: HomeSummaryGenerator(service: openAi),
    );
  });

  tearDown(() async {
    await bloc.close();
    await signal.dispose();
  });

  test('a degraded refresh never replaces real content with an empty summary',
      () async {
    bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
    await settle();
    expect(bloc.state.snapshot!.items, hasLength(1));

    // The network drops.
    adapter.fails = true;
    bloc.add(const LoadHomeSummary());
    await settle();

    // The user keeps seeing their real task, not "nothing needs you".
    expect(bloc.state.snapshot!.items, hasLength(1));
    expect(bloc.state.snapshot!.isDegraded, isFalse);
  });

  test('a degraded projection is never cached', () async {
    // Nothing has ever succeeded, so there is no snapshot to protect.
    adapter.fails = true;
    bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
    await settle();

    expect(bloc.state.snapshot!.isDegraded, isTrue);
    // A transient outage must not survive a cold start.
    expect(storage.values[LocalStorageKey.homeSummarySnapshot], isNull);
  });

  test('we never pay OpenAI to summarise an outage', () async {
    adapter.fails = true;
    bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
    await settle();

    expect(openAi.calls, 0);

    // ...and once it recovers, it summarises normally.
    adapter.fails = false;
    bloc.add(const LoadHomeSummary());
    await settle();

    expect(openAi.calls, 1);
  });

  test('a healthy projection is still cached and summarised', () async {
    bloc.add(const LoadHomeSummary(firstName: 'Oleg'));
    await settle();

    expect(storage.values[LocalStorageKey.homeSummarySnapshot], isNotNull);
    expect(openAi.calls, 1);
  });
}
