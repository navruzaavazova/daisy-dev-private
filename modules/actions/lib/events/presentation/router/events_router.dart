import 'package:flutter/widgets.dart';

abstract class EventsRouter {
  Future<void> navigateToAddEvent({
    required BuildContext context,
    required int categoryId,
  });
  void navigateToWork(BuildContext context);
  void navigateToBack(BuildContext context);
}
