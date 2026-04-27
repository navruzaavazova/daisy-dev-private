import 'package:common_base/common_base.dart';

extension ActionStatusEx on ActionStatus {
  bool get isCompleted => this == ActionStatus.completed;

  bool get isPlanned =>
      this == ActionStatus.notCompleted || this == ActionStatus.inProgress;

  static ActionStatus fromString(String value) {
    switch (value) {
      case 'completed':
        return ActionStatus.completed;
      case 'not_completed':
        return ActionStatus.notCompleted;
      case 'in_progress':
        return ActionStatus.inProgress;
      default:
        throw ArgumentError('Unknown ActivityStatus: $value');
    }
  }
}
