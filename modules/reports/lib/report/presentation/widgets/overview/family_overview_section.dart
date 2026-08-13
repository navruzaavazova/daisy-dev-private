import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Секция «Family»: общий процент и плитки по кругам общения.
///
/// Круги приходят с бэкенда динамическим списком — их может быть сколько
/// угодно, включая ноль, поэтому грид собирается из данных, а не забит в
/// вёрстку четырьмя фиксированными карточками.
class FamilyOverviewSection extends StatelessWidget {
  const FamilyOverviewSection({super.key, this.family});

  final FamilyRelationshipsModel? family;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    final image = Assets.images;

    final groups = family?.groups ?? const <FamilyGroupModel>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportSectionTitle(image: image.family, title: locale.family),
        SizedBox(height: 12.h),
        OverviewHeadlineValue(
          // Общий процент бэкенд считает только для weekly — на monthly и
          // overall здесь всегда ноль.
          value: OverviewFormatters.number(family?.overallPercentage),
        ),
        // Без групп показывать нечего: заголовок «Relationships» над пустотой
        // выглядел бы как не догрузившийся блок.
        if (groups.isNotEmpty) ...[
          SizedBox(height: 16.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  locale.relationships,
                  style: textStyle.body.cDSBBody30,
                ),
              ),
              Text(
                _recentInteractionLabel(context),
                style: textStyle.body.sfRBody14.copyWith(
                  color: color.textColors.textGray600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ..._buildRows(groups, color),
        ],
      ],
    );
  }

  /// Подпись справа от «Relationships»: кто и когда был на связи последним.
  /// Без взаимодействий остаётся статичный заголовок из макета.
  ///
  /// Локаль резолвится внутри, а не приходит параметром: имя `L10n` есть и в
  /// common_base, и в reports — назвать этот тип в сигнатуре нельзя без
  /// префиксного импорта.
  String _recentInteractionLabel(BuildContext context) {
    final locale = context.reportsLocale;
    final interaction = family?.recentInteraction;
    if (interaction == null) return locale.recentInteraction;

    final String who = interaction.personDisplayName ?? interaction.interactionTypeDisplay;

    return '$who · ${OverviewFormatters.relativeTime(
      interaction.occurredAt,
      locale,
    )}';
  }

  /// Разбивка на пары: [OverviewStatRow] держит две плитки одной высоты, а
  /// нечётный хвост добирается пустым слотом, чтобы последняя карточка не
  /// растянулась на всю ширину.
  List<Widget> _buildRows(
    List<FamilyGroupModel> groups,
    AppThemeColors color,
  ) {
    final List<Widget> rows = [];

    for (int i = 0; i < groups.length; i += 2) {
      final FamilyGroupModel left = groups[i];
      final FamilyGroupModel? right = i + 1 < groups.length ? groups[i + 1] : null;

      if (rows.isNotEmpty) rows.add(SizedBox(height: 12.h));

      rows.add(
        OverviewStatRow(
          left: _card(left, i, color),
          right: right == null ? const SizedBox.shrink() : _card(right, i + 1, color),
        ),
      );
    }

    return rows;
  }

  Widget _card(FamilyGroupModel group, int index, AppThemeColors color) {
    return FamilyCard(
      title: group.name,
      percent: '${group.interactionScore}%',
      bgColor: FamilyGroupVisuals.colorAt(index, color),
      icon: FamilyGroupVisuals.iconFor(group.icon).svg(),
    );
  }
}
