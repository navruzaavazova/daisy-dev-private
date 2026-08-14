import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/data/data_source/dashboard_remote_data_source.dart';
import 'package:family_relationships/family/data/repository/dashboard_repository_impl.dart';
import 'package:family_relationships/family/domain/use_case/get_dashboard_use_case.dart';
import 'package:flutter/foundation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

/// Метрики категорий для дашбордов: работа, семья, финансы, отдых.
///
/// Вынесено из `HomeScreen`, чтобы старый экран и новый цветочный дашборд
/// считали проценты одним кодом. Контроллер намеренно не знает про
/// [BuildContext]: всё, что здесь есть, тянется через GetIt, а bloc-события
/// (профиль, category stats, summary) остаются на экранах — они однострочные и
/// завязаны на контекст.
///
/// Промахи загрузки проглатываются: плитка остаётся на последних известных
/// значениях, а не обнуляется — так вело себя и исходное состояние экрана.
class DashboardMetricsController extends ChangeNotifier {
  int _workDone = 0;
  int _workPending = 0;
  int _workTotal = 0;

  double _familyPercent = 0;
  double _familyTarget = 0;
  int _familyMeetups = 0;

  double _financePercent = 0;
  int _financeGoalCount = 0;
  double _financeLeft = 0;

  double _relaxPercent = 0;
  int _relaxGoalMinutes = 0;
  int _relaxLeftMinutes = 0;

  bool _disposed = false;

  int get workDone => _workDone;

  int get workPending => _workPending;

  int get workTotal => _workTotal;

  double get workDonePercent => _workTotal > 0 ? (_workDone / _workTotal) * 100 : 0;

  double get familyPercent => _familyPercent;

  double get familyTarget => _familyTarget;

  int get familyMeetups => _familyMeetups;

  /// Прогресс накоплений считается на клиенте: фид category-stats
  /// задачеобразный (completed/total) и финансовой записи не содержит, так что
  /// плитка иначе всегда показывала бы 0%.
  double get financePercent => _financePercent;

  int get financeGoalCount => _financeGoalCount;

  double get financeLeft => _financeLeft;

  /// Прогресс отдыха считается против недельной цели `overall`. Как и у
  /// финансов, category-stats тут не годится: он считает завершённые
  /// активности, а отдых живёт в своём `/relaxation/dashboard/` и меряется
  /// временем, а не штуками. `relaxGoalMinutes == 0` — цели нет, плитка
  /// остаётся на Start.
  double get relaxPercent => _relaxPercent;

  int get relaxGoalMinutes => _relaxGoalMinutes;

  int get relaxLeftMinutes => _relaxLeftMinutes;

  /// Понедельник–воскресенье текущей недели.
  static ({DateTime start, DateTime end}) get thisWeek {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = today.subtract(Duration(days: now.weekday - 1));
    final sunday = DateTime(monday.year, monday.month, monday.day + 6, 23, 59, 59);
    return (start: monday, end: sunday);
  }

  /// Ищет категорию в фиде category-stats по ключевым словам в названии.
  /// Бэк отдаёт человекочитаемые имена, стабильного идентификатора там нет.
  static CategoryStatsResponseModel? statFor(
    List<CategoryStatsResponseModel> stats,
    List<String> keywords,
  ) {
    for (final stat in stats) {
      final name = stat.categoryName.toLowerCase();
      if (keywords.any(name.contains)) return stat;
    }
    return null;
  }

  static double percentFor(CategoryStatsResponseModel? stat) {
    final total = stat?.total ?? 0;
    if (total <= 0 || stat == null) return 0;
    return (stat.completed / total) * 100;
  }

  static double _toDouble(Object? value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Future<void> loadAll() {
    return Future.wait([
      loadWorkTaskStats(),
      loadFamilyDashboard(),
      loadFamilyMeetups(),
      loadFinanceProgress(),
      loadRelaxProgress(),
    ]);
  }

  Future<void> loadWorkTaskStats() async {
    final week = thisWeek;
    final result = await GetIt.I<TaskStatsUseCase>()(
      StatsQueryUseCaseParams(startTime: week.start, endTime: week.end),
    );
    result.fold(
      onFailure: (_) {},
      onSuccess: (stats) {
        var done = 0;
        var pending = 0;
        var total = 0;
        for (final stat in stats ?? const <TaskStatsModel>[]) {
          done += stat.completed;
          pending += stat.notCompleted;
          total += stat.total;
        }
        _workDone = done;
        _workPending = pending;
        _workTotal = total;
        _notify();
      },
    );
  }

  Future<void> loadFamilyDashboard() async {
    final week = thisWeek;
    // Стек собирается инлайном: DI семейного модуля регистрирует без guard'а и
    // конфликтовал бы со скоупом своего экрана.
    final useCase = GetDashboardUseCase(
      repository: DashboardRepositoryImpl(
        remoteDataSource: DashboardRemoteDataSource(apiService: GetIt.I<ApiService>()),
      ),
    );
    final result = await useCase(DashboardParams(startTime: week.start, endTime: week.end));
    result.fold(
      onFailure: (_) {},
      onSuccess: (data) {
        var target = 0.0;
        var actual = 0.0;
        for (final activity in data.activity) {
          target += activity.target;
          actual += activity.actual;
        }
        _familyTarget = target;
        _familyPercent = target > 0 ? ((actual / target) * 100).clamp(0, 100).toDouble() : 0;
        _notify();
      },
    );
  }

  Future<void> loadFamilyMeetups() async {
    final result = await GetIt.I<GetEventsListUseCase>()(
      EventQueryUseCaseParams(category: '3', ordering: '-start_time', pageSize: 50, page: 1),
    );
    result.fold(
      onFailure: (_) {},
      onSuccess: (data) {
        final now = DateTime.now();
        _familyMeetups = data.results.where((event) {
          final start = event.startTime;
          if (start == null || start.isBefore(now)) return false;
          return !_hiddenMeetupStatuses.contains(event.status?.toLowerCase());
        }).length;
        _notify();
      },
    );
  }

  Future<void> loadFinanceProgress() async {
    try {
      final response = await GetIt.I<ApiService>().get<Map<String, dynamic>>(
        Endpoints.financeGoals,
        params: const {'is_active': true, 'page': 1, 'page_size': 50},
        parser: ObjectParser<Map<String, dynamic>>((json) => json),
      );
      final data = response['data'] as Map<String, dynamic>? ?? const {};
      final results = (data['results'] as List?) ?? const [];
      var saved = 0.0;
      var target = 0.0;
      for (final goal in results.whereType<Map<String, dynamic>>()) {
        saved += _toDouble(goal['current_amount']);
        target += _toDouble(goal['target_amount']);
      }
      _financeGoalCount = results.length;
      _financePercent = target > 0 ? ((saved / target) * 100).clamp(0, 100).toDouble() : 0;
      _financeLeft = (target - saved).clamp(0, double.infinity).toDouble();
      _notify();
    } catch (_) {
      // Оставляем плитку на последних известных значениях.
    }
  }

  Future<void> loadRelaxProgress() async {
    // Инлайн по той же причине, что и семейный дашборд: RelaxationDiModule
    // регистрирует без guard'а и конфликтовал бы со скоупом экрана Relaxation.
    final useCase = GetRelaxationDashboardUseCase(
      repository: RelaxationRepositoryImpl(
        remoteDataSource: RelaxationRemoteDataSource(apiService: GetIt.I<ApiService>()),
      ),
    );
    final result = await useCase(RelaxationDashboardQueryModel());
    result.fold(
      onFailure: (_) {},
      onSuccess: (dashboard) {
        final goal = dashboard.week.goalOf(RelaxationGoalKind.overall);
        if (goal == null) {
          _relaxGoalMinutes = 0;
          _relaxPercent = 0;
          _relaxLeftMinutes = 0;
          _notify();
          return;
        }
        _relaxGoalMinutes = goal.targetMinutes;
        // Бэк не ограничивает прогресс сотней — индикатору выше 100 нечего рисовать.
        _relaxPercent = goal.progressPercentage.clamp(0, 100).toDouble();
        _relaxLeftMinutes = (goal.targetMinutes - goal.actualMinutes).clamp(0, goal.targetMinutes);
        _notify();
      },
    );
  }

  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }
}

const _hiddenMeetupStatuses = {'completed', 'deleted', 'cancelled'};
