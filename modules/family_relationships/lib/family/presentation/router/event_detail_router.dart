import 'package:actions/actions.dart';
import 'package:flutter/material.dart';

abstract class EventDetailRouter {
  void back(BuildContext context);

  /// Opens the meet-up form in edit mode for [event].
  Future<void> editEvent(BuildContext context, EventResponseModel event);
}
