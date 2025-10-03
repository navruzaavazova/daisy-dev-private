import 'package:flutter/material.dart';

abstract class AddEventRouter {
  void navigateToBack(BuildContext context);
  void navigateToEvents({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  });
}
