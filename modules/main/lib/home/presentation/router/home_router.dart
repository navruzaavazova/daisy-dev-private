import 'package:flow_engine/flow_engine.dart' show CategoryId;
import 'package:flutter/material.dart';

abstract interface class HomeRouter {
  void navigateToWork(BuildContext context);
  void navigateToFinance(BuildContext context, {bool isNewUser = false});

  /// Opens the finance goal-creation flow directly, then lands the user on the
  /// finance dashboard once they finish the goal or back out. Used by the AI
  /// Quicker menu's Finance entry.
  Future<void> navigateToFinanceAddGoal(BuildContext context);
  void navigateToLeisure(BuildContext context);
  void navigateToFamily(BuildContext context);
  void navigateToHealth({
    required BuildContext context,
    required bool isNewUser,
  });
  void navigateToAssistant(BuildContext context);
  void navigateToInteraction(BuildContext context);

  /// Opens the dedicated AI day-summary page (moved off the home header).
  void navigateToAiSummary(BuildContext context);

  /// Opens the interaction screen directly into [categoryId]'s flow, skipping
  /// the listening shell. Used by the AI Quicker sheet to launch a flow by
  /// category instead of resolving it from voice/text input.
  void navigateToInteractionCategory(
    BuildContext context,
    CategoryId categoryId,
  );
  void navigateToAccount(BuildContext context);

  /// Opens a single event/meet-up by its backend id. Used by the home summary
  /// to make a highlighted item tappable.
  void navigateToEventDetail(BuildContext context, int eventId);

  /// Opens a person from the relationships directory. [title] is the person's
  /// display name, which the generated route requires alongside [personId].
  void navigateToPersonDetail(
    BuildContext context, {
    required int personId,
    required String title,
  });

  /// Открывает экран AI-саммари. Он больше не корневой: его кладут поверх
  /// дашборда по надписи «AI Summary».
  void navigateToHome(BuildContext context);

  void navigateToSignIn(BuildContext context);
  void navigateToHistoryAndReports(BuildContext context);
  void navigateToSubscription(BuildContext context);
  void navigateToLogout(BuildContext context);
  void back(BuildContext context);
}
