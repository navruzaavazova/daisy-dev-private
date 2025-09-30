import 'package:flutter/material.dart';

abstract interface class WorkStudyRouter {
  void navigateToBack(BuildContext context);
  void navigateToHome(BuildContext context);
  void navigateToActivities({
    required BuildContext context,
    required int categoryId,
  });
  void navigateToEvents({
    required BuildContext context,
    required int categoryId,
  });
}
