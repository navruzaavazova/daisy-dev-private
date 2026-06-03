import 'package:flutter/material.dart';

abstract class AddPersonRouter {
  void back(BuildContext context);

  /// Pops back signalling a member was created, so the opener can refresh.
  void backWithSuccess(BuildContext context);
}
