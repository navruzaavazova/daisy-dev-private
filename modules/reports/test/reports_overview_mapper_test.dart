import 'package:flutter_test/flutter_test.dart';
import 'package:reports/reports.dart';

/// Полный ответ из документации бэкенда.
Map<String, dynamic> _fullPayload() => {
      'success': true,
      'message': 'Reports retrieved.',
      'data': {
        'period': 'weekly',
        'start_date': '2026-08-11',
        'end_date': '2026-08-17',
        'work': {
          'completion_percentage': 66.67,
          'planned_count': 3,
          'completed_count': 2,
        },
        'health': {
          'overall_health_percentage': null,
          'health_history': [
            {
              'date': '2026-08-15',
              'recovery_pct': 72.0,
              'sleep_efficiency_pct': 88.0,
              'body_battery_pct': null,
            },
            {
              'date': '2026-08-16',
              'recovery_pct': null,
              'sleep_efficiency_pct': null,
              'body_battery_pct': null,
            },
          ],
          'steps': 8432,
          'calories_today': 1450.0,
        },
        'relaxation': {
          'relaxation_percentage': 158.33,
          'productive_time_minutes': 30.0,
          'leisure_time_minutes': 94.0,
          'saved_hours': 2.5,
          'saved_hours_change_percentage': 15.0,
          'active_hours': 0.5,
          'daily_activities_minutes': 45.0,
          'hobbies_minutes': 54.0,
          'trend': [
            {
              'date': '2026-08-11',
              'total_seconds': 2700,
              'total_minutes': 45.0,
              'by_kind_seconds': {
                'active': 1800,
                'passive': 600,
                'hobby': 300,
              },
            },
          ],
        },
        'family_relationships': {
          'overall_family_relationships_percentage': 50,
          'recent_interaction': {
            'id': 42,
            'interaction_type': 'call',
            'interaction_type_display': 'Call',
            'title': 'Weekly call',
            'occurred_at': '2026-08-16T14:30:00Z',
            'person_id': 7,
            'person_display_name': 'Mom',
          },
          'groups': [
            {
              'id': 1,
              'name': 'Family',
              'icon': 'family',
              'color': '#BEC8F9',
              'interaction_score': 80,
              'last_contacted_at': '2026-08-16T14:30:00Z',
            },
          ],
        },
        'finance': {
          'total_target_amount': 16000.0,
          'total_current_amount': 3500.0,
          'overall_progress_percentage': 24.58,
          'accumulated_to_target_ratio': 21.88,
          'goals': [
            {
              'id': 11,
              'title': 'I want to buy new house.',
              'goal_type': 'saving',
              'target_amount': 12000.0,
              'current_amount': 2300.0,
              'progress_percentage': 19.17,
              'is_active': true,
              'target_date': '2026-08-04',
            },
            {
              'id': 10,
              'title': 'I want to buy laptop with 4000 price.',
              'goal_type': 'saving',
              'target_amount': 4000.0,
              'current_amount': 1200.0,
              'progress_percentage': 30.0,
              'is_active': true,
              'target_date': '2026-08-04',
            },
          ],
        },
      },
    };

/// Все опциональные поля пустые — случаи из таблицы «Обработка null» в
/// документации.
Map<String, dynamic> _emptyPayload() => {
      'success': true,
      'message': 'Reports retrieved.',
      'data': {
        'period': 'overall',
        'start_date': null,
        'end_date': null,
        'work': {
          'completion_percentage': 0,
          'planned_count': 0,
          'completed_count': 0,
        },
        'health': {
          'overall_health_percentage': null,
          'health_history': null,
          'steps': null,
          'calories_today': null,
        },
        'relaxation': {
          'relaxation_percentage': null,
          'productive_time_minutes': null,
          'leisure_time_minutes': null,
          'saved_hours': null,
          'saved_hours_change_percentage': null,
          'active_hours': null,
          'daily_activities_minutes': null,
          'hobbies_minutes': null,
          'trend': null,
        },
        'family_relationships': {
          'overall_family_relationships_percentage': null,
          'recent_interaction': null,
          'groups': <dynamic>[],
        },
        'finance': {
          'total_target_amount': null,
          'total_current_amount': null,
          'overall_progress_percentage': null,
          'accumulated_to_target_ratio': null,
          'goals': <dynamic>[],
        },
      },
    };

ReportsOverviewModel _parse(Map<String, dynamic> json) {
  return ReportsOverviewResponse.fromJson(json).data!.toEntity();
}

void main() {
  group('ReportsOverviewMapper: полный ответ', () {
    late ReportsOverviewModel report;

    setUp(() => report = _parse(_fullPayload()));

    test('период и границы разбираются в доменные типы', () {
      expect(report.period, ReportPeriod.weekly);
      expect(report.startDate, DateTime(2026, 8, 11));
      expect(report.endDate, DateTime(2026, 8, 17));
    });

    test('work приезжает как есть', () {
      expect(report.work.completionPercentage, 66.67);
      expect(report.work.plannedCount, 3);
      expect(report.work.completedCount, 2);
    });

    test('история здоровья сохраняет все дни с датой', () {
      // Пустой день домен не выбрасывает: факт «за 16-е метрик не собрали» —
      // это данные. Отсеивает такие точки уже график, см. [HealthChartData].
      expect(report.health.history, hasLength(2));
      expect(report.health.history.first.date, DateTime(2026, 8, 15));
      expect(report.health.history.last.value, isNull);

      expect(report.health.caloriesToday, 1450.0);
      expect(report.health.steps, 8432);
      // Общий процент здоровья бэкенд пока не считает.
      expect(report.health.overallHealthPercentage, isNull);
    });

    test('точка истории усредняет только непустые метрики', () {
      // (72 + 88) / 2 — body_battery_pct отсутствует и в среднее не входит.
      expect(report.health.history.first.value, 80.0);
    });

    test('relaxation разбирается вместе с трендом', () {
      final relaxation = report.relaxation;

      expect(relaxation.relaxationPercentage, 158.33);
      expect(relaxation.productiveTimeMinutes, 30.0);
      expect(relaxation.leisureTimeMinutes, 94.0);
      expect(relaxation.savedHours, 2.5);
      expect(relaxation.savedHoursChangePercentage, 15.0);
      expect(relaxation.activeHours, 0.5);
      expect(relaxation.dailyActivitiesMinutes, 45.0);
      expect(relaxation.hobbiesMinutes, 54.0);
      expect(relaxation.trend, hasLength(1));
      expect(relaxation.trend.single.byKindSeconds['active'], 1800);
    });

    test('family: группы и последнее взаимодействие', () {
      final family = report.family;

      expect(family.overallPercentage, 50);
      expect(family.groups, hasLength(1));
      expect(family.groups.single.name, 'Family');
      expect(family.groups.single.interactionScore, 80);
      expect(family.recentInteraction?.personDisplayName, 'Mom');
    });

    test('finance: суммы и цели', () {
      final finance = report.finance;

      expect(finance.totalTargetAmount, 16000.0);
      expect(finance.totalCurrentAmount, 3500.0);
      expect(finance.overallProgressPercentage, 24.58);
      // Бэкенд считает это отношение отдельно — оно не обязано совпадать с
      // общим прогрессом.
      expect(finance.accumulatedToTargetRatio, 21.88);
      expect(finance.goals, hasLength(2));

      final goal = finance.goals.first;
      expect(goal.id, 11);
      expect(goal.title, 'I want to buy new house.');
      expect(goal.goalType, 'saving');
      expect(goal.targetAmount, 12000.0);
      expect(goal.currentAmount, 2300.0);
      expect(goal.progressPercentage, 19.17);
      expect(goal.isActive, isTrue);
      // Срок цели — календарная дата, без времени и без сдвига в UTC.
      expect(goal.targetDate, DateTime(2026, 8, 4));
    });

    test('UTC-инстанты переводятся в локальное время', () {
      final occurredAt = report.family.recentInteraction!.occurredAt;

      expect(occurredAt.isUtc, isFalse);
      expect(
        occurredAt.toUtc(),
        DateTime.utc(2026, 8, 16, 14, 30),
      );
    });
  });

  group('ReportsOverviewMapper: пустой ответ', () {
    late ReportsOverviewModel report;

    setUp(() => report = _parse(_emptyPayload()));

    test('overall не имеет границ периода', () {
      expect(report.period, ReportPeriod.overall);
      expect(report.startDate, isNull);
      expect(report.endDate, isNull);
    });

    test('нет задач — нули, а не null', () {
      expect(report.work.completionPercentage, 0);
      expect(report.work.plannedCount, 0);
      expect(report.work.completedCount, 0);
    });

    test('пустые коллекции вместо null', () {
      expect(report.health.history, isEmpty);
      expect(report.relaxation.trend, isEmpty);
      expect(report.family.groups, isEmpty);
      expect(report.finance.goals, isEmpty);
    });

    test('отсутствующие метрики остаются null', () {
      expect(report.relaxation.relaxationPercentage, isNull);
      expect(report.relaxation.savedHoursChangePercentage, isNull);
      expect(report.family.overallPercentage, isNull);
      expect(report.family.recentInteraction, isNull);
      expect(report.health.steps, isNull);
      // Суммы именно null, а не нули: «целей нет» и «накоплено 0» — разное.
      expect(report.finance.totalTargetAmount, isNull);
      expect(report.finance.totalCurrentAmount, isNull);
    });
  });

  group('ReportsOverviewMapper: защита от кривых данных', () {
    test('неизвестный период схлопывается в overall', () {
      final payload = _emptyPayload();
      (payload['data'] as Map<String, dynamic>)['period'] = 'quarterly';

      expect(_parse(payload).period, ReportPeriod.overall);
    });

    test('секции целиком отсутствуют — модель всё равно собирается', () {
      final report = _parse({
        'success': true,
        'message': '',
        'data': <String, dynamic>{'period': 'monthly'},
      });

      expect(report.period, ReportPeriod.monthly);
      expect(report.work.plannedCount, 0);
      expect(report.health.history, isEmpty);
      expect(report.relaxation.savedHours, isNull);
      expect(report.family.groups, isEmpty);
      expect(report.finance.goals, isEmpty);
    });

    test('цель без названия не попадает в список', () {
      final payload = _fullPayload();
      final finance =
          (payload['data'] as Map<String, dynamic>)['finance'] as Map<String, dynamic>;
      finance['goals'] = [
        {'id': 1, 'title': null, 'target_amount': 100},
        {'id': 2, 'title': 'Laptop', 'target_amount': 4000},
      ];

      final goals = _parse(payload).finance.goals;

      expect(goals, hasLength(1));
      expect(goals.single.title, 'Laptop');
    });

    test('цель без is_active считается активной', () {
      final payload = _fullPayload();
      final finance =
          (payload['data'] as Map<String, dynamic>)['finance'] as Map<String, dynamic>;
      finance['goals'] = [
        {'id': 1, 'title': 'Laptop'},
      ];

      // Прятать цель из-за недосказанности бэкенда хуже, чем показать лишнюю.
      expect(_parse(payload).finance.goals.single.isActive, isTrue);
    });

    test('шаги приходят дробным числом', () {
      final payload = _fullPayload();
      final health =
          (payload['data'] as Map<String, dynamic>)['health'] as Map<String, dynamic>;
      health['steps'] = 8432.0;

      expect(_parse(payload).health.steps, 8432);
    });

    test('группа без имени не попадает в список', () {
      final payload = _fullPayload();
      final family = (payload['data'] as Map<String, dynamic>)
          ['family_relationships'] as Map<String, dynamic>;
      family['groups'] = [
        {'id': 1, 'name': null, 'interaction_score': 80},
        {'id': 2, 'name': 'Friends', 'interaction_score': 40},
      ];

      final groups = _parse(payload).family.groups;

      expect(groups, hasLength(1));
      expect(groups.single.name, 'Friends');
    });

    test('точка с битой датой не ломает историю', () {
      final payload = _fullPayload();
      final health = (payload['data'] as Map<String, dynamic>)['health']
          as Map<String, dynamic>;
      health['health_history'] = [
        {'date': '', 'recovery_pct': 50.0},
        {'date': '2026-08-15', 'recovery_pct': 60.0},
      ];

      final history = _parse(payload).health.history;

      expect(history, hasLength(1));
      expect(history.single.value, 60.0);
    });
  });
}
