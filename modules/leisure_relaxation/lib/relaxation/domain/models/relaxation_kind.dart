/// Тип сессии отдыха — поле `kind` в relaxation API.
enum RelaxationKind {
  active,
  passive,
  hobby;

  /// Значение для query-параметров и тела запроса (`?kind=passive`).
  String get apiValue => name;

  /// `null` для неизвестного значения: маппер сам решает, пропустить запись
  /// или подставить дефолт, вместо того чтобы уронить парсинг целиком.
  static RelaxationKind? tryParse(String? value) => switch (value) {
        'active' => active,
        'passive' => passive,
        'hobby' => hobby,
        _ => null,
      };
}

/// Тип цели: к трём видам отдыха добавляется суммарный [overall].
enum RelaxationGoalKind {
  overall,
  active,
  passive,
  hobby;

  String get apiValue => name;

  static RelaxationGoalKind? tryParse(String? value) => switch (value) {
        'overall' => overall,
        'active' => active,
        'passive' => passive,
        'hobby' => hobby,
        _ => null,
      };
}

/// Период статистики и цели.
enum RelaxationPeriod {
  day,
  week,
  month;

  String get apiValue => name;

  static RelaxationPeriod? tryParse(String? value) => switch (value) {
        'day' => day,
        'week' => week,
        'month' => month,
        _ => null,
      };
}
