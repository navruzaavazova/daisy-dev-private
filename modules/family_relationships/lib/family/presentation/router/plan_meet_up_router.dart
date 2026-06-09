import 'package:family_relationships/people/domain/model/person.dart';
import 'package:flutter/material.dart';

abstract class PlanMeetUpRouter {
  void back(BuildContext context);

  /// Opens the attendee picker and resolves with the people the user selected,
  /// or `null` if they backed out without confirming.
  Future<List<Person>?> navigateToRecentInteractions(BuildContext context);
}
