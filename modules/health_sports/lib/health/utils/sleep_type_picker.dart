import 'package:health_sports/health_sports.dart';

/// Сегменты фактического сна.
const String sleepAsleepType = 'SLEEP_ASLEEP';

/// Окно сессии целиком — включая время бодрствования в кровати.
const String sleepSessionType = 'SLEEP_SESSION';

/// Выбирает единственный тип сна, по которому считать длительность.
///
/// SDK отдаёт одну и ту же ночь несколькими типами сразу: `SLEEP_SESSION` —
/// окно целиком, `SLEEP_ASLEEP` и стадии (DEEP / LIGHT / REM) — подотрезки
/// той же сессии. На Health Connect это буквально одна `SleepSessionRecord`,
/// разложенная по-разному. Суммировать их вместе — посчитать ночь дважды,
/// поэтому берём ровно один тип.
///
/// `SLEEP_ASLEEP` точнее (без бодрствования в кровати), но у сессии без
/// размеченных стадий его не будет вовсе — тогда падаем на `SLEEP_SESSION`,
/// иначе сон потерялся бы целиком.
///
/// Общий хелпер для дашборда и синка: правило обязано совпадать, иначе
/// карточка и то, что уехало на бэкенд, разойдутся в цифрах.
String? pickSleepType(List<ActivityHealthRecord> records) {
  var hasAsleep = false;
  var hasSession = false;
  for (final record in records) {
    final type = record.type.toUpperCase();
    if (type == sleepAsleepType) hasAsleep = true;
    if (type == sleepSessionType) hasSession = true;
  }
  if (hasAsleep) return sleepAsleepType;
  if (hasSession) return sleepSessionType;
  return null;
}
