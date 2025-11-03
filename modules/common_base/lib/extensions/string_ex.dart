import 'package:common_base/common_base.dart';

extension StringEx on String {
  String get clearPhone {
    String phone = replaceAll(RegExp(r'\D'), '');
    if (phone.length == 11) phone = '+$phone';
    return phone;
  }

  String prepareForNum() {
    final prepared = replaceAll(',', '.');
    return prepared.replaceAll(RegExp(r"\s+"), "");
  }

  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';

  String replaceDotsAsComma() {
    return toString().replaceAll('.', ',');
  }

  String removeAllWhiteSpaces() {
    return toString().replaceAll(RegExp(r"[  ]"), '');
  }

  String get capitalization => length > 1
      ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}'
      : this;

  String removeLast() {
    if (isEmpty) return this;
    return substring(0, length - 1);
  }

  String reverse() {
    return split('').reversed.join();
  }

  PeriodEnum get toConvertPeriod => switch (toLowerCase()) {
        'day' => PeriodEnum.day,
        'week' => PeriodEnum.week,
        'month' => PeriodEnum.month,
        'year' => PeriodEnum.year,
        _ => PeriodEnum.unknown,
      };
}

extension StringOptionalEx on String? {
  bool get isNullOrEmpty => this?.isEmpty ?? true;
}
