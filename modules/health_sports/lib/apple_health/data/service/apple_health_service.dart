import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';
import 'package:talker/talker.dart';

class AppleHealthService {
  AppleHealthService({required Talker logger}) : _logger = logger;

  final Talker _logger;
  final Health _health = Health();

  Future<bool> hasPermissions() async {
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();
    return await _health.hasPermissions(types, permissions: permissions) ==
        true;
  }

  Future<bool> requestPermissions() async {
    final types = _importTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();
    return _health.requestAuthorization(types, permissions: permissions);
  }

  /// Состояния «спит» на iOS: asleepUnspecified и стадии core / deep / REM
  /// (core плагин отдаёт как SLEEP_LIGHT). «В кровати» и «бодрствует» — не
  /// сон: iPhone без часов пишет только «в кровати» по расписанию сна, и
  /// считать его сном значит показывать ночь, которую никто не измерял.
  static const _asleepTypes = <HealthDataType>[
    HealthDataType.SLEEP_ASLEEP,
    HealthDataType.SLEEP_LIGHT,
    HealthDataType.SLEEP_DEEP,
    HealthDataType.SLEEP_REM,
  ];

  /// Ночь начинается накануне вечером: окно с полуночи отрезало бы всё, что
  /// до 00:00, и ночь с 23:00 до 07:00 показалась бы семью часами.
  static const _nightStartHour = 18;

  /// Без границ отдаёт последние сутки. Синк с бэкендом передаёт своё окно —
  /// от прошлой успешной отправки, чтобы не перечитывать уже залитое.
  Future<List<ActivityHealthRecord>> fetchHealthData({
    DateTime? startTime,
    DateTime? endTime,
  }) async {
    final end = endTime ?? DateTime.now();
    final start = startTime ?? end.subtract(const Duration(days: 1));
    final dayStart = _dayStart(start);
    final sleep = await _readSleep(from: _nightStart(dayStart), to: end);

    return [
      ...await _readPrimary(_withoutSleep(_importTypes), from: start, to: end),
      // Сон часы досинкивают утром, задним числом: окно «от прошлого синка»
      // его бы потеряло. Отдаём всё с начала дня — уже отправленные часы
      // отсечёт стор синка. Режем по часам: бакеты относят запись к часу её
      // начала целиком.
      for (final night in sleep)
        ...splitByHour(night)
            .where((piece) => !piece.start.isBefore(dayStart))
            .map(_asleepRecord),
    ];
  }

  Future<HealthDashboardMetrics> fetchDashboardMetrics() async {
    final today = _startOfToday();
    final now = DateTime.now();
    final sleep = await _readSleep(from: _nightStart(today), to: now);

    return HealthDashboardMetrics.fromRecords(
      sourceName: 'Apple Health',
      records: [
        ...await _readPrimary(
          _withoutSleep(_dashboardTypes),
          from: today,
          to: now,
        ),
        ...sleep.map(_asleepRecord),
      ],
    );
  }

  /// Сон за окно: отрезки одного источника, склеенные в сплошные куски.
  ///
  /// Источник один на весь сон, а не на каждую стадию: иначе core мог бы
  /// приехать от часов, а deep — от приложения-будильника. Склейка нужна,
  /// потому что стадии идут встык (core → deep → core), а «сон без стадий» от
  /// того же источника может их перекрывать.
  Future<List<TimeInterval>> _readSleep({
    required DateTime from,
    required DateTime to,
  }) async {
    final points = <HealthDataPoint>[];
    for (final type in _asleepTypes) {
      try {
        points.addAll(
          await _health.getHealthDataFromTypes(
            startTime: from,
            endTime: to,
            types: [type],
          ),
        );
      } catch (e, st) {
        _logger.handle(e, st, '[apple_health] read ${type.name} failed');
      }
    }

    final sourceId = pickPrimarySourceId(points);
    _logSources(HealthDataType.SLEEP_ASLEEP, points, sourceId);
    return mergeTimeIntervals(
      points
          .where((p) => p.sourceId == sourceId)
          .map((p) => (start: p.dateFrom, end: p.dateTo)),
    );
  }

  /// Склеенный отрезок сна в виде записи, которую понимают дашборд и
  /// [HealthBucketBuilder]: оба считают сон по `SLEEP_ASLEEP` длительностью.
  ActivityHealthRecord _asleepRecord(TimeInterval interval) {
    return ActivityHealthRecord(
      id: '',
      type: HealthDataType.SLEEP_ASLEEP.name,
      value: NumericHealthValue(
        numericValue: interval.end.difference(interval.start).inMinutes,
      ),
      unit: HealthDataUnit.MINUTE.name,
      startTime: interval.start,
      endTime: interval.end,
    );
  }

  /// Сон читается отдельно, см. [_readSleep].
  static List<HealthDataType> _withoutSleep(List<HealthDataType> types) =>
      types.where((t) => !t.name.startsWith('SLEEP_')).toList();

  /// Сэмплы ровно одного источника на каждый тип, см. [pickPrimarySourceId].
  ///
  /// Источник выбирается по данным за весь день начала окна, а не по самому
  /// окну: синк читает последние пару часов, и если часы за них ещё не
  /// досинкались, он выбрал бы iPhone, а дашборд за тот же день — Garmin.
  /// На бэкенд и на экран уехали бы разные цифры.
  Future<List<ActivityHealthRecord>> _readPrimary(
    List<HealthDataType> types, {
    required DateTime from,
    required DateTime to,
  }) async {
    final dayStart = _dayStart(from);
    final data = <HealthDataPoint>[];
    for (final type in types) {
      // Общие списки типов содержат и Health Connect-only (SLEEP_SESSION,
      // TOTAL_CALORIES_BURNED) — на iOS плагин на них только бросает.
      if (!_health.isDataTypeAvailable(type)) continue;
      // Читаем по одному типу ради изоляции: отозванный тип роняет только
      // себя. Заодно источник выбирается для каждого типа свой.
      try {
        final items = await _health.getHealthDataFromTypes(
          startTime: dayStart,
          endTime: to,
          types: [type],
        );
        final sourceId = pickPrimarySourceId(items);
        _logSources(type, items, sourceId);
        data.addAll(
          items.where(
            (p) => p.sourceId == sourceId && !p.dateFrom.isBefore(from),
          ),
        );
      } catch (e, st) {
        _logger.handle(e, st, '[apple_health] read ${type.name} failed');
      }
    }
    return _toRecords(data);
  }

  /// Разбивка сэмплов по источникам и кого выбрали. Закрывает главный вопрос
  /// при расхождении с часами или «Здоровьем»: кто ещё пишет этот тип.
  void _logSources(
    HealthDataType type,
    List<HealthDataPoint> points,
    String? pickedId,
  ) {
    if (points.isEmpty) return;
    final bySource = <String, ({String name, int n, double sum})>{};
    for (final point in points) {
      final current =
          bySource[point.sourceId] ?? (name: point.sourceName, n: 0, sum: 0.0);
      bySource[point.sourceId] = (
        name: current.name,
        n: current.n + 1,
        sum: current.sum + (readNumericHealthValue(point.value) ?? 0),
      );
    }
    final sources = bySource.entries
        .map((e) => '${e.key == pickedId ? '* ' : ''}${e.value.name} '
            '(${e.key}): n=${e.value.n} sum=${e.value.sum.toStringAsFixed(1)}')
        .join(', ');
    _logger.debug('[apple_health] ${type.name} — $sources');
  }

  List<ActivityHealthRecord> _toRecords(List<HealthDataPoint> points) {
    return points
        .map(
          (e) => ActivityHealthRecord(
            id: e.uuid,
            type: e.typeString,
            value: e.value,
            unit: e.unitString,
            startTime: e.dateFrom,
            endTime: e.dateTo,
          ),
        )
        .toList();
  }

  DateTime _startOfToday() => _dayStart(DateTime.now());

  static DateTime _dayStart(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  /// Вечер накануне [dayStart], см. [_nightStartHour].
  static DateTime _nightStart(DateTime dayStart) => DateTime(
        dayStart.year,
        dayStart.month,
        dayStart.day - 1,
        _nightStartHour,
      );

  List<HealthDataType> get _importTypes => [
        HealthDataType.STEPS,
        HealthDataType.HEART_RATE,
        HealthDataType.WORKOUT,
        HealthDataType.SLEEP_IN_BED,
        HealthDataType.SLEEP_ASLEEP,
        HealthDataType.SLEEP_AWAKE,
        HealthDataType.SLEEP_DEEP,
        HealthDataType.SLEEP_LIGHT,
        HealthDataType.SLEEP_REM,
        HealthDataType.SLEEP_SESSION,
        HealthDataType.SLEEP_AWAKE_IN_BED,
        HealthDataType.SLEEP_UNKNOWN,
        HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        HealthDataType.RESPIRATORY_RATE,
        HealthDataType.TOTAL_CALORIES_BURNED,
        HealthDataType.ACTIVE_ENERGY_BURNED,
        HealthDataType.WALKING_SPEED,
        HealthDataType.DISTANCE_WALKING_RUNNING,
        HealthDataType.APPLE_MOVE_TIME,
        HealthDataType.APPLE_STAND_TIME,
      ];

  List<HealthDataType> get _dashboardTypes => [
        HealthDataType.STEPS,
        HealthDataType.HEART_RATE,
        HealthDataType.WORKOUT,
        HealthDataType.SLEEP_IN_BED,
        HealthDataType.SLEEP_ASLEEP,
        HealthDataType.SLEEP_AWAKE,
        HealthDataType.SLEEP_DEEP,
        HealthDataType.SLEEP_LIGHT,
        HealthDataType.SLEEP_REM,
        HealthDataType.SLEEP_SESSION,
        HealthDataType.SLEEP_AWAKE_IN_BED,
        HealthDataType.SLEEP_UNKNOWN,
        HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        HealthDataType.RESPIRATORY_RATE,
        HealthDataType.TOTAL_CALORIES_BURNED,
        HealthDataType.ACTIVE_ENERGY_BURNED,
        HealthDataType.WALKING_SPEED,
        HealthDataType.DISTANCE_WALKING_RUNNING,
        HealthDataType.APPLE_MOVE_TIME,
        HealthDataType.APPLE_STAND_TIME,
      ];
}

/// Источник Apple Health для общего движка синка.
class AppleHealthSyncSource implements HealthSyncSource {
  const AppleHealthSyncSource({
    required AppleHealthService service,
    required HealthPermissionStorage permissionStorage,
  })  : _service = service,
        _permissionStorage = permissionStorage;

  final AppleHealthService _service;
  final HealthPermissionStorage _permissionStorage;

  @override
  String get source => 'apple_health';

  @override
  String get sourceName => 'Apple Health';

  @override
  int get subCategory => 8;

  /// iOS не отдаёт реальный read-статус: `hasPermissions` для чтения всегда
  /// возвращает null/false. Ориентируемся на флаг, выставленный в явном
  /// connect-флоу, — так же, как это делает [HealthDashboardService].
  @override
  Future<bool> hasPermission() async => _permissionStorage.getSyncEnabled();

  @override
  Future<List<ActivityHealthRecord>> fetchRecords({
    required DateTime start,
    required DateTime end,
  }) {
    return _service.fetchHealthData(startTime: start, endTime: end);
  }
}

class ImportAppleHealthService {
  ImportAppleHealthService({
    required AppleHealthService appleHealthService,
    required HealthPermissionStorage permissionStorage,
    required HealthBackendSyncService syncService,
  })  : _appleHealthService = appleHealthService,
        _permissionStorage = permissionStorage,
        _syncService = syncService;

  final AppleHealthService _appleHealthService;
  final HealthPermissionStorage _permissionStorage;
  final HealthBackendSyncService _syncService;

  Future<bool> requestPermission() async {
    final authorized = await _appleHealthService.requestPermissions();
    await _permissionStorage.saveSyncEnabled(authorized);
    return authorized;
  }

  /// [force] обходит троттлинг: ручной тап по кнопке импорта должен сработать
  /// сразу, фоновый заход на экран — нет.
  Future<HealthSyncResult> import({bool force = true}) {
    return _syncService.sync(force: force);
  }
}
