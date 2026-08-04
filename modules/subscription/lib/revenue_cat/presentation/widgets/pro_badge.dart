import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
// Локализация импортируется точечно и под префиксом: баррель revenue_cat.dart
// не должен тащить наружу extension `appLocale` (конфликтует с одноимённым в
// account), а класс L10n есть ещё и в common_base.
import 'package:subscription/localization/generated/localization.dart' as sub;
import 'package:subscription/revenue_cat/domain/models/models.dart';
import 'package:subscription/revenue_cat/presentation/bloc/revenue_cat_bloc.dart';
import 'package:subscription/revenue_cat/presentation/paywall_flow.dart';

/// Пилюля с текущим тарифом: `Free` / `Trial · 5d` / `Pro`.
///
/// Читает глобальный [RevenueCatBloc] (он поднят в корневом MultiBlocProvider),
/// поэтому вставляется в любой экран без дополнительной обвязки.
class ProBadge extends StatelessWidget {
  const ProBadge({
    super.key,
    this.onTap,
    this.tappable = true,
  });

  /// По умолчанию — [openDaisySubscription]: Free ведёт на пейвол, Pro в
  /// Customer Center.
  final VoidCallback? onTap;

  final bool tappable;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final locale = sub.L10n.of(context);

    return BlocBuilder<RevenueCatBloc, RevenueCatState>(
      buildWhen: (previous, current) => previous.plan != current.plan || previous.status != current.status,
      builder: (context, state) {
        // Пока статус не выяснен, `plan` — дефолтный free: показать его значит
        // мигнуть подписчику «Free» на каждом холодном старте.
        if (state.status == Statuses.initial) return const SizedBox.shrink();

        final plan = state.plan;

        final badge = Text(
          _label(plan, locale),
          style: textStyles.body.cDMBody14.copyWith(
            // Золото — маркер платного доступа (в т.ч. на триале, доступ тот
            // же). Free остаётся нейтрально-серым.
            color: plan.isPro ? colors.containerColors.yellowHealth : colors.textColors.textGray600,
          ),
        );

        if (!tappable) return badge;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap ?? () => openDaisySubscription(context),
          child:CommonContainer(
            bgColor: colors.bgColors.bgSub,
            borderRadius: 20.r,
            borderColor: colors.bgColors.bgWhite,
            width: 50.w,
            height: 24.h,
            child: Center(child: badge)),
        );
      },
    );
  }

  /// Сгоревший триал показываем как `Free` — призыв оплатить живёт на экранах
  /// с заблокированными функциями, а не в пилюле.
  String _label(ProStatus plan, sub.L10n locale) => switch (plan.tier) {
        PlanTier.pro => locale.pro,
        PlanTier.trial => switch (plan.daysLeft) {
            final int days => locale.trialBadgeDays(days),
            _ => locale.trialBadge,
          },
        PlanTier.free => locale.free,
      };
}
