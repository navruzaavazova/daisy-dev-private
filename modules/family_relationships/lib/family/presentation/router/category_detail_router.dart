import 'package:flutter/material.dart';

abstract class CategoryDetailRouter {
  void back(BuildContext context);

  /// Opens the Add Member form for [categoryTitle] (e.g. "Family"). Resolves
  /// when it's popped — `true` if a member was created (so the caller can
  /// refresh).
  Future<bool?> navigateToAddPerson(
    BuildContext context, {
    required String categoryTitle,
  });
}
