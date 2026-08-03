/// Измерение, которое уходит на бэкенд одной health-записью.
///
/// [unit] обязан быть уникален **в пределах одного бакета**. Бэкенд не отдаёт
/// `id` health-записи (см. `HealthRecordDto`), поэтому при пересборке
/// локального стора с сервера метрика опознаётся только по unit. Внутри
/// бакета коллизий нет: `sleep` и `duration` делят `min`, но `sleep`
/// встречается лишь в часовых бакетах, а `duration` — лишь в сессионных.
enum HealthMetric {
  steps('steps', 'steps'),
  calories('calories', 'kcal'),
  distance('distance', 'm'),
  heartRate('heart_rate', 'bpm'),
  respiratoryRate('respiratory_rate', 'br/min'),
  speed('speed', 'm/s'),
  sleep('sleep', 'min'),
  duration('duration', 'min'),
  bloodPressureSystolic('bp_systolic', 'mmHg'),
  bloodPressureDiastolic('bp_diastolic', 'mmHg');

  const HealthMetric(this.id, this.unit);

  /// Стабильный идентификатор для локального стора. Менять нельзя — уже
  /// записанные наборы `sentMetrics` перестанут опознаваться и всё
  /// перезальётся заново.
  final String id;

  /// Единица измерения в том виде, в каком она уходит на бэкенд.
  final String unit;
}

class HealthMeasurement {
  const HealthMeasurement({required this.metric, required this.value});

  final HealthMetric metric;
  final double value;

  String get unit => metric.unit;
}

/// Одна активность для бэкенда: `POST /activities/` плюс по одному
/// `POST /health/records/` на каждое измерение.
///
/// Бакет всегда описывает **уже закрытый** интервал — час, который истёк, или
/// завершившуюся сессию. Обновлять значение health-записи через API нельзя
/// (у неё нет `id`), поэтому отправлять можно только то, что больше не
/// изменится.
class HealthSyncBucket {
  const HealthSyncBucket({
    required this.key,
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.measurements,
  });

  /// Детерминированный `custom_activity_id`. Уникален на стороне бэкенда, что
  /// делает повторную отправку безопасной даже при потере локального стора.
  ///
  /// Формат — часть контракта, менять без миграции нельзя:
  ///   `<source>:h:<yyyy-MM-ddTHH>` — часовой агрегат
  ///   `<source>:s:<uuid>`          — сессия (тренировка, давление)
  final String key;

  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final List<HealthMeasurement> measurements;
}
