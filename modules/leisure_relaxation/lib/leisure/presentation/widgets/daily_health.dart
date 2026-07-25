import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class DailyHealth extends StatefulWidget {
  const DailyHealth({
    super.key,
    this.onAddPastActivity,
    this.onMore,
  });

  final VoidCallback? onAddPastActivity;

  /// Opens the full activity list.
  final VoidCallback? onMore;

  /// How many cards the preview shows.
  static const int previewLimit = 2;

  @override
  State<DailyHealth> createState() => _DailyHealthState();
}

class _DailyHealthState extends State<DailyHealth> {
  ActivityFilter _filter = ActivityFilter.all;

  void _onFilterChanged(ActivityFilter filter) {
    if (_filter == filter) return;
    setState(() => _filter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              locale.dailyHealth,
              style: textStyle.heading.cDSBHead30.copyWith(
                color: colors.textColors.textDark200,
              ),
            ),
            GestureDetector(
              onTap: widget.onAddPastActivity,
              behavior: HitTestBehavior.opaque,
              child: Text(
                locale.addPastActivity,
                style: textStyle.body.sfRBody14.copyWith(
                  color: colors.textColors.textGray600,
                ),
              ),
            ),
          ],
        ),
        ActivitiesFilterBar(
          selected: _filter,
          onChanged: _onFilterChanged,
        ),
        LeisureActivities(
          filter: _filter,
          limit: DailyHealth.previewLimit,
        ),
        // «More» скрываем на ошибке и на пустом списке: вести на экран,
        // где нечего показать, смысла нет.
        if (widget.onMore != null)
          BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
            builder: (context, state) {
              if (!LeisureActivities.hasContent(state, _filter)) {
                return const SizedBox.shrink();
              }
              return CustomButton(
                onPressed: widget.onMore,
                width: double.infinity,
                height: 56.h,
                borderRadius: 100.r,
                buttonColor: colors.bgColors.bgWeak50,
                child: Text(
                  locale.more,
                  style: textStyle.body.sfMBody16.copyWith(
                    color: colors.textColors.textDark200,
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
