import 'package:flutter_test/flutter_test.dart';
// Локаль отчётов конфликтует по имени с базовой — берём её под префиксом.
import 'package:reports/localization/generated/localization_en.dart'
    as reports_l10n;
import 'package:reports/reports.dart';

void main() {
  final locale = reports_l10n.L10nEn();

  group('number', () {
    test('null заполняется плейсхолдером', () {
      expect(OverviewFormatters.number(null), OverviewFormatters.placeholder);
      // Плейсхолдер по решению команды — ноль, а не прочерк.
      expect(OverviewFormatters.placeholder, '0');
    });

    test('проценты выполнения — с двумя знаками', () {
      expect(OverviewFormatters.number(66.666, decimals: 2), '66.67');
      expect(OverviewFormatters.number(0, decimals: 2), '0.00');
    });

    test('счётчики — целыми', () {
      expect(OverviewFormatters.number(1450.0), '1450');
      expect(OverviewFormatters.number(3), '3');
    });
  });

  group('compactNumber', () {
    test('целое остаётся без дробного хвоста', () {
      expect(OverviewFormatters.compactNumber(2.0), '2');
      expect(OverviewFormatters.compactNumber(120), '120');
    });

    test('дробное сохраняет знак после запятой', () {
      expect(OverviewFormatters.compactNumber(28.5), '28.5');
    });

    test('null заполняется плейсхолдером', () {
      expect(
        OverviewFormatters.compactNumber(null),
        OverviewFormatters.placeholder,
      );
    });
  });

  group('signed', () {
    test('положительная дельта получает плюс', () {
      expect(OverviewFormatters.signed(2.5), '+2.5');
      expect(OverviewFormatters.signed(25), '+25');
    });

    test('отрицательная и нулевая — без плюса', () {
      expect(OverviewFormatters.signed(-3), '-3');
      expect(OverviewFormatters.signed(0), '0');
    });

    test('null заполняется плейсхолдером', () {
      expect(OverviewFormatters.signed(null), OverviewFormatters.placeholder);
    });
  });

  group('durationsFromMinutes', () {
    String render(List<RelaxDuration> durations) => durations
        .map((duration) => '${duration.value} ${duration.unit}')
        .join(' ');

    test('меньше часа — одно слагаемое', () {
      expect(
        render(OverviewFormatters.durationsFromMinutes(28.5, locale)),
        '28.5 min',
      );
    });

    test('больше часа — часы и минуты по отдельности', () {
      expect(
        render(OverviewFormatters.durationsFromMinutes(94, locale)),
        '1 hr 34 min',
      );
    });

    test('ровный час не теряет нулевые минуты', () {
      expect(
        render(OverviewFormatters.durationsFromMinutes(120, locale)),
        '2 hr 0 min',
      );
    });

    test('ноль минут не превращается в «0 hr»', () {
      expect(
        render(OverviewFormatters.durationsFromMinutes(0, locale)),
        '0 min',
      );
    });

    test('null отдаёт плейсхолдер, а не пустую плитку', () {
      expect(
        render(OverviewFormatters.durationsFromMinutes(null, locale)),
        '${OverviewFormatters.placeholder} min',
      );
    });
  });

  group('relativeTime', () {
    test('только что', () {
      expect(
        OverviewFormatters.relativeTime(DateTime.now(), locale),
        'just now',
      );
    });

    test('минуты и часы', () {
      final now = DateTime.now();

      expect(
        OverviewFormatters.relativeTime(
          now.subtract(const Duration(minutes: 5)),
          locale,
        ),
        '5 mins ago',
      );
      expect(
        OverviewFormatters.relativeTime(
          now.subtract(const Duration(hours: 1)),
          locale,
        ),
        '1 hr ago',
      );
    });

    test('дни — с правильным числом', () {
      final now = DateTime.now();

      expect(
        OverviewFormatters.relativeTime(
          now.subtract(const Duration(days: 1)),
          locale,
        ),
        '1 day ago',
      );
      expect(
        OverviewFormatters.relativeTime(
          now.subtract(const Duration(days: 2)),
          locale,
        ),
        '2 days ago',
      );
    });
  });
}
