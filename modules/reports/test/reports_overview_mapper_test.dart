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
          'drink_water': null,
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
          'drink_water': null,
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
      // Бэкенд эти две фичи пока не считает.
      expect(report.health.overallHealthPercentage, isNull);
      expect(report.health.drinkWater, isNull);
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
    });

    test('отсутствующие метрики остаются null', () {
      expect(report.relaxation.relaxationPercentage, isNull);
      expect(report.relaxation.savedHoursChangePercentage, isNull);
      expect(report.family.overallPercentage, isNull);
      expect(report.family.recentInteraction, isNull);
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
