import 'package:leisure_relaxation/leisure_relaxation.dart';

extension RelaxationGoalMapper on RelaxationGoalDto {
  /// `null` для неизвестных `kind`/`period`: такую цель мы всё равно не умеем
  /// ни показать, ни отредактировать.
  RelaxationGoalModel? toEntityOrNull() {
    final parsedKind = RelaxationGoalKind.tryParse(kind);
    final parsedPeriod = RelaxationPeriod.tryParse(period);
    if (parsedKind == null || parsedPeriod == null) return null;

    return RelaxationGoalModel(
      id: id,
      kind: parsedKind,
      kindDisplay: kindDisplay,
      period: parsedPeriod,
      periodDisplay: periodDisplay,
      targetMinutes: targetMinutes ?? 0,
    );
  }
}
