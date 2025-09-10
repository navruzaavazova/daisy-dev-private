import 'package:flutter/widgets.dart';

abstract class EventsRouter {
  void navigateToAddEvent({required BuildContext context, required bool isEdit, int? eventId});
  void navigateToBack(BuildContext context);
}
