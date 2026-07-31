import 'package:flutter/material.dart';

abstract class HealthRouter {
  void navigateToBack(BuildContext context);
  void navigateToNotifications(BuildContext context);
  void navigateToProfile(BuildContext context);
  void navigateToCreateHealthRecord({
    required BuildContext context,
    required int activityId,
  });
  void navigateToHealthRecords({
    required BuildContext context,
    required int activityId,
    required int user,
  });
  void navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  });
  void navigateToActivities({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });

  void navigateToHealthConnection(BuildContext context);
  void navigateToHome({
    required BuildContext context,
    required skipVerify,
  });
}
