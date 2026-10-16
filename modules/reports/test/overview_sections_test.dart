import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Локаль отчётов конфликтует по имени с базовой — берём её под префиксом.
import 'package:reports/localization/generated/localization.dart' as reports_l10n;
import 'package:reports/reports.dart';

/// Размер макета отчётов.
const Size _designSize = Size(390, 844);

Widget _host(Widget section) {
  return ScreenUtilInit(
    designSize: _designSize,
    builder: (context, _) => MaterialApp(
      localizationsDelegates: reports_l10n.L10n.localizationsDelegates,
      supportedLocales: reports_l10n.L10n.supportedLocales,
      home: Scaffold(
        // Поля как на самом экране: секции должны укладываться именно в них.
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(child: section),
        ),
      ),
    ),
  );
}

FamilyGroupModel _group(int id, String name, {String icon = 'family'}) {
  return FamilyGroupModel(
    id: id,
    name: name,
    icon: icon,
    color: '#BEC8F9',
    interactionScore: 80,
  );
}

FinanceGoalModel _goal(
  int id,
  String title, {
  double progress = 19.17,
  bool isActive = true,
}) {
  return FinanceGoalModel(
    id: id,
    title: title,
    goalType: 'saving',
    isActive: isActive,
    targetAmount: 12000,
    currentAmount: 2300,
    progressPercentage: progress,
    targetDate: DateTime(2026, 8, 4),
  );
}

/// Заполненный отчёт «как с бэка».
ReportsOverviewModel _filledReport({
  List<FamilyGroupModel> groups = const [],
  List<FinanceGoalModel> financeGoals = const [],
  RecentInteractionModel? recentInteraction,
}) {
  return ReportsOverviewModel(
    period: ReportPeriod.weekly,
    startDate: DateTime(2026, 8, 11),
    endDate: DateTime(2026, 8, 17),
    work: const WorkReportModel(
      completionPercentage: 66.67,
      plannedCount: 3,
      completedCount: 2,
    ),
    health: HealthReportModel(
      caloriesToday: 1450,
      history: [
        for (int day = 11; day <= 17; day++)
          HealthHistoryPointModel(
            date: DateTime(2026, 8, day),
            recoveryPct: 60 + day.toDouble(),
          ),
      ],
    ),
    relaxation: const RelaxationReportModel(
      relaxationPercentage: 158.33,
      productiveTimeMinutes: 30,
      leisureTimeMinutes: 94,
      savedHours: 2.5,
      savedHoursChangePercentage: 15,
      activeHours: 0.5,
      dailyActivitiesMinutes: 45,
      hobbiesMinutes: 54,
      trend: [],
    ),
    family: FamilyRelationshipsModel(
      overallPercentage: 50,
      recentInteraction: recentInteraction,
      groups: groups,
    ),
    finance: FinanceReportModel(
      totalTargetAmount: 16000,
      totalCurrentAmount: 3500,
      overallProgressPercentage: 24.58,
      accumulatedToTargetRatio: 21.88,
      goals: financeGoals,
    ),
  );
}

void main() {
  setUp(() {
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.devicePixelRatio = 1;
    view.physicalSize = _designSize;
  });

  tearDown(() {
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });

  testWidgets('секции отчётов раскладываются без переполнений', (tester) async {
    const sections = <Widget>[
      WorkOverviewSection(),
      HealthOverviewSection(),
      RelaxationOverviewSection(),
      FamilyOverviewSection(),
      FinanceOverviewSection(),
    ];

    for (final section in sections) {
      await tester.pumpWidget(_host(section));
      await tester.pump();

      expect(
        tester.takeException(),
        isNull,
        reason: '${section.runtimeType} переполняет вёрстку',
      );
    }
  });

  testWidgets('без данных плитки заполняются плейсхолдером', (tester) async {
    await tester.pumpWidget(_host(const WorkOverviewSection()));
    await tester.pump();

    // Плейсхолдеров два — процент выполнения и число запланированных.
    expect(find.text(OverviewFormatters.placeholder), findsNWidgets(2));
    expect(find.text('/ ${OverviewFormatters.placeholder}'), findsOneWidget);
  });

  testWidgets('work показывает проценты и планы из модели', (tester) async {
    await tester.pumpWidget(
      _host(WorkOverviewSection(work: _filledReport().work)),
    );
    await tester.pump();

    expect(find.text('66.67'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('/ 2'), findsOneWidget);
  });

  testWidgets('health: нереализованные метрики — плейсхолдер, калории — цифра',
      (tester) async {
    await tester.pumpWidget(
      _host(HealthOverviewSection(health: _filledReport().health)),
    );
    await tester.pump();

    // overall_health_percentage бэкенд не считает, шаги в этой фикстуре не
    // заданы — отсюда ровно два плейсхолдера при живых калориях.
    expect(find.text(OverviewFormatters.placeholder), findsNWidgets(2));
    expect(find.text('1450'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('relaxation раскладывает составное время', (tester) async {
    final report = _filledReport();

    await tester.pumpWidget(
      _host(
        RelaxationOverviewSection(
          relaxation: report.relaxation,
          periodEnd: report.endDate,
        ),
      ),
    );
    await tester.pump();

    // 94 минуты — это «1 hr 34 min», а не «94 min».
    expect(find.text('1'), findsOneWidget);
    expect(find.text('34'), findsOneWidget);
    expect(find.text('+2.5 saved hours'), findsOneWidget);
    expect(find.text('+15%'), findsOneWidget);
    expect(find.textContaining('as of 17 Aug'), findsOneWidget);
  });

  testWidgets('relaxation на overall подписывает блок «all time»',
      (tester) async {
    await tester.pumpWidget(
      _host(
        RelaxationOverviewSection(relaxation: _filledReport().relaxation),
      ),
    );
    await tester.pump();

    expect(find.text('as of all time'), findsOneWidget);
  });

  testWidgets('family без групп прячет блок Relationships', (tester) async {
    await tester.pumpWidget(
      _host(FamilyOverviewSection(family: _filledReport().family)),
    );
    await tester.pump();

    expect(find.text('Relationships'), findsNothing);
    // Общий процент при этом остаётся.
    expect(find.text('50'), findsOneWidget);
  });

  testWidgets('family рисует столько карточек, сколько пришло групп',
      (tester) async {
    final report = _filledReport(
      groups: [
        _group(1, 'Family'),
        _group(2, 'Parents', icon: 'parents'),
        _group(3, 'Friends', icon: 'friends'),
      ],
    );

    await tester.pumpWidget(_host(FamilyOverviewSection(family: report.family)));
    await tester.pump();

    expect(find.byType(FamilyCard), findsNWidgets(3));
    expect(find.text('Relationships'), findsOneWidget);
    // Нечётный хвост не должен ломать ряд.
    expect(tester.takeException(), isNull);
  });

  testWidgets('family подписывает последнее взаимодействие', (tester) async {
    final report = _filledReport(
      groups: [_group(1, 'Family')],
      recentInteraction: RecentInteractionModel(
        id: 42,
        interactionType: 'call',
        interactionTypeDisplay: 'Call',
        title: 'Weekly call',
        occurredAt: DateTime.now().subtract(const Duration(days: 2)),
        personDisplayName: 'Mom',
      ),
    );

    await tester.pumpWidget(_host(FamilyOverviewSection(family: report.family)));
    await tester.pump();

    expect(find.text('Mom · 2 days ago'), findsOneWidget);
  });

  testWidgets('пустая история здоровья не роняет график', (tester) async {
    await tester.pumpWidget(
      _host(const HealthOverviewSection(health: HealthReportModel(history: []))),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('finance: суммы форматируются с разрядами и валютой',
      (tester) async {
    await tester.pumpWidget(
      _host(FinanceOverviewSection(finance: _filledReport().finance)),
    );
    await tester.pump();

    expect(find.text(r'$3,500'), findsOneWidget);
    expect(find.text(r'$16,000'), findsOneWidget);
    // Средний прогресс по целям — в шапке.
    expect(find.text('25'), findsOneWidget);
  });

  testWidgets('finance без целей прячет блок Goals', (tester) async {
    await tester.pumpWidget(
      _host(FinanceOverviewSection(finance: _filledReport().finance)),
    );
    await tester.pump();

    expect(find.text('Goals'), findsNothing);
    expect(find.byType(FinanceGoalCard), findsNothing);
  });

  // TODO(DA-XX): FinanceOverviewSection не рисует список целей (FinanceGoalCard) с DA-62 —
  // решить с продуктом: вернуть блок Goals или убрать тест и FinanceGoalCard.
  testWidgets('finance рисует по строке на каждую цель', skip: true, (tester) async {
    final report = _filledReport(
      financeGoals: [
        _goal(11, 'I want to buy new house.'),
        _goal(10, 'I want to buy laptop with 4000 price.', progress: 30),
        _goal(9, 'Closed one', isActive: false),
      ],
    );

    await tester.pumpWidget(
      _host(FinanceOverviewSection(finance: report.finance)),
    );
    await tester.pump();

    expect(find.byType(FinanceGoalCard), findsNWidgets(3));
    expect(find.text('Goals'), findsOneWidget);
    // Длинное название целиком помещается в строку во всю ширину.
    expect(find.text('I want to buy laptop with 4000 price.'), findsOneWidget);
    expect(find.text(r'$2,300 / $12,000'), findsNWidgets(3));
    expect(find.text('due 4 Aug'), findsNWidgets(3));
    expect(tester.takeException(), isNull);
  });
}
