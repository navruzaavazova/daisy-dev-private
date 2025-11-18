import 'package:flutter/material.dart';

abstract class HealthRouter {
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);
  void navigateToCreateHealthRecord({
    required BuildContext context,
    required int activityId,
  });
  Future<void> navigateToHealthRecords({
    required BuildContext context,
    required int activityId,
    required int user,
  });
  Future<void> navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  });
  Future<void> navigateToActivities({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });

}
