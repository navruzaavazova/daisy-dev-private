import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
// Локализация импортируется точечно и под префиксом: баррель revenue_cat.dart
// не должен тащить наружу extension `appLocale` (конфликтует с одноимённым в
// account), а класс L10n есть ещё и в common_base.
import 'package:subscription/localization/generated/localization.dart' as sub;
import 'package:subscription/revenue_cat/domain/models/models.dart';
import 'package:subscription/revenue_cat/presentation/bloc/revenue_cat_bloc.dart';
import 'package:subscription/revenue_cat/presentation/paywall_flow.dart';

/// Пилюля с текущим тарифом: `Free` / `Trial` / `Pro`.
///
/// Читает глобальный [RevenueCatBloc] (он поднят в корневом MultiBlocProvider),
/// поэтому вставляется в любой экран без дополнительной обвязки.
///
/// Вариант выбирается конструктором — безымянного нет намеренно, чтобы место
/// вставки явно решало, показывать ли срок:
/// - [ProBadge.compact] — только тир, фиксированная ширина;
/// - [ProBadge.detailed] — на триале дописывает остаток дней.
class ProBadge extends StatelessWidget {
  /// Компактный: `Free` / `Trial` / `Pro` в пилюле постоянной ширины.
  ///
  /// Для рядов с другими элементами (аватар на дашборде) — там скачок ширины
  /// при смене статуса сдвигает соседей.
  const ProBadge.compact({
    super.key,
    this.onTap,
    this.tappable = true,
  }) : showDaysLeft = false;

  /// Подробный: на триале — `Trial · 5d`, ширина по содержимому.
  ///
  /// Для экранов, где бейдж стоит особняком (профиль в настройках) и остаток
  /// триала — полезная информация, а не шум.
  const ProBadge.detailed({
    super.key,
    this.onTap,
    this.tappable = true,
  }) : showDaysLeft = true;

  /// По умолчанию — [openDaisySubscription]: Free ведёт на пейвол, Pro в
  /// Customer Center.
  final VoidCallback? onTap;

  final bool tappable;

  /// Дописывать ли к `Trial` остаток дней. Влияет только на триал: у Pro срок
  /// живёт в Customer Center, у Free его нет.
  final bool showDaysLeft;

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

        final label = Text(
          _label(plan, locale),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textStyles.body.cDMBody14.copyWith(
            // Золото — маркер платного доступа (в т.ч. на триале, доступ тот
            // же). Free остаётся нейтрально-серым.
            color: plan.isPro ? colors.containerColors.yellowHealth : colors.textColors.textGray600,
          ),
        );

        if (!tappable) return Center(child: label);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap ?? () => openDaisySubscription(context),
          child: CommonContainer(
            bgColor: colors.bgColors.bgSub,
            borderRadius: 20.r,
            borderColor: colors.bgColors.bgWhite,
            // Подробный вариант тянется по тексту: с фиксированной шириной
            // «Trial · 5d» обрезается многоточием.
            width: showDaysLeft ? null : 50.w,
            height: 24.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: showDaysLeft ? 10.w : 0),
              child: Center(
                widthFactor: showDaysLeft ? 1 : null,
                child: label,
              ),
            ),
          ),
        );
      },
    );
  }

  /// Сгоревший триал показываем как `Free` — призыв оплатить живёт на экранах
  /// с заблокированными функциями, а не в пилюле.
  String _label(ProStatus plan, sub.L10n locale) => switch (plan.tier) {
        PlanTier.pro => locale.pro,
        PlanTier.trial => switch (plan.daysLeft) {
            final int days when showDaysLeft => locale.trialBadgeDays(days),
            _ => locale.trialBadge,
          },
        PlanTier.free => locale.free,
      };
}
