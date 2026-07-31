/// Категория уведомления.
///
/// [unknown] — фолбэк для категорий, которых ещё нет в приложении:
/// бэкенд может добавить новую раньше, чем выйдет релиз, и парсинг
/// списка из-за этого падать не должен.
enum NotificationCategory {
  reminder('reminder'),
  nudge('nudge'),
  insight('insight'),
  system('system'),
  unknown('');

  const NotificationCategory(this.value);

  final String value;

  static NotificationCategory fromValue(String? value) {
    return NotificationCategory.values.firstWhere(
      (category) => category.value == value,
      orElse: () => NotificationCategory.unknown,
    );
  }

  /// Значение для query/body — [unknown] в запрос не уходит.
  String? get queryValue => this == unknown ? null : value;
}
