import 'package:flutter/material.dart';

abstract class FamilyRouter {
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);
  void navigateToInteractions(BuildContext context);
  void navigateToEvents({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });
  void navigateToActivities({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });

  void navigateToAddEvent({
    required BuildContext context,
    required int categoryId,
  });
}
