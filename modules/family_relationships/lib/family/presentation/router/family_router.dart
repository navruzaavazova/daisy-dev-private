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

  /// Opens the detail screen for a relationship group, carrying its [groupId]
  /// (used to load members) and [title] for the app bar.
  Future<void> navigateToCategoryDetail({
    required BuildContext context,
    required int groupId,
    required String title,
  });

  /// Opens the event detail screen for the event with [eventId].
  Future<void> navigateToEventDetail({
    required BuildContext context,
    required int eventId,
  });

  /// Opens the full ("See All") events list.
  Future<void> navigateToEventsList(BuildContext context);
}
