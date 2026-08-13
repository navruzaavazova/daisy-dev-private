import 'package:reports/reports.dart';

/// Блок «Health».
///
/// [overallHealthPercentage] и [drinkWater] бэкенд пока всегда отдаёт `null` —
/// фичи не реализованы. Поля заведены, чтобы, когда они появятся, менять только
/// маппер, а не тянуть новый срез через все слои.
class HealthReportModel {
  const HealthReportModel({
    required this.history,
    this.overallHealthPercentage,
    this.drinkWater,
    this.caloriesToday,
  });

  final double? overallHealthPercentage;
  final List<HealthHistoryPointModel> history;
  final double? drinkWater;

  /// Калории именно за **сегодня** (локальный день пользователя), а не за
  /// выбранный период — так отдаёт бэкенд.
  final double? caloriesToday;
}
