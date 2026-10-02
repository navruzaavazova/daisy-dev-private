import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:reports/reports.dart';

ReportsOverviewModel _report({required int goalsCount}) {
  return ReportsOverviewModel(
    period: ReportPeriod.monthly,
    startDate: DateTime(2026, 9),
    endDate: DateTime(2026, 9, 30),
    work: const WorkReportModel(
      completionPercentage: 66.67,
      plannedCount: 3,
      completedCount: 2,
    ),
    health: const HealthReportModel(history: [], steps: 8432, caloriesToday: 512.4),
    relaxation: const RelaxationReportModel(
      trend: [],
      relaxationPercentage: 40,
      productiveTimeMinutes: 94,
      savedHours: 2.5,
      savedHoursChangePercentage: -12,
    ),
    family: FamilyRelationshipsModel(
      groups: [
        FamilyGroupModel(
          id: 1,
          // Кириллица — ради неё в PDF встроен Geist вместо Helvetica.
          name: 'Семья',
          icon: 'family',
          color: '#00FF00',
          interactionScore: 80,
          lastContactedAt: DateTime(2026, 9, 28),
        ),
      ],
      recentInteraction: RecentInteractionModel(
        id: 1,
        interactionType: 'call',
        interactionTypeDisplay: 'Call',
        title: 'Звонок маме',
        occurredAt: DateTime(2026, 9, 29),
        personDisplayName: 'Мама',
      ),
    ),
    finance: FinanceReportModel(
      totalTargetAmount: 5000,
      totalCurrentAmount: 1200,
      overallProgressPercentage: 24,
      goals: [
        for (var i = 0; i < goalsCount; i++)
          FinanceGoalModel(
            id: i,
            title: 'Цель $i',
            goalType: 'saving',
            isActive: true,
            targetAmount: 1000,
            currentAmount: 100.0 * i,
            progressPercentage: 10.0 * i,
          ),
      ],
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const builder = ReportPdfBuilder();
  final locale = L10nEn();

  test('собирает валидный PDF с кириллицей', () async {
    final bytes = await builder.build(_report(goalsCount: 2), locale);

    expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
    expect(bytes.length, greaterThan(1000));
  });

  test('пустые списки и отсутствующие значения не роняют сборку', () async {
    const empty = ReportsOverviewModel(
      period: ReportPeriod.overall,
      work: WorkReportModel(completionPercentage: 0, plannedCount: 0, completedCount: 0),
      health: HealthReportModel(history: []),
      relaxation: RelaxationReportModel(trend: []),
      family: FamilyRelationshipsModel(groups: []),
      finance: FinanceReportModel(goals: []),
    );

    final bytes = await builder.build(empty, locale);

    expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
  });

  test('длинный список целей переносится на следующие страницы', () async {
    // Одна колонка на секцию тут упала бы с TooManyPagesException.
    final bytes = await builder.build(_report(goalsCount: 120), locale);

    expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
  });

  test('имя файла: период и дата', () {
    final name = ReportPdfBuilder.fileName(_report(goalsCount: 0));

    expect(name, matches(RegExp(r'^daisy-report-monthly-\d{4}-\d{2}-\d{2}\.pdf$')));
  });
}
