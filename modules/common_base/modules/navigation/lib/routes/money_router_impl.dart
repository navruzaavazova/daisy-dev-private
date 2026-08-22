import 'package:auto_route/auto_route.dart';
import 'package:finance/finance.dart';
import 'package:flow_engine/flow_engine.dart' show CategoryId;
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class MoneyRouterImpl implements MoneyRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  Future<void> navigateToCreateGoal(BuildContext context) async {
    // Тот же вход в ИИ, что и с главной, — значит и тот же гейт. Без него
    // «Add goal» оставался лазейкой в обход лимита.
    if (!await ensureAiAccess(context)) return;
    if (context.mounted) {
      await context.router.push(
        InteractionScreenRoute(categoryId: CategoryId.finance),
      );
    }
  }

  @override
  void navigateToProfile(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );

  @override
  void navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  }) =>
      context.router.push(
        EventsScreenRoute(
          categoryId: categoryId,
          categoryName: categoryName,
        ),
      );
}
