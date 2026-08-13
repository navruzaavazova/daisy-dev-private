import 'package:reports/reports.dart';

/// Блок «Relaxation».
///
/// Бэкенд отдаёт числа, а не строки: форматирование времени («1 hr 34 min»)
/// целиком на клиенте — см. `OverviewFormatters`.
class RelaxationReportModel {
  const RelaxationReportModel({
    required this.trend,
    this.relaxationPercentage,
    this.productiveTimeMinutes,
    this.leisureTimeMinutes,
    this.savedHours,
    this.savedHoursChangePercentage,
    this.activeHours,
    this.dailyActivitiesMinutes,
    this.hobbiesMinutes,
  });

  /// Прогресс к цели отдыха. `null`, когда цели не заданы.
  final double? relaxationPercentage;

  /// Активный отдых (`kind: active`) в минутах.
  final double? productiveTimeMinutes;

  /// Пассивный отдых (`kind: passive`) в минутах.
  final double? leisureTimeMinutes;

  /// Разница с прошлым периодом в часах.
  final double? savedHours;

  /// Изменение в % против прошлого периода. `null`, когда сравнивать не с чем.
  final double? savedHoursChangePercentage;

  /// То же, что активный отдых, но в часах.
  final double? activeHours;

  /// Среднее время отдыха в день за период.
  final double? dailyActivitiesMinutes;

  /// Хобби (`kind: hobby`) в минутах.
  final double? hobbiesMinutes;

  final List<RelaxationTrendPointModel> trend;
}
