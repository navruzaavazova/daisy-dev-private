import 'package:actions/actions.dart';
import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

class GoogleFitService {
  final Health _health = Health();

  Future<bool> requestPermissions() async {
    final types = _commonTypes;
    final permissions = types.map((e) => HealthDataAccess.READ).toList();

    // Google Fit тоже через этот метод работает
    return _health.requestAuthorization(types, permissions: permissions);
  }

  Future<List<ActivityHealthRecord>> fetchHealthData() async {
    final now = DateTime.now();
    final start = now.subtract(const Duration(days: 1));

    final data = await _health.getHealthDataFromTypes(
      startTime: start,
      endTime: now,
      types: _commonTypes,
    );

    return data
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

  List<HealthDataType> get _commonTypes => [
        HealthDataType.STEPS,
        HealthDataType.HEART_RATE,
        HealthDataType.WORKOUT,
      ];
}

class ImportGoogleFitService {
  final GoogleFitService _googleFitService;
  final CreateActivityUseCase _createActivityUseCase;
  final CreateHealthRecordUseCase _createHealthRecordUseCase;
  final GetActivitiesUseCase _getActivitiesUseCase;
  final GoogleFitPermissionStorage _permissionStorage;

  ImportGoogleFitService({
    required GoogleFitService googleFitService,
    required CreateActivityUseCase createActivityUseCase,
    required CreateHealthRecordUseCase createHealthRecordUseCase,
    required GetActivitiesUseCase getActivitiesUseCase,
    required GoogleFitPermissionStorage permissionStorage,
  })  : _googleFitService = googleFitService,
        _createActivityUseCase = createActivityUseCase,
        _createHealthRecordUseCase = createHealthRecordUseCase,
        _getActivitiesUseCase = getActivitiesUseCase,
        _permissionStorage = permissionStorage;

  Future<bool> requestPermission() async {
    final authorized = await _googleFitService.requestPermissions();
    await _permissionStorage.saveSyncEnabled(authorized);
    return authorized;
  }

  Future<void> import() async {
    final savedPermission = _permissionStorage.getSyncEnabled();
    bool authorized;

    if (savedPermission == null) {
      authorized = await requestPermission();
    } else if (savedPermission == false) {
      authorized = await _googleFitService.requestPermissions();
    } else {
      authorized = true;
    }

    if (!authorized) {
      print("❌ Нет разрешения Google Fit — импорт отменён.");
      return;
    }

    // ---------- 1. Получаем уже импортированные ----------
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);

    final existingResult = await _getActivitiesUseCase(
      ActivitiesQueryModel(
        category: 2,
        startDateFrom: startOfDay,
        endToDate: now,
      ),
    );

    final importedIds = existingResult.fold<Set<String>>(
      onFailure: (_) => <String>{},
      onSuccess: (s) =>
          s.results.map((e) => e.customActivityId).whereType<String>().toSet(),
    );

    // ---------- 2. Данные Google Fit ----------
    final healthData = await _googleFitService.fetchHealthData();

    print("📥 Google Fit записей: ${healthData.length}");

    // ---------- 3. Фильтр ----------
    final newItems = healthData.where((item) {
      final exists = importedIds.contains(item.id);
      if (exists) {
        print("⏭ Уже импортирован: ${item.id}");
      }
      return !exists;
    }).toList();

    print("✨ Новых записей: ${newItems.length}");

    // ---------- 4. Импорт ----------
    for (final item in newItems) {
      final value = toDoubleSafe(item.value);
      if (value == null) continue;

      final activityResult = await _createActivityUseCase(
        ActivityUseCaseParams(
          customActivityId: item.id,
          title: _normalizeTitle(item.type),
          startTime: item.startTime,
          endTime: item.endTime,
          subCategory: 7,
          source: 'google_fit',
          status: "completed",
        ),
      );

      await activityResult.fold(
        onFailure: (_) async {
          print("❌ Ошибка создания Activity");
        },
        onSuccess: (activity) async {
          await _createHealthRecordUseCase(
            CreateHealthRecordUseCaseParams(
              user: activity.user,
              activity: activity.id,
              source: "google_fit",
              value: value,
              unit: normalizeUnit(item.unit),
            ),
          );
        },
      );
    }

    print("✅ Google Fit импорт завершён");
  }

  // Helpers
  String _normalizeTitle(String raw) {
    switch (raw) {
      case "HEART_RATE":
        return "Heart Rate";
      case "STEPS":
        return "Steps";
      default:
        return raw.replaceAll("_", " ").toLowerCase();
    }
  }

  double? toDoubleSafe(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble();

    if (value is HealthValue) {
      final match =
          RegExp(r'[-+]?[0-9]*\.?[0-9]+').firstMatch(value.toString());
      if (match != null) {
        return double.tryParse(match.group(0)!);
      }
    }
    return null;
  }

  String normalizeUnit(String? raw) {
    if (raw == null) return "";
    final normalized = raw.toLowerCase().trim();

    if (normalized.contains('beat')) return 'bpm';
    if (normalized.contains('calorie')) return 'kcal';
    if (normalized.contains('meter')) return 'm';
    if (normalized.contains('minute')) return 'min';
    if (normalized.contains('hour')) return 'h';
    if (normalized.contains('count')) return 'count';
    if (normalized.contains('step')) return 'steps';

    return normalized;
  }
}
