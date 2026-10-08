import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

/// Выбирает единственный источник HealthKit для одного типа данных.
///
/// HealthKit — общее хранилище: шаги за один и тот же час могут лежать и от
/// iPhone, и от Garmin Connect. Смешивать их нельзя ни суммой (удвоение), ни
/// статистикой HealthKit (она склеивает источники по приоритету — получается
/// не телефон и не часы, а что-то между). Берём ровно один.
///
/// Правило: носимое устройство приоритетнее телефона — оно на человеке
/// весь день, телефон лежит на столе. Среди нескольких носимых (Garmin +
/// Strava) побеждает тот, у кого больше данных. Носимых нет — телефон.
///
/// Выбор делается для каждого типа отдельно: Garmin может писать шаги, но не
/// давление, и тогда давление должно остаться от тонометра.
String? pickPrimarySourceId(List<HealthDataPoint> points) {
  if (points.isEmpty) return null;

  final scores = <String, double>{};
  final wearable = <String>{};
  for (final point in points) {
    final id = point.sourceId;
    scores[id] = (scores[id] ?? 0) + _score(point);
    if (_isWearable(point)) wearable.add(id);
  }

  final candidates = wearable.isNotEmpty ? wearable : scores.keys;
  return candidates.reduce((a, b) => scores[b]! > scores[a]! ? b : a);
}

/// Встроенные источники Apple — iPhone и Apple Watch — оба приходят с
/// bundle id `com.apple.health.<UUID>`, а модель устройства плагин на iOS не
/// отдаёт. Часы отличаем по имени («Apple Watch …» по умолчанию). Всё, что
/// не встроенное, — стороннее приложение часов/браслета (Garmin Connect,
/// Mi Fitness, Strava), и его тоже считаем носимым.
bool _isWearable(HealthDataPoint point) {
  final isBuiltIn = point.sourceId.startsWith(_builtInPrefix);
  if (!isBuiltIn) return true;
  return point.sourceName.toLowerCase().contains('watch');
}

const _builtInPrefix = 'com.apple.health.';

/// Суммируемые типы сравниваем объёмом (у кого больше шагов), сон —
/// длительностью (одно приложение пишет ночь одной записью, другое — сотней
/// стадий), остальные — числом замеров (у кого пульс пишется чаще).
const _cumulativeTypes = {
  HealthDataType.STEPS,
  HealthDataType.DISTANCE_WALKING_RUNNING,
  HealthDataType.ACTIVE_ENERGY_BURNED,
};

double _score(HealthDataPoint point) {
  if (_cumulativeTypes.contains(point.type)) {
    return readNumericHealthValue(point.value) ?? 0;
  }
  if (point.type.name.startsWith('SLEEP_')) {
    return point.dateTo.difference(point.dateFrom).inMinutes.toDouble();
  }
  return 1;
}
