import 'package:common_base/common_base.dart';

/// The daily step count above which a day counts as "active" for the Health
/// ring.
///
/// Stored locally and user-editable rather than hardcoded: the ring's whole
/// claim is "you were active N days out of 7", and one fixed threshold cannot
/// be true for every body. There is no backend field for it, so local storage
/// is the honest home — it also means the ring keeps working offline.
///
/// The default is 7,000. That is the figure the mortality literature actually
/// supports (benefit largely plateaus between 7,000 and 8,000 steps), and it is
/// clearable on an ordinary active day — a threshold most users miss most days
/// would pin the ring near zero and make it noise.
class HealthStepGoalStorage {
  const HealthStepGoalStorage({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  static const int defaultGoal = 7000;

  /// Guards against a stored zero or negative, which would make every day
  /// qualify and quietly turn the ring into a constant 100%.
  int read() {
    final stored = _localStorage.getInt(LocalStorageKey.healthDailyStepGoal);
    if (stored == null || stored <= 0) return defaultGoal;
    return stored;
  }

  Future<void> write(int steps) {
    return _localStorage.setInt(
      LocalStorageKey.healthDailyStepGoal,
      steps <= 0 ? defaultGoal : steps,
    );
  }
}
