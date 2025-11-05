import 'package:flutter/material.dart';

abstract class HealthRouter {
  void navigateToBack(BuildContext context);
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
}
