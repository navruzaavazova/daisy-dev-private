import 'package:flow_engine/flow_engine.dart' show CategoryId;
import 'package:flutter/material.dart';

abstract interface class HomeRouter {
  void navigateToWork(BuildContext context);
  void navigateToFinance(BuildContext context);
  void navigateToLeisure(BuildContext context);
  void navigateToFamily(BuildContext context);
  void navigateToHealth({
    required BuildContext context,
    required bool isNewUser,
  });
  void navigateToAssistant(BuildContext context);
  void navigateToInteraction(BuildContext context);

  /// Opens the interaction screen directly into [categoryId]'s flow, skipping
  /// the listening shell. Used by the AI Quicker sheet to launch a flow by
  /// category instead of resolving it from voice/text input.
  void navigateToInteractionCategory(
    BuildContext context,
    CategoryId categoryId,
  );
  void navigateToAccount(BuildContext context);
  void navigateToSignIn(BuildContext context);
  void navigateToHistoryAndReports(BuildContext context);
  void navigateToSubscription(BuildContext context);
  void navigateToLogout(BuildContext context);
  void back(BuildContext context);
}
