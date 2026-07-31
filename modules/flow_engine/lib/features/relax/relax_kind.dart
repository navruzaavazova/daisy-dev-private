/// Тип отдыха, который выбирается на последнем шаге relax-флоу.
///
/// Намеренно дублирует `RelaxationKind` из `leisure_relaxation`: flow_engine не
/// может на него зависеть (цикл `leisure_relaxation → ai_assistant →
/// flow_engine`). Маппинг делает submitter.
enum RelaxKind {
  active,
  passive,
  hobby;

  /// Значение поля `kind` в `POST /relaxation/sessions/`.
  String get apiValue => name;

  /// Подпись чипса. В flow_engine нет локализации — строки здесь английские,
  /// как и все остальные тексты флоу.
  String get label => switch (this) {
        RelaxKind.active => 'Active',
        RelaxKind.passive => 'Passive',
        RelaxKind.hobby => 'Hobby',
      };

  static RelaxKind? tryParse(String? value) => switch (value) {
        'active' => active,
        'passive' => passive,
        'hobby' => hobby,
        _ => null,
      };
}
