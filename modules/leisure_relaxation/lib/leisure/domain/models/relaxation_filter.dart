import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Фильтр списка сессий отдыха.
///
/// Соответствует `kind` в relaxation API; [all] означает «без фильтра».
enum RelaxationFilter {
  all(null),
  active(RelaxationKind.active),
  passive(RelaxationKind.passive),
  hobby(RelaxationKind.hobby);

  const RelaxationFilter(this.kind);

  /// `null` у [RelaxationFilter.all] — ничего не фильтруем.
  final RelaxationKind? kind;

  bool matches(RelaxationKind sessionKind) {
    final expected = kind;
    return expected == null || expected == sessionKind;
  }
}
