import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';
import 'package:talker/talker.dart';

import 'fake_local_storage.dart';

class _MockSource extends Mock implements HealthSyncSource {}

class _MockCreateActivity extends Mock implements CreateActivityUseCase {}

class _MockCreateHealthRecord extends Mock
    implements CreateHealthRecordUseCase {}

class _MockGetActivities extends Mock implements GetActivitiesUseCase {}

class _MockTalker extends Mock implements Talker {}

/// 02.08.2026 11:30 — час 09:00 давно закрыт, час 11:00 ещё идёт.
final _now = DateTime(2026, 8, 2, 11, 30);

const _hourKey = 'apple_health:h:2026-08-02T09';

ActivityHealthRecord _record({
  required String type,
  required num value,
  int minute = 5,
}) {
  return ActivityHealthRecord(
    id: '',
    type: type,
    value: NumericHealthValue(numericValue: value),
    unit: '',
    startTime: DateTime(2026, 8, 2, 9, minute),
    endTime: DateTime(2026, 8, 2, 9, minute),
  );
}

ActivityResponseModel _activity({
  int id = 412,
  int? user = 77,
  String? customActivityId,
  List<ActivityHealthRecordModel>? healthRecords,
}) {
  return ActivityResponseModel(
    id: id,
    user: user,
    customActivityId: customActivityId,
    category: 2,
    categoryDisplay: 'Health',
    subCategory: 8,
    subCategoryDisplay: 'Apple Health',
    status: 'completed',
    statusDisplay: 'Completed',
    isVoiceAdded: false,
    createdAt: _now,
    healthRecords: healthRecords,
  );
}

ActivityHealthRecordModel _remoteRecord(String unit) {
  return ActivityHealthRecordModel(
    source: 'apple_health',
    sourceDisplay: 'Apple Health',
    value: 1,
    unit: unit,
    unitDisplay: unit,
  );
}

void main() {
  late _MockSource source;
  late _MockCreateActivity createActivity;
  late _MockCreateHealthRecord createHealthRecord;
  late _MockGetActivities getActivities;
  late FakeLocalStorage localStorage;
  late HealthSyncStore store;

  setUpAll(() {
    registerFallbackValue(
      ActivityUseCaseParams(customActivityId: '', subCategory: 8, status: ''),
    );
    registerFallbackValue(
      const CreateHealthRecordUseCaseParams(
        user: 0,
        activity: 0,
        source: '',
        value: 0,
        unit: '',
      ),
    );
    registerFallbackValue(ActivitiesQueryModel());
    registerFallbackValue(DateTime(2020));
  });

  setUp(() {
    source = _MockSource();
    createActivity = _MockCreateActivity();
    createHealthRecord = _MockCreateHealthRecord();
    getActivities = _MockGetActivities();
    localStorage = FakeLocalStorage();
    store = HealthSyncStore(
      localStorage: localStorage,
      storageKey: LocalStorageKey.appleHealthSyncState,
    );

    when(() => source.source).thenReturn('apple_health');
    when(() => source.sourceName).thenReturn('Apple Health');
    when(() => source.subCategory).thenReturn(8);
    when(() => source.hasPermission()).thenAnswer((_) async => true);
    when(() => source.fetchRecords(
          start: any(named: 'start'),
          end: any(named: 'end'),
        )).thenAnswer((_) async => const <ActivityHealthRecord>[]);

    when(() => getActivities(any())).thenAnswer(
      (_) async => Result<Failure, ActivityListModel>.success(
        const ActivityListModel(count: 0, results: []),
      ),
    );
  });

  HealthBackendSyncService build() => HealthBackendSyncService(
        source: source,
        store: store,
        createActivityUseCase: createActivity,
        createHealthRecordUseCase: createHealthRecord,
        getActivitiesUseCase: getActivities,
        logger: _MockTalker(),
        clock: () => _now,
      );

  void stubActivitySuccess({int id = 412, int? user = 77}) {
    when(() => createActivity(any())).thenAnswer(
      (_) async => Result<Failure, ActivityResponseModel>.success(
        _activity(id: id, user: user),
      ),
    );
  }

  void stubRecordSuccess() {
    when(() => createHealthRecord(any())).thenAnswer(
      (_) async => Result<Failure, HealthRecordModel>.success(
        const HealthRecordModel(
          user: 77,
          activity: 412,
          source: 'apple_health',
          value: 1,
          unit: 'steps',
        ),
      ),
    );
  }

  void stubRecords() {
    when(() => source.fetchRecords(
          start: any(named: 'start'),
          end: any(named: 'end'),
        )).thenAnswer((_) async => [
          _record(type: 'STEPS', value: 100),
          _record(type: 'HEART_RATE', value: 70, minute: 6),
        ]);
  }

  group('троттлинг', () {
    test('свежий синк не ходит в сеть', () async {
      await store.saveLastSyncAt(_now.subtract(const Duration(minutes: 5)));

      final result = await build().sync();

      expect(result.status, HealthSyncStatus.throttled);
      verifyNever(() => source.hasPermission());
      verifyNever(() => createActivity(any()));
    });

    test('force обходит троттлинг', () async {
      await store.saveLastSyncAt(_now.subtract(const Duration(minutes: 5)));
      stubRecords();
      stubActivitySuccess();
      stubRecordSuccess();

      final result = await build().sync(force: true);

      expect(result.status, HealthSyncStatus.completed);
      verify(() => createActivity(any())).called(1);
    });

    test('после истечения окна синк идёт сам', () async {
      await store.saveLastSyncAt(_now.subtract(const Duration(minutes: 20)));
      stubRecords();
      stubActivitySuccess();
      stubRecordSuccess();

      final result = await build().sync();

      expect(result.status, HealthSyncStatus.completed);
    });
  });

  test('без разрешения ничего не отправляется', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
    when(() => source.hasPermission()).thenAnswer((_) async => false);

    final result = await build().sync(force: true);

    expect(result.status, HealthSyncStatus.noPermission);
    verifyNever(() => source.fetchRecords(
          start: any(named: 'start'),
          end: any(named: 'end'),
        ));
  });

  test('одна активность на час, к ней несколько измерений', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
    stubRecords();
    stubActivitySuccess();
    stubRecordSuccess();

    final result = await build().sync(force: true);

    expect(result.status, HealthSyncStatus.completed);
    expect(result.createdActivities, 1);
    expect(result.createdRecords, 2);

    final captured = verify(() => createActivity(captureAny())).captured;
    expect(captured, hasLength(1));
    final params = captured.single as ActivityUseCaseParams;
    expect(params.customActivityId, _hourKey);
    expect(params.subCategory, 8);
    expect(params.source, 'apple_health');
    expect(params.status, 'completed');

    final units = verify(() => createHealthRecord(captureAny()))
        .captured
        .cast<CreateHealthRecordUseCaseParams>()
        .map((p) => p.unit)
        .toList();
    expect(units, ['steps', 'bpm']);

    final entry = store.entryFor(_hourKey)!;
    expect(entry.activityId, 412);
    expect(entry.userId, 77);
    expect(entry.sentMetrics, {'steps', 'heart_rate'});
  });

  test('повторный заход по уже отправленному бакету не шлёт ничего', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
    stubRecords();
    stubActivitySuccess();
    stubRecordSuccess();

    await build().sync(force: true);
    clearInteractions(createActivity);
    clearInteractions(createHealthRecord);

    final result = await build().sync(force: true);

    expect(result.status, HealthSyncStatus.completed);
    verifyNever(() => createActivity(any()));
    verifyNever(() => createHealthRecord(any()));
  });

  test('падение второго измерения не создаёт активность повторно', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
    stubRecords();
    stubActivitySuccess();

    // Первое измерение проходит, второе падает.
    var call = 0;
    when(() => createHealthRecord(any())).thenAnswer((_) async {
      call++;
      if (call == 1) {
        return Result<Failure, HealthRecordModel>.success(
          const HealthRecordModel(
            user: 77,
            activity: 412,
            source: 'apple_health',
            value: 1,
            unit: 'steps',
          ),
        );
      }
      return const Result<Failure, HealthRecordModel>.failure(
        NoConnectionFailure(),
      );
    });

    final first = await build().sync(force: true);

    expect(first.status, HealthSyncStatus.partial);
    expect(first.createdRecords, 1);
    expect(store.entryFor(_hourKey)!.sentMetrics, {'steps'});

    // Ретрай: активность уже есть в сторе — второй раз её создавать нельзя,
    // иначе бэкенд получит дубль (или отвергнет ключ).
    clearInteractions(createActivity);
    clearInteractions(createHealthRecord);
    stubRecordSuccess();

    final second = await build().sync(force: true);

    expect(second.status, HealthSyncStatus.completed);
    verifyNever(() => createActivity(any()));

    final retried = verify(() => createHealthRecord(captureAny()))
        .captured
        .cast<CreateHealthRecordUseCaseParams>();
    expect(retried, hasLength(1));
    expect(retried.single.unit, 'bpm');
    expect(retried.single.activity, 412);
    expect(retried.single.user, 77);
    expect(store.entryFor(_hourKey)!.sentMetrics, {'steps', 'heart_rate'});
  });

  test('активность без user пропускается — health-запись не создать', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
    stubRecords();
    stubActivitySuccess(user: null);
    stubRecordSuccess();

    final result = await build().sync(force: true);

    expect(result.status, HealthSyncStatus.partial);
    verifyNever(() => createHealthRecord(any()));
    expect(store.entryFor(_hourKey), isNull);
  });

  group('засев стора с бэкенда', () {
    test('на первом синке подтягивает уже залитое и шлёт только недостающее',
        () async {
      // lastSyncAt == null — переустановка приложения. На бэкенде час уже есть
      // со шагами, но без пульса.
      stubRecords();
      stubRecordSuccess();
      when(() => getActivities(any())).thenAnswer(
        (_) async => Result<Failure, ActivityListModel>.success(
          ActivityListModel(
            count: 1,
            results: [
              _activity(
                id: 999,
                user: 55,
                customActivityId: _hourKey,
                healthRecords: [_remoteRecord('steps')],
              ),
            ],
          ),
        ),
      );

      final result = await build().sync(force: true);

      expect(result.status, HealthSyncStatus.completed);
      // Ключ уникален на бэкенде — повторное создание упало бы.
      verifyNever(() => createActivity(any()));

      final sent = verify(() => createHealthRecord(captureAny()))
          .captured
          .cast<CreateHealthRecordUseCaseParams>();
      expect(sent, hasLength(1));
      expect(sent.single.unit, 'bpm');
      expect(sent.single.activity, 999);
      expect(sent.single.user, 55);
    });

    test('чужие ключи в засев не попадают', () async {
      stubRecords();
      stubActivitySuccess();
      stubRecordSuccess();
      when(() => getActivities(any())).thenAnswer(
        (_) async => Result<Failure, ActivityListModel>.success(
          ActivityListModel(
            count: 1,
            results: [
              _activity(customActivityId: 'google_fit:h:2026-08-02T09'),
            ],
          ),
        ),
      );

      await build().sync(force: true);

      expect(store.entryFor('google_fit:h:2026-08-02T09'), isNull);
      verify(() => createActivity(any())).called(1);
    });

    test('ошибка уникальности ключа запускает пересборку стора', () async {
      await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
      stubRecords();
      when(() => createActivity(any())).thenAnswer(
        (_) async => const Result<Failure, ActivityResponseModel>.failure(
          ServerFailure(statusCode: 400),
        ),
      );

      final result = await build().sync(force: true);

      expect(result.status, HealthSyncStatus.partial);
      // Стор рассинхронился — тянем состояние с сервера, а не долбимся
      // созданием активности, которое будет падать всегда.
      verify(() => getActivities(any())).called(1);
    });

    test('обычная ошибка создания пересборку не запускает', () async {
      await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
      stubRecords();
      when(() => createActivity(any())).thenAnswer(
        (_) async => const Result<Failure, ActivityResponseModel>.failure(
          NoConnectionFailure(),
        ),
      );

      final result = await build().sync(force: true);

      expect(result.status, HealthSyncStatus.partial);
      verifyNever(() => getActivities(any()));
    });
  });

  test('исключение мимо fold не рвёт прогон', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
    stubRecords();
    // UseCase.convertError перебрасывает не-Failure наружу — как голый
    // Exception('No data found') из репозитория активностей.
    when(() => createActivity(any())).thenThrow(Exception('No data found'));

    final result = await build().sync(force: true);

    expect(result.status, HealthSyncStatus.partial);
    expect(result.failedBuckets, 1);
  });

  test('параллельные вызовы дают один прогон', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));
    stubRecords();
    stubActivitySuccess();
    stubRecordSuccess();

    final service = build();
    final results = await Future.wait(
        [service.sync(force: true), service.sync(force: true)]);

    expect(results.first.status, HealthSyncStatus.completed);
    verify(() => createActivity(any())).called(1);
  });

  group('только сегодняшние данные', () {
    test('давний синк не открывает окно в прошлые дни', () async {
      await store.saveLastSyncAt(DateTime(2026, 7, 15, 10));

      await build().sync(force: true);

      verify(() => source.fetchRecords(
            start: DateTime(2026, 8, 2),
            end: _now,
          )).called(1);
    });

    test('свежий синк читает с перехлёстом от прошлого', () async {
      await store.saveLastSyncAt(DateTime(2026, 8, 2, 9));

      await build().sync(force: true);

      verify(() => source.fetchRecords(
            start: DateTime(2026, 8, 2, 7),
            end: _now,
          )).called(1);
    });

    test('вчерашняя запись, пересекающая окно, не отправляется', () async {
      await store.saveLastSyncAt(DateTime(2026, 8, 2, 9));
      when(() => source.fetchRecords(
            start: any(named: 'start'),
            end: any(named: 'end'),
          )).thenAnswer((_) async => [
            ActivityHealthRecord(
              id: '',
              type: 'STEPS',
              value: NumericHealthValue(numericValue: 300),
              unit: '',
              startTime: DateTime(2026, 8, 1, 23, 10),
              endTime: DateTime(2026, 8, 2, 0, 20),
            ),
          ]);

      final result = await build().sync(force: true);

      expect(result.status, HealthSyncStatus.completed);
      verifyNever(() => createActivity(any()));
    });
  });

  test('пустая выборка просто двигает отметку времени', () async {
    await store.saveLastSyncAt(_now.subtract(const Duration(hours: 1)));

    final result = await build().sync(force: true);

    expect(result.status, HealthSyncStatus.completed);
    expect(store.lastSyncAt, _now);
    verifyNever(() => createActivity(any()));
  });
}
