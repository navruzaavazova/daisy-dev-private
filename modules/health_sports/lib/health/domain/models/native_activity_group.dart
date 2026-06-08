/// Сгруппированные по типу native-данные (Apple Health / Google Fit)
/// для отображения карточками в [ActivitiesType].
class NativeActivityGroup {
  const NativeActivityGroup({
    required this.key,
    required this.title,
    required this.valueText,
    required this.unit,
    this.durationText = '',
    this.records = const [],
  });

  /// Ключ типа для подбора иконки/цвета:
  /// 'steps','heart_rate','sleep','calories','distance','blood_pressure','workout'.
  final String key;

  /// Отображаемый заголовок: "Steps", "Heart Rate", ...
  final String title;

  /// Готовое к показу значение: "1234" / "120/80" / "7h 30m".
  final String valueText;

  /// Единица измерения: "steps","bpm","kcal","mi","" ...
  final String unit;

  /// Общее время замеров группы ("2 min 30 sec" / "1 h 15 min"), только native.
  final String durationText;

  /// Исходные записи для диалога подробностей.
  final List<NativeActivityRecordItem> records;
}

class NativeActivityRecordItem {
  const NativeActivityRecordItem({
    required this.valueText,
    required this.unit,
    this.timeText,
  });

  final String valueText;
  final String unit;

  /// Интервал времени замера ("09:00–10:00") — доступен только для native
  /// данных (Apple Health / Google Fit). Для backend-записей null.
  final String? timeText;
}
