import 'package:reports/reports.dart';

/// DTO → domain для агрегата экрана Reports.
///
/// Общие правила разбора:
/// * числа с бэка приходят как `num` — вниз уходит `double`;
/// * даты парсятся мягко: битую строку получаем `null`, а не исключение;
/// * `work` дефолтится нулями (пустой период — это честный `0`), остальные
///   блоки сохраняют `null`, чтобы UI показал плейсхолдер, а не выдуманную
///   цифру.
extension ReportsOverviewMapper on ReportsOverviewDto {
  ReportsOverviewModel toEntity() {
    return ReportsOverviewModel(
      period: _periodFromSlug(period),
      startDate: _parseDate(startDate),
      endDate: _parseDate(endDate),
      work: work.toEntity(),
      health: health.toEntity(),
      relaxation: relaxation.toEntity(),
      family: familyRelationships.toEntity(),
      finance: finance.toEntity(),
    );
  }
}

extension WorkReportMapper on WorkReportDto? {
  WorkReportModel toEntity() {
    return WorkReportModel(
      completionPercentage: this?.completionPercentage?.toDouble() ?? 0,
      plannedCount: this?.plannedCount ?? 0,
      completedCount: this?.completedCount ?? 0,
    );
  }
}

extension HealthReportMapper on HealthReportDto? {
  HealthReportModel toEntity() {
    return HealthReportModel(
      overallHealthPercentage: this?.overallHealthPercentage?.toDouble(),
      // `toInt`, а не приведение: шаги приходят числом, но не обязательно
      // целым — `8432.0` в JSON так же валиден, как `8432`.
      steps: this?.steps?.toInt(),
      caloriesToday: this?.caloriesToday?.toDouble(),
      history: this
              ?.healthHistory
              // Точка без разобранной даты бесполезна: её некуда поставить на
              // оси и нечем подписать.
              ?.map((e) => e.toEntity())
              .whereType<HealthHistoryPointModel>()
              .toList() ??
          const [],
    );
  }
}

extension HealthHistoryPointMapper on HealthHistoryPointDto {
  HealthHistoryPointModel? toEntity() {
    final DateTime? parsedDate = _parseDate(date);
    if (parsedDate == null) return null;

    return HealthHistoryPointModel(
      date: parsedDate,
      recoveryPct: recoveryPct?.toDouble(),
      sleepEfficiencyPct: sleepEfficiencyPct?.toDouble(),
      bodyBatteryPct: bodyBatteryPct?.toDouble(),
    );
  }
}

extension RelaxationReportMapper on RelaxationReportDto? {
  RelaxationReportModel toEntity() {
    return RelaxationReportModel(
      relaxationPercentage: this?.relaxationPercentage?.toDouble(),
      productiveTimeMinutes: this?.productiveTimeMinutes?.toDouble(),
      leisureTimeMinutes: this?.leisureTimeMinutes?.toDouble(),
      savedHours: this?.savedHours?.toDouble(),
      savedHoursChangePercentage:
          this?.savedHoursChangePercentage?.toDouble(),
      activeHours: this?.activeHours?.toDouble(),
      dailyActivitiesMinutes: this?.dailyActivitiesMinutes?.toDouble(),
      hobbiesMinutes: this?.hobbiesMinutes?.toDouble(),
      trend: this
              ?.trend
              ?.map((e) => e.toEntity())
              .whereType<RelaxationTrendPointModel>()
              .toList() ??
          const [],
    );
  }
}

extension RelaxationTrendPointMapper on RelaxationTrendPointDto {
  RelaxationTrendPointModel? toEntity() {
    final DateTime? parsedDate = _parseDate(date);
    if (parsedDate == null) return null;

    return RelaxationTrendPointModel(
      date: parsedDate,
      totalSeconds: totalSeconds ?? 0,
      totalMinutes: totalMinutes?.toDouble() ?? 0,
      byKindSeconds: byKindSeconds ?? const {},
    );
  }
}

extension FamilyRelationshipsMapper on FamilyRelationshipsDto? {
  FamilyRelationshipsModel toEntity() {
    return FamilyRelationshipsModel(
      overallPercentage:
          this?.overallFamilyRelationshipsPercentage?.toDouble(),
      recentInteraction: this?.recentInteraction?.toEntity(),
      groups: this
              ?.groups
              ?.map((e) => e.toEntity())
              .whereType<FamilyGroupModel>()
              .toList() ??
          const [],
    );
  }
}

extension FamilyGroupMapper on FamilyGroupDto {
  /// `null`, когда у группы нет id или имени: рисовать безымянную плитку хуже,
  /// чем не рисовать её вовсе.
  FamilyGroupModel? toEntity() {
    final int? groupId = id;
    final String? groupName = name;
    if (groupId == null || groupName == null || groupName.isEmpty) return null;

    return FamilyGroupModel(
      id: groupId,
      name: groupName,
      icon: icon ?? '',
      color: color ?? '',
      interactionScore: interactionScore ?? 0,
      lastContactedAt: _parseDate(lastContactedAt)?.toLocal(),
    );
  }
}

extension RecentInteractionMapper on RecentInteractionDto {
  RecentInteractionModel? toEntity() {
    final DateTime? occurred = _parseDate(occurredAt);
    if (occurred == null) return null;

    return RecentInteractionModel(
      id: id ?? 0,
      interactionType: interactionType ?? '',
      interactionTypeDisplay: interactionTypeDisplay ?? '',
      title: title ?? '',
      occurredAt: occurred.toLocal(),
      personId: personId,
      personDisplayName: personDisplayName,
    );
  }
}

extension FinanceReportMapper on FinanceReportDto? {
  FinanceReportModel toEntity() {
    return FinanceReportModel(
      totalTargetAmount: this?.totalTargetAmount?.toDouble(),
      totalCurrentAmount: this?.totalCurrentAmount?.toDouble(),
      overallProgressPercentage: this?.overallProgressPercentage?.toDouble(),
      accumulatedToTargetRatio: this?.accumulatedToTargetRatio?.toDouble(),
      goals: this
              ?.goals
              ?.map((e) => e.toEntity())
              .whereType<FinanceGoalModel>()
              .toList() ??
          const [],
    );
  }
}

extension FinanceGoalMapper on FinanceGoalDto {
  /// `null`, когда у цели нет id или названия: безымянная строка в списке
  /// накоплений бесполезна — по ней ни перейти, ни понять, о чём она.
  FinanceGoalModel? toEntity() {
    final int? goalId = id;
    final String? goalTitle = title;
    if (goalId == null || goalTitle == null || goalTitle.isEmpty) return null;

    return FinanceGoalModel(
      id: goalId,
      title: goalTitle,
      goalType: goalType ?? '',
      targetAmount: targetAmount?.toDouble(),
      currentAmount: currentAmount?.toDouble(),
      progressPercentage: progressPercentage?.toDouble(),
      // Отсутствие флага трактуем как «цель активна»: скрывать цель из-за
      // недосказанности бэкенда хуже, чем показать лишнюю.
      isActive: isActive ?? true,
      targetDate: _parseDate(targetDate),
    );
  }
}

/// `null`, пустая строка и мусор — всё одинаково «даты нет».
DateTime? _parseDate(String? raw) {
  if (raw == null || raw.isEmpty) return null;

  return DateTime.tryParse(raw);
}

/// Период приходит эхом от бэкенда. Неизвестное значение схлопываем в
/// `overall` — это стартовый сегмент экрана.
ReportPeriod _periodFromSlug(String? slug) {
  return ReportPeriod.values.firstWhere(
    (period) => period.name == slug,
    orElse: () => ReportPeriod.overall,
  );
}
