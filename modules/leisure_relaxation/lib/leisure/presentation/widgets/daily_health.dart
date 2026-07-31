import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Превью последних сессий отдыха с чипсами по типу.
///
/// Данные уже лежат в стейте экрана (`recent_sessions` из dashboard), поэтому
/// фильтрация здесь клиентская и своего блока виджету не нужно.
class DailyHealth extends StatefulWidget {
  const DailyHealth({
    super.key,
    required this.sessions,
    this.onAddPastActivity,
    this.onMore,
  });

  final List<RelaxationSessionModel> sessions;

  final VoidCallback? onAddPastActivity;

  /// Opens the full session list.
  final VoidCallback? onMore;

  /// How many cards the preview shows.
  static const int previewLimit = 2;

  @override
  State<DailyHealth> createState() => _DailyHealthState();
}

class _DailyHealthState extends State<DailyHealth> {
  RelaxationFilter _filter = RelaxationFilter.all;

  void _onFilterChanged(RelaxationFilter filter) {
    if (_filter == filter) return;
    setState(() => _filter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;

    final filtered = widget.sessions.where((session) => _filter.matches(session.kind)).toList();
    final visible =
        filtered.length > DailyHealth.previewLimit ? filtered.sublist(0, DailyHealth.previewLimit) : filtered;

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
        RelaxationFilterBar(
          selected: _filter,
          onChanged: _onFilterChanged,
        ),
        if (visible.isEmpty)
          const SessionsEmpty()
        else
          Column(
            spacing: 12.h,
            children: [
              ...visible.map((session) => SessionCard(session: session)),
            ],
          ),
        if (widget.onMore != null && filtered.isNotEmpty)
          CustomButton(
            onPressed: widget.onMore,
            width: double.infinity,
            height: 56.h,
            borderRadius: 100.r,
            buttonColor: colors.bgColors.bgWeak50,
            child: Text(
              locale.more,
              style: textStyle.body.sfRBody18.copyWith(
                color: colors.textColors.textDark200,
              ),
            ),
          ),
      ],
    );
  }
}
