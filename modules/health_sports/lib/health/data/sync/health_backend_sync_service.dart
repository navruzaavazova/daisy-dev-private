import 'package:actions/actions.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';
import 'package:talker/talker.dart';

enum HealthSyncStatus {
  /// Троттлинг: с прошлого синка прошло слишком мало времени.
  throttled,

  /// Нет доступа к HealthKit / Health Connect.
  noPermission,

  /// Всё, что нашлось, уехало на бэкенд.
  completed,

  /// Часть бакетов не отправилась — доедут следующим синком.
  partial,
}

class HealthSyncResult {
  const HealthSyncResult({
    required this.status,
    this.createdActivities = 0,
    this.createdRecords = 0,
    this.failedBuckets = 0,
  });

  final HealthSyncStatus status;
  final int createdActivities;
  final int createdRecords;
  final int failedBuckets;
}

/// Заливает нативные health-данные (Apple Health / Google Fit) в бэкенд.
///
/// Порядок записи на бэкенде двухшаговый и обратного пути нет:
/// `POST /activities/` отдаёт `id` и `user`, после чего к активности
/// привязываются health-записи через `POST /health/records/`. Обновить
/// значение записи нельзя — бэкенд не отдаёт её `id`. Поэтому отправляем
/// только иммутабельные интервалы (см. [HealthBucketBuilder]), а от повторов
/// защищаемся на двух уровнях: локальный стор экономит запросы, уникальность
/// `custom_activity_id` на сервере гарантирует отсутствие дублей.
class HealthBackendSyncService {
  HealthBackendSyncService({
    required HealthSyncSource source,
    required HealthSyncStore store,
    required CreateActivityUseCase createActivityUseCase,
    required CreateHealthRecordUseCase createHealthRecordUseCase,
    required GetActivitiesUseCase getActivitiesUseCase,
    required Talker logger,
    DateTime Function()? clock,
  })  : _source = source,
        _store = store,
        _createActivityUseCase = createActivityUseCase,
        _createHealthRecordUseCase = createHealthRecordUseCase,
        _getActivitiesUseCase = getActivitiesUseCase,
        _logger = logger,
        _clock = clock ?? DateTime.now;

  final HealthSyncSource _source;
  final HealthSyncStore _store;
  final CreateActivityUseCase _createActivityUseCase;
  final CreateHealthRecordUseCase _createHealthRecordUseCase;
  final GetActivitiesUseCase _getActivitiesUseCase;
  final Talker _logger;

  /// Источник «сейчас». Подменяется в тестах: поведение на границе часа и
  /// троттлинг иначе пришлось бы проверять на настоящих часах.
  final DateTime Function() _clock;

  /// Фоновый синк не должен дёргать бэкенд на каждый заход на экран.
  static const _throttle = Duration(minutes: 15);

  /// SDK доливает сэмплы задним числом, поэтому окно начинается чуть раньше
  /// прошлого синка. Дедуп по ключу делает перехлёст безвредным.
  static const _lateArrivalOverlap = Duration(hours: 2);

  /// Потолок на прогон: защита от разовой лавины запросов. Окно — только
  /// текущие сутки, так что упираться в него не должны.
  static const _maxBucketsPerRun = 50;

  /// Категория «здоровье» на бэкенде — ей помечены все импортированные
  /// активности.
  static const _healthCategory = 2;

  /// Одной страницы хватает: окно засева — текущие сутки.
  static const _reseedPageSize = 200;

  /// Guard от параллельных прогонов. Статический и с ключом по источнику,
  /// потому что сервис регистрируется как factory — экземпляр у блока и у
  /// дашборда разный, а гонять синк дважды одновременно нельзя.
  static final Map<String, Future<HealthSyncResult>> _inFlight = {};

  Future<HealthSyncResult> sync({bool force = false}) {
    final running = _inFlight[_source.source];
    if (running != null) return running;

    // Тело блоком, а не стрелкой: `Map.remove` возвращает удалённое значение —
    // то есть сам этот future, — и whenComplete стал бы ждать его завершения,
    // то есть себя. Дедлок навсегда.
    final future = _run(force: force).whenComplete(() {
      _inFlight.remove(_source.source);
    });
    _inFlight[_source.source] = future;
    return future;
  }

  Future<HealthSyncResult> _run({required bool force}) async {
    final now = _clock();
    final lastSyncAt = _store.lastSyncAt;

    if (!force &&
        lastSyncAt != null &&
        now.difference(lastSyncAt) < _throttle) {
      return const HealthSyncResult(status: HealthSyncStatus.throttled);
    }

    if (!await _source.hasPermission()) {
      return const HealthSyncResult(status: HealthSyncStatus.noPermission);
    }

    final startOfToday = DateTime(now.year, now.month, now.day);

    // Стор пуст — приложение переустановили или это первый запуск. Вычитываем
    // с бэкенда, что уже залито, иначе упрёмся в уникальность ключа.
    if (lastSyncAt == null) {
      await _reseedFromBackend(from: startOfToday, to: now);
    }

    // На бэкенд уходят только сегодняшние данные — догонять пропущенные дни
    // не нужно. Без этой границы после недели без захода на экран окно
    // открылось бы от прошлого синка, и на сервер уехали бы старые часы.
    final overlapStart = lastSyncAt?.subtract(_lateArrivalOverlap);
    final from = overlapStart == null || overlapStart.isBefore(startOfToday)
        ? startOfToday
        : overlapStart;

    final List<ActivityHealthRecord> records;
    try {
      records = await _source.fetchRecords(start: from, end: now);
    } catch (e, st) {
      _logger.handle(e, st, '[${_source.source}] health data fetch failed');
      return const HealthSyncResult(status: HealthSyncStatus.partial);
    }

    final builder = HealthBucketBuilder(
      source: _source.source,
      sourceName: _source.sourceName,
    );
    // Окно режет выборку не до конца: Health Connect отдаёт и записи, лишь
    // пересекающие его (сон с 23:00 вчера), — их бакет лёг бы во вчерашний час.
    final pending = builder
        .build(records: records, now: now)
        .where((bucket) => !bucket.startTime.isBefore(startOfToday))
        .where(_hasUnsentMeasurements)
        .toList();

    if (pending.isEmpty) {
      await _store.saveLastSyncAt(now);
      return const HealthSyncResult(status: HealthSyncStatus.completed);
    }

    var truncated = false;
    var batch = pending;
    if (batch.length > _maxBucketsPerRun) {
      _logger.info(
        '[${_source.source}] ${batch.length} buckets pending, sending '
        '$_maxBucketsPerRun this run — the rest follows next sync',
      );
      batch = batch.sublist(0, _maxBucketsPerRun);
      truncated = true;
    }

    var createdActivities = 0;
    var createdRecords = 0;
    var failedBuckets = 0;
    var needsReseed = false;

    for (final bucket in batch) {
      final outcome = await _sendBucket(bucket, now: now);
      createdActivities += outcome.createdActivity ? 1 : 0;
      createdRecords += outcome.createdRecords;
      if (outcome.failed) failedBuckets++;
      if (outcome.duplicateKey) needsReseed = true;
    }

    // Бэкенд отверг ключ как уже существующий: активность там есть, а стор о
    // ней не знает. Это рассинхрон, а не сбой — подтягиваем состояние, чтобы
    // следующий прогон дослал недостающие измерения вместо новых попыток
    // создать активность, которые будут падать всегда.
    if (needsReseed) {
      await _reseedFromBackend(from: startOfToday, to: now);
    }

    await _store.saveLastSyncAt(now);

    return HealthSyncResult(
      status: failedBuckets > 0 || truncated
          ? HealthSyncStatus.partial
          : HealthSyncStatus.completed,
      createdActivities: createdActivities,
      createdRecords: createdRecords,
      failedBuckets: failedBuckets,
    );
  }

  bool _hasUnsentMeasurements(HealthSyncBucket bucket) {
    final entry = _store.entryFor(bucket.key);
    if (entry == null) return true;
    return bucket.measurements
        .any((m) => !entry.sentMetrics.contains(m.metric.id));
  }

  Future<_BucketOutcome> _sendBucket(
    HealthSyncBucket bucket, {
    required DateTime now,
  }) async {
    var entry = _store.entryFor(bucket.key);
    var createdActivity = false;

    if (entry == null) {
      final created = await _createActivity(bucket);
      if (created.duplicateKey) {
        return const _BucketOutcome(failed: true, duplicateKey: true);
      }
      final activity = created.activity;
      final userId = activity?.user;
      if (activity == null || userId == null) {
        // Без владельца health-запись не создать. Активность (если она всё же
        // создалась) подхватится засевом — второй раз мы её не создадим,
        // ключ уникален.
        if (activity != null) {
          _logger.warning(
            '[${_source.source}] activity ${activity.id} has no user, '
            'skipping ${bucket.key}',
          );
        }
        return const _BucketOutcome(failed: true);
      }

      await _store.saveActivity(
        bucket.key,
        activityId: activity.id,
        userId: userId,
        now: now,
      );
      entry = _store.entryFor(bucket.key);
      createdActivity = true;
    }

    if (entry == null) return const _BucketOutcome(failed: true);

    var createdRecords = 0;
    var failed = false;

    for (final measurement in bucket.measurements) {
      if (entry.sentMetrics.contains(measurement.metric.id)) continue;

      final ok = await _createHealthRecord(
        measurement,
        activityId: entry.activityId,
        userId: entry.userId,
      );
      if (!ok) {
        failed = true;
        continue;
      }
      await _store.markMeasurementSent(
        bucket.key,
        measurement.metric.id,
        now: now,
      );
      createdRecords++;
    }

    return _BucketOutcome(
      createdActivity: createdActivity,
      createdRecords: createdRecords,
      failed: failed,
    );
  }

  Future<_ActivityCreation> _createActivity(HealthSyncBucket bucket) async {
    try {
      final result = await _createActivityUseCase(
        ActivityUseCaseParams(
          customActivityId: bucket.key,
          title: bucket.title,
          startTime: bucket.startTime,
          endTime: bucket.endTime,
          subCategory: _source.subCategory,
          source: _source.source,
          status: 'completed',
        ),
      );

      return result.fold(
        onFailure: (failure) {
          final duplicate = _isDuplicateKey(failure);
          if (!duplicate) {
            _logger.warning(
              '[${_source.source}] create activity failed for ${bucket.key}: '
              '${failure.message}',
            );
          }
          return _ActivityCreation(duplicateKey: duplicate);
        },
        onSuccess: (activity) => _ActivityCreation(activity: activity),
      );
    } catch (e, st) {
      // UseCase.convertError перебрасывает всё, что не Failure, мимо fold —
      // например голый Exception('No data found') из репозитория активностей.
      // Без этого catch одна такая ошибка обрывала бы весь прогон.
      _logger.handle(e, st, '[${_source.source}] create activity threw');
      return const _ActivityCreation();
    }
  }

  Future<bool> _createHealthRecord(
    HealthMeasurement measurement, {
    required int activityId,
    required int userId,
  }) async {
    try {
      final result = await _createHealthRecordUseCase(
        CreateHealthRecordUseCaseParams(
          user: userId,
          activity: activityId,
          source: _source.source,
          value: measurement.value,
          unit: measurement.unit,
        ),
      );
      return result.fold(
        onFailure: (failure) {
          _logger.warning(
            '[${_source.source}] create health record failed for activity '
            '$activityId (${measurement.metric.id}): ${failure.message}',
          );
          return false;
        },
        onSuccess: (_) => true,
      );
    } catch (e, st) {
      _logger.handle(e, st, '[${_source.source}] create health record threw');
      return false;
    }
  }

  /// Восстанавливает локальный стор из того, что уже лежит на бэкенде.
  ///
  /// Метрика опознаётся по `unit` вложенных health-записей: их `id` бэкенд не
  /// отдаёт, а unit в пределах бакета уникален (см. [HealthMetric]).
  Future<void> _reseedFromBackend({
    required DateTime from,
    required DateTime to,
  }) async {
    try {
      final result = await _getActivitiesUseCase(
        ActivitiesQueryModel(
          category: _healthCategory,
          startDateFrom: from,
          endToDate: to,
          pageSize: _reseedPageSize,
          includeHealthRecords: true,
        ),
      );

      final entries = result.fold<Map<String, HealthSyncEntry>>(
        onFailure: (failure) {
          _logger.warning(
            '[${_source.source}] sync store reseed failed: ${failure.message}',
          );
          return const {};
        },
        onSuccess: (list) {
          final now = _clock();
          final entries = <String, HealthSyncEntry>{};
          for (final activity in list.results) {
            final key = activity.customActivityId;
            final userId = activity.user;
            if (key == null || userId == null) continue;
            // Чужой источник (другая платформа, ручной ввод) — не наш ключ.
            if (!key.startsWith('${_source.source}:')) continue;

            final units = (activity.healthRecords ?? const [])
                .map((record) => record.unit)
                .toSet();
            entries[key] = HealthSyncEntry(
              activityId: activity.id,
              userId: userId,
              sentMetrics: HealthMetric.values
                  .where((metric) => units.contains(metric.unit))
                  .map((metric) => metric.id)
                  .toSet(),
              updatedAt: now,
            );
          }
          return entries;
        },
      );

      await _store.mergeEntries(entries, now: _clock());
    } catch (e, st) {
      _logger.handle(e, st, '[${_source.source}] sync store reseed threw');
    }
  }

  /// Бэкенд отверг `custom_activity_id` как уже существующий.
  static bool _isDuplicateKey(Failure failure) {
    return failure is NetworkFailure &&
        (failure.statusCode == 400 || failure.statusCode == 409);
  }
}

class _ActivityCreation {
  const _ActivityCreation({this.activity, this.duplicateKey = false});

  final ActivityResponseModel? activity;
  final bool duplicateKey;
}

class _BucketOutcome {
  const _BucketOutcome({
    this.createdActivity = false,
    this.createdRecords = 0,
    this.failed = false,
    this.duplicateKey = false,
  });

  final bool createdActivity;
  final int createdRecords;
  final bool failed;
  final bool duplicateKey;
}
