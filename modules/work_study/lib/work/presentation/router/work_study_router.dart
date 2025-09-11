import 'package:flutter/material.dart';

abstract interface class WorkStudyRouter {
  void navigateToBack(BuildContext context);
  void navigateToHome(BuildContext context);
  void navigateToActivities(BuildContext context);
  void navigateToEvents(BuildContext context);
}
