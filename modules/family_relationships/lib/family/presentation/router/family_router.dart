import 'package:flutter/material.dart';

abstract class FamilyRouter {
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);
  Future<void> navigateToInteractions(BuildContext context);
  Future<void> navigateToEvents({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });
  Future<void> navigateToActivities({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });

  Future<void> navigateToAddEvent({
    required BuildContext context,
    required int categoryId,
  });

  Future<void> navigateToPlanMeetUp(BuildContext context);
}
