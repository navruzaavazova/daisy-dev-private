import 'package:reports/reports.dart';

/// Всё содержимое экрана Reports за один период.
///
/// Один запрос отдаёт сразу четыре блока, поэтому и модель одна: разбивать её
/// по секциям смысла нет — они всегда приезжают и обновляются вместе.
class ReportsOverviewModel {
  const ReportsOverviewModel({
    required this.period,
    required this.work,
    required this.health,
    required this.relaxation,
    required this.family,
    required this.finance,
    this.startDate,
    this.endDate,
  });

  final ReportPeriod period;

  /// Границы периода в timezone пользователя. Для `overall` — `null`.
  final DateTime? startDate;
  final DateTime? endDate;

  final WorkReportModel work;
  final HealthReportModel health;
  final RelaxationReportModel relaxation;
  final FamilyRelationshipsModel family;
  final FinanceReportModel finance;
}
