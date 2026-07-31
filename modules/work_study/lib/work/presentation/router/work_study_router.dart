import 'package:flutter/material.dart';

abstract interface class WorkStudyRouter {
  void navigateToBack(BuildContext context);
  void navigateToNotifications(BuildContext context);
  void navigateToHome(
      {required BuildContext context, required bool skipVerify});
  Future<void> navigateToActivities({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });
  Future<void> navigateToEvents({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });
  /// Opens the month calendar and resolves with the day the user picked
  /// (date-only), or null if they backed out without selecting.
  Future<DateTime?> navigateToWorkCalendar(BuildContext context);

  // Opens the interaction screen pre-selected to the tasks category — the "+"
  // shortcut on the Today row. Skips the listening shell. [initialDate] seeds
  // the new task's due date (the day the user is currently viewing) so it lands
  // on that day rather than requiring the date to be picked again.
  Future<void> navigateToTasksInteraction(
    BuildContext context, {
    DateTime? initialDate,
  });
}
