import 'package:flutter/material.dart';

abstract class LeisureRouter {
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);
  void navigateToLeisureActivity({
    required BuildContext context,
    required categoryId,
    required categoryName,
  });
}
