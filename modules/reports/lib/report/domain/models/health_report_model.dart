import 'package:reports/reports.dart';

/// Блок «Health».
///
/// [overallHealthPercentage] бэкенд пока всегда отдаёт `null` — фича не
/// реализована. Поле заведено, чтобы, когда она появится, менять только маппер,
/// а не тянуть новый срез через все слои.
class HealthReportModel {
  const HealthReportModel({
    required this.history,
    this.overallHealthPercentage,
    this.steps,
    this.caloriesToday,
  });

  final double? overallHealthPercentage;
  final List<HealthHistoryPointModel> history;

  /// Шаги **за сегодня**, как и калории. `int`: считать полшага не приходится.
  final int? steps;

  /// Калории именно за **сегодня** (локальный день пользователя), а не за
  /// выбранный период — так отдаёт бэкенд.
  final double? caloriesToday;
}
