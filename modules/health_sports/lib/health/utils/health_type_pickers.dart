import 'package:health_sports/health_sports.dart';

/// Сегменты фактического сна.
const String sleepAsleepType = 'SLEEP_ASLEEP';

/// Окно сессии целиком — включая время бодрствования в кровати.
const String sleepSessionType = 'SLEEP_SESSION';

/// Калории, потраченные на активность: базовый обмен исключён.
const String activeCaloriesType = 'ACTIVE_ENERGY_BURNED';

/// Все калории за интервал, **включая базовый обмен** (BMR).
const String totalCaloriesType = 'TOTAL_CALORIES_BURNED';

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

/// Выбирает единственный тип калорий, по которому считать расход.
///
/// Обе платформы отдают и total, и active за один и тот же интервал —
/// суммировать их вместе значит посчитать расход дважды.
///
/// Предпочитаем **active**: total включает базовый обмен, из-за чего у лежащего
/// на диване человека к вечеру «сгорает» полторы тысячи килокалорий, которых он
/// никуда не потратил. Пользователю нужен расход на движение, а не сумма с
/// метаболизмом. Total остаётся фолбэком: некоторые источники пишут только его.
String? pickCaloriesType(List<ActivityHealthRecord> records) {
  var hasActive = false;
  var hasTotal = false;
  for (final record in records) {
    final type = record.type.toUpperCase();
    if (type == activeCaloriesType) hasActive = true;
    if (type == totalCaloriesType) hasTotal = true;
  }
  if (hasActive) return activeCaloriesType;
  if (hasTotal) return totalCaloriesType;
  return null;
}
