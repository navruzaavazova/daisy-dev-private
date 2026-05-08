import 'package:flutter/material.dart';

abstract interface class HomeRouter {
  void navigateToWork(BuildContext context);
  void navigateToFinance(BuildContext context);
  void navigateToLeisure(BuildContext context);
  void navigateToFamily(BuildContext context);
  void navigateToHealth(BuildContext context);
  void navigateToAssistant(BuildContext context);
  void navigateToInteraction(BuildContext context);
  void navigateToAccount(BuildContext context);
  void navigateToSignIn(BuildContext context);
  void navigateToHistoryAndReports(BuildContext context);
  void navigateToSubscription(BuildContext context);
  void navigateToLogout(BuildContext context);
  void back(BuildContext context);
}
