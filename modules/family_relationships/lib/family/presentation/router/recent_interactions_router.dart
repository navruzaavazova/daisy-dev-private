import 'package:family_relationships/people/domain/model/person.dart';
import 'package:flutter/material.dart';

abstract class RecentInteractionsRouter {
  void back(BuildContext context);

  /// Pops the picker returning the chosen attendees to the caller (Plan
  /// Meet-up). Passing an empty list is a valid "cleared selection" result.
  void confirm(BuildContext context, List<Person> people);
}
