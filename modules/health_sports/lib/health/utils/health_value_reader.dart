import 'package:health/health.dart';

/// Достаёт число из [HealthValue].
///
/// `NumericHealthValue` покрывает подавляющее большинство типов; для остальных
/// (составные значения вроде workout) падаем на разбор `toString()` — иначе
/// пришлось бы вести switch по всем подтипам пакета `health`, который меняется
/// от версии к версии.
///
/// Общий хелпер для дашборда и для синка с бэкендом: раньше каждый из них
/// тащил свою копию, причём с разным поведением (Apple-версия импорта умела
/// только regex, Google-версия — только NumericHealthValue).
double? readNumericHealthValue(HealthValue? value) {
  if (value == null) return null;
  if (value is NumericHealthValue) {
    return value.numericValue.toDouble();
  }

  final match = RegExp(r'[-+]?[0-9]*\.?[0-9]+').firstMatch(value.toString());
  if (match == null) return null;
  return double.tryParse(match.group(0)!);
}
