import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class ActivityCard extends StatelessWidget {
  const ActivityCard({
    super.key,
    required this.activity,
    this.onTap,
  });

  final ActivityResponseModel activity;
  final VoidCallback? onTap;

  /// "2:30 PM To 3:30 PM", либо только начало, если конца нет.
  ///
  /// Время печатается как пришло, без `toLocal()`: бэк хранит и отдаёт
  /// «настенное» время активности (то, что выбрал пользователь), но помечает
  /// его как UTC. Перевод в локальную зону сдвигал показания на смещение
  /// пояса — в Ташкенте на +5 часов.
  String _timeRange(String separator) {
    final start = activity.startTime;
    if (start == null) return '';
    final startText = Formatter.hMmA.format(start);
    final end = activity.endTime;
    if (end == null) return startText;
    return '$startText $separator ${Formatter.hMmA.format(end)}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles.body;
    final locale = context.appLocale;
    final icon = Assets.icons;

    final timeRange = _timeRange(locale.to);
    final title = activity.title?.trim() ?? '';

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
            horizontal: 16.w,
            vertical: 14.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [
              Row(
                children: [
                  if (timeRange.isNotEmpty) ...[
                    icon.clocky.svg(
                      width: 16.w,
                      height: 16.w,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        timeRange,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle.sfRBody14.copyWith(
                          color: colors.textColors.textGray600,
                        ),
                      ),
                    ),
                  ],
                  SizedBox(width: 8.w),
                  Text(
                    activity.subCategoryDisplay,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle.sfMBody14.copyWith(
                      color: colors.textColors.textDarkPastelGreen,
                    ),
                  ),
                ],
              ),
              if (title.isNotEmpty)
                Text(
                  title,
                  style: textStyle.sfMBody16.copyWith(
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
