import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Карточка сессии отдыха: время, тип и заголовок.
class SessionCard extends StatelessWidget {
  const SessionCard({
    super.key,
    required this.session,
    this.onTap,
  });

  final RelaxationSessionModel session;
  final VoidCallback? onTap;

  /// "2:30 PM To 3:30 PM", либо только начало, если конца нет.
  ///
  /// Relaxation API отдаёт честный UTC (в отличие от старых активностей),
  /// поэтому переводим в локальную зону.
  String _timeRange(String separator) {
    final start = session.startTime;
    if (start == null) return '';
    final startText = Formatter.hMmA.format(start.toLocal());
    final end = session.endTime;
    if (end == null) return startText;
    return '$startText $separator ${Formatter.hMmA.format(end.toLocal())}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles.body;
    final locale = context.appLocale;
    final icon = Assets.icons;

    final timeRange = _timeRange(locale.to);
    final title = session.title?.trim() ?? '';

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CommonContainer(
        width: double.infinity,
        borderRadius: 16.r,
        borderColor: colors.colorTransparent.transparent,
        bgColor: colors.bgColors.bgWhite,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 15.w,
            vertical: 17.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [
              Row(
                children: [
                  if (timeRange.isNotEmpty) ...[
                    icon.timeAi.svg(
                      width: 17.w,
                      height: 17.w,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        timeRange,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle.sfLBody14.copyWith(
                          color: colors.textColors.textStrong950,
                        ),
                      ),
                    ),
                  ],
                  SizedBox(width: 8.w),
                  Text(
                    session.kindDisplay,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle.cDMBody14.copyWith(
                      color: colors.textColors.textBrand700,
                    ),
                  ),
                ],
              ),
              if (title.isNotEmpty)
                Text(
                  title,
                  style: textStyle.cDMBody16.copyWith(
                    color: colors.textColors.textDark200,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
