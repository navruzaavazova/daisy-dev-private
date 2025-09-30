import 'package:flutter/widgets.dart';

abstract class EventsRouter {
  void navigateToAddEvent({
    required BuildContext context,
    required bool isEdit,
    required int categoryId,
    int? eventId,
  });
  void navigateToWork(BuildContext context);
  void navigateToBack(BuildContext context);
}
