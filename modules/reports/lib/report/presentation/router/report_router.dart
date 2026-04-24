import 'package:flutter/material.dart';

abstract interface class ReportRouter {
  void back(BuildContext context);
  void navigateToHistory(BuildContext context);
  void navigateToProfile(BuildContext context);
}
