/// Сгруппированные по типу native-данные (Apple Health / Google Fit)
/// для отображения карточками в [ActivitiesType].
class NativeActivityGroup {
  const NativeActivityGroup({
    required this.key,
    required this.title,
    required this.valueText,
    required this.unit,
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

  /// Исходные записи для диалога подробностей.
  final List<NativeActivityRecordItem> records;
}

class NativeActivityRecordItem {
  const NativeActivityRecordItem({
    required this.valueText,
    required this.unit,
  });

  final String valueText;
  final String unit;
}
