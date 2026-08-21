import 'package:intl/intl.dart';
import 'package:reports/reports.dart';

/// Форматирование цифр отчёта под макет.
///
/// Бэкенд отдаёт голые числа (минуты, часы, проценты) и явно оставляет
/// форматирование клиенту, поэтому вся сборка строк — здесь, а не в виджетах.
abstract final class OverviewFormatters {
  /// Чем заполняем плитку, когда значения нет.
  ///
  /// Ноль по решению команды: продукту важнее ровная сетка цифр, чем различие
  /// «данных нет» и «данные нулевые». Цена — на экране их не отличить, поэтому
  /// менять это стоит только здесь, а не по месту в секциях.
  static const String placeholder = '0';

  /// Число под плитку: `null` → [placeholder].
  static String number(num? value, {int decimals = 0}) {
    if (value == null) return placeholder;

    return value.toStringAsFixed(decimals);
  }

  /// То же, но без хвоста `.0` у целых: `2.5` → `2.5`, `2.0` → `2`.
  static String compactNumber(num? value, {int maxDecimals = 1}) {
    if (value == null) return placeholder;

    return _trimTrailingZeros(value.toStringAsFixed(maxDecimals));
  }

  /// Сумма с разделителем разрядов и валютой: `3500` → `$3,500`.
  ///
  /// Символ валюты параметром и с дефолтом: в ответе `finance` валюты нет, и
  /// когда она там появится (или приедет из профиля), менять придётся только
  /// вызовы, а не форматтер.
  ///
  /// Дробную часть отбрасываем — в отчёте важен порядок суммы, а не центы.
  static String money(num? value, {String symbol = r'$'}) {
    if (value == null) return placeholder;

    return NumberFormat.currency(symbol: symbol, decimalDigits: 0)
        .format(value);
  }

  /// Дельта со знаком: `+25`, `-3`. Ноль остаётся без плюса.
  static String signed(num? value, {int maxDecimals = 1}) {
    if (value == null) return placeholder;

    final String text = compactNumber(value, maxDecimals: maxDecimals);

    return value > 0 ? '+$text' : text;
  }

  /// Минуты → составная длительность для [RelaxTimeCard].
  ///
  /// `94.0` → `1 hr 34 min`, `28.5` → `28.5 min`. Часы отделяем только когда
  /// они есть: `[0 hr, 28 min]` в макете выглядит как баг.
  static List<RelaxDuration> durationsFromMinutes(
    double? minutes,
    L10n locale,
  ) {
    if (minutes == null) {
      return [RelaxDuration(placeholder, locale.unitMin)];
    }

    final int hours = minutes ~/ 60;
    final double restMinutes = minutes - hours * 60;

    if (hours == 0) {
      return [
        RelaxDuration(compactNumber(restMinutes), locale.unitMin),
      ];
    }

    return [
      RelaxDuration('$hours', locale.unitHourShort),
      RelaxDuration(compactNumber(restMinutes), locale.unitMin),
    ];
  }

  /// «2 days ago» для подписи последнего взаимодействия.
  ///
  /// Дата обязательна: [placeholder] здесь не подходит по смыслу, а
  /// взаимодействия без времени и не бывает — маппер такие отбрасывает.
  static String relativeTime(DateTime moment, L10n locale) {
    final Duration elapsed = DateTime.now().difference(moment);

    if (elapsed.inMinutes < 1) return locale.justNow;
    if (elapsed.inHours < 1) return locale.minutesAgo(elapsed.inMinutes);
    if (elapsed.inDays < 1) return locale.hoursAgo(elapsed.inHours);

    return locale.daysAgo(elapsed.inDays);
  }

  static String _trimTrailingZeros(String text) {
    if (!text.contains('.')) return text;

    return text
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
}
