import 'package:flutter/material.dart';

abstract class PlanMeetUpRouter {
  void back(BuildContext context);
  Future<void> navigateToRecentInteractions(BuildContext context);
}
