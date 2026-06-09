import 'package:flutter/material.dart';

abstract class CategoryDetailRouter {
  void back(BuildContext context);

  /// Opens the Add Member form for group [groupId] (labelled [categoryTitle],
  /// e.g. "Family"). Resolves when it's popped — `true` if a member was created
  /// (so the caller can refresh).
  Future<bool?> navigateToAddPerson(
    BuildContext context, {
    required String categoryTitle,
    required int groupId,
  });

  /// Opens the detail screen for a member ([personId]); [title] is the group
  /// label shown in the top bar, [relation] an optional sub-label.
  Future<void> navigateToPersonDetail(
    BuildContext context, {
    required int personId,
    required String title,
    String? relation,
  });
}
