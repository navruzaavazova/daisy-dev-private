import 'package:flutter/material.dart';

abstract interface class WorkStudyRouter {
  void navigateToBack(BuildContext context);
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
  Future<void> navigateToWorkCalendar(BuildContext context);

  // Opens the interaction screen pre-selected to the tasks category — the "+"
  // shortcut on the Today row. Skips the listening shell.
  Future<void> navigateToTasksInteraction(BuildContext context);
}
