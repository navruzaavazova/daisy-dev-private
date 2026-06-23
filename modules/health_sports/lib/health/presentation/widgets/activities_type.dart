import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class _ActivityData {
  const _ActivityData({
    required this.index,
    required this.icon,
    required this.deviceName,
    required this.title,
    required this.smallText,
    required this.dialogTitle,
    required this.records,
    this.subTitle,
    this.durationText = '',
    this.iconBgColor,
  });

  final int index;
  final SvgGenImage icon;
  final String deviceName;
  final String title;
  final String smallText;
  final String dialogTitle;
  final List<NativeActivityRecordItem> records;
  final String? subTitle;
  final String durationText;
  final Color? iconBgColor;
}

class ActivitiesType extends StatefulWidget {
  const ActivitiesType({super.key, this.nativeActivities});

  /// Если задано — виджет работает в native-режиме: строит карточки из
  /// данных устройства (Apple Health / Google Fit) и не обращается к
  /// [GetActivitiesBloc]. Иначе — backend-режим (активности с сервера).
  final List<NativeActivityGroup>? nativeActivities;

  @override
  State<ActivitiesType> createState() => _ActivitiesTypeState();
}

class _ActivitiesTypeState extends State<ActivitiesType> {
  static const _animationDuration = Duration(milliseconds: 320);
  static const _animationCurve = Curves.easeInOutCubic;

  int _selectedIndex = 0;

  bool get _isNativeMode => widget.nativeActivities != null;

  @override
  void initState() {
    super.initState();
    if (_isNativeMode) return;
    Future.microtask(() {
      if (!mounted) return;
      final now = DateTime.now();
      context.read<GetActivitiesBloc>().add(FetchActivitiesEvent(
            page: 1,
            pageSize: 20,
            startDate: DateTime(now.year, now.month, now.day),
            endDate: DateTime(now.year, now.month, now.day, 23, 59, 59),
            includeHealthRecords: true,
          ));
    });
  }

  @override
  void didUpdateWidget(covariant ActivitiesType oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Сброс выбора при переключении источника, чтобы индекс не залипал.
    if (oldWidget.nativeActivities != widget.nativeActivities) {
      _selectedIndex = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;

    if (_isNativeMode) {
      final groups = widget.nativeActivities ?? const [];
      if (groups.isEmpty) return const SizedBox.shrink();

      final dataList =
          groups.asMap().entries.map((e) => _buildNativeActivityData(e.key, e.value, color, icon)).toList();

      return _buildCards(dataList, textStyle, color);
    }

    return BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
      builder: (context, state) {
        if (state.status == Statuses.loading || state.status == Statuses.initial) {
          return SizedBox(
            height: 76.h,
            child: Center(
              child: CircularProgressIndicator(
                color: color.button.bgSecondary,
                strokeWidth: 2,
              ),
            ),
          );
        }

        final results = state.activities?.results ?? [];
        if (results.isEmpty) return const SizedBox.shrink();

        final dataList = results.asMap().entries.map((entry) {
          return _buildActivityData(entry.key, entry.value, color, icon);
        }).toList();

        return _buildCards(dataList, textStyle, color);
      },
    );
  }

  Widget _buildCards(
    List<_ActivityData> dataList,
    AppThemeTextStyles textStyle,
    AppThemeColors color,
  ) {
    final safeIndex = _selectedIndex.clamp(0, dataList.length - 1);
    final selectedActivity = dataList[safeIndex];
    final smallActivities = dataList.asMap().entries.where((e) => e.key != safeIndex).map((e) => e.value).toList();

    return Column(
      spacing: 13.h,
      children: [
        AnimatedSwitcher(
          duration: _animationDuration,
          switchInCurve: _animationCurve,
          switchOutCurve: _animationCurve,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.center,
              children: [
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            );
          },
          transitionBuilder: (child, animation) {
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: _animationCurve,
            );
            return FadeTransition(
              opacity: curvedAnimation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.96, end: 1).animate(curvedAnimation),
                child: child,
              ),
            );
          },
          child: _LargeActivityCard(
            key: ValueKey(selectedActivity.index),
            activity: selectedActivity,
            onChevronTap: () => _showHealthRecordsDialog(context, selectedActivity),
            textStyle: textStyle,
            color: color,
          ),
        ),
        if (smallActivities.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 8.w,
              mainAxisAlignment: MainAxisAlignment.start,
              children: smallActivities.map((data) {
                return AnimatedSwitcher(
                  duration: _animationDuration,
                  switchInCurve: _animationCurve,
                  switchOutCurve: _animationCurve,
                  transitionBuilder: (child, animation) {
                    final curvedAnimation = CurvedAnimation(
                      parent: animation,
                      curve: _animationCurve,
                    );
                    return FadeTransition(
                      opacity: curvedAnimation,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.88, end: 1).animate(curvedAnimation),
                        child: child,
                      ),
                    );
                  },
                  child: _SmallActivityCard(
                    key: ValueKey(data.index),
                    activity: data,
                    onTap: () => _selectActivity(data.index),
                    textStyle: textStyle,
                    color: color,
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  void _selectActivity(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  _ActivityData _buildActivityData(
    int index,
    ActivityResponseModel activity,
    AppThemeColors color,
    $AssetsIconsGen icon,
  ) {
    final records = activity.healthRecords;
    final firstRecord = (records != null && records.isNotEmpty) ? records.first : null;

    final value = firstRecord != null
        ? (firstRecord.value % 1 == 0 ? firstRecord.value.toStringAsFixed(0) : firstRecord.value.toStringAsFixed(1))
        : '';
    final unit = firstRecord?.unitDisplay ?? firstRecord?.unit ?? '';
    final deviceName = firstRecord?.sourceDisplay ?? '';

    final titleSuffix = value.isNotEmpty ? '$value $unit' : '';
    final title = (activity.title ?? '').trim();

    final dialogRecords = (records ?? const <ActivityHealthRecordModel>[])
        .map((r) => NativeActivityRecordItem(
              valueText: r.value % 1 == 0 ? r.value.toStringAsFixed(0) : r.value.toStringAsFixed(1),
              unit: r.unitDisplay,
            ))
        .toList();

    return _ActivityData(
      index: index,
      icon: _iconForSubCategory(activity.subCategoryDisplay, icon),
      iconBgColor: _bgColorForSubCategory(activity.subCategoryDisplay, color),
      deviceName: deviceName,
      title: title,
      subTitle: titleSuffix,
      durationText: _formatDurationSeconds(activity.durationSeconds),
      smallText: activity.subCategoryDisplay,
      dialogTitle: activity.title ?? activity.subCategoryDisplay,
      records: dialogRecords,
    );
  }

  _ActivityData _buildNativeActivityData(
    int index,
    NativeActivityGroup group,
    AppThemeColors color,
    $AssetsIconsGen icon,
  ) {
    final unitSuffix = group.unit.isNotEmpty ? ' ${group.unit}' : '';
    return _ActivityData(
      index: index,
      icon: _iconForSubCategory(group.key, icon),
      iconBgColor: _bgColorForSubCategory(group.key, color),
      deviceName: '',
      title: group.title,
      subTitle: '${group.valueText}$unitSuffix',
      durationText: group.durationText,
      smallText: group.title,
      dialogTitle: group.title,
      records: group.records,
    );
  }

  SvgGenImage _iconForSubCategory(String subCat, $AssetsIconsGen icons) {
    final lower = subCat.toLowerCase();
    if (lower.contains('workout') ||
        lower.contains('activity') ||
        lower.contains('strength') ||
        lower.contains('hiit') ||
        lower.contains('team')) {
      return icons.icDumbbell;
    }
    if (lower.contains('nutrition') || lower.contains('calorie')) {
      return icons.icFire2;
    }
    if (lower.contains('heart')) {
      return icons.icHeart;
    }
    if (lower.contains('yoga') ||
        lower.contains('sleep') ||
        lower.contains('meditation') ||
        lower.contains('mobility') ||
        lower.contains('stretch') ||
        lower.contains('recovery') ||
        lower.contains('battery') ||
        lower.contains('respiratory') ||
        lower.contains('blood')) {
      return icons.icYoga;
    }
    return icons.icRunning;
  }

  Color? _bgColorForSubCategory(String subCat, AppThemeColors color) {
    final lower = subCat.toLowerCase();
    if (lower.contains('workout') ||
        lower.contains('activity') ||
        lower.contains('strength') ||
        lower.contains('hiit') ||
        lower.contains('team')) {
      return color.button.blue100;
    }
    if (lower.contains('nutrition') || lower.contains('calorie')) {
      return color.button.teal200;
    }
    if (lower.contains('yoga') ||
        lower.contains('sleep') ||
        lower.contains('meditation') ||
        lower.contains('mobility') ||
        lower.contains('stretch') ||
        lower.contains('recovery') ||
        lower.contains('battery') ||
        lower.contains('respiratory') ||
        lower.contains('blood') ||
        lower.contains('heart')) {
      return color.button.brown100;
    }
    return null;
  }

  // Нормализует единицу измерения для диалога: метры -> "meters", мили -> "mi",
  // остальное отдаём как есть (unitDisplay с бэка).
  String _formatRecordUnit(String unit) {
    switch (unit.trim().toLowerCase()) {
      case 'meters':
      case 'meter':
      case 'metre':
      case 'metres':
      case 'm':
      case 'met':
        return 'meters';
      case 'mi':
      case 'mile':
      case 'miles':
        return 'mi';
      default:
        return unit;
    }
  }

  // Длительность активности: "1 h 15 min" при >= часа, иначе "15 min 30 sec".
  String _formatDurationSeconds(int? seconds) {
    final total = seconds ?? 0;
    if (total <= 0) return '';
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    final s = total % 60;
    if (h > 0) {
      return m > 0 ? '$h h $m min' : '$h h';
    }
    if (m > 0) {
      return s > 0 ? '$m min $s sec' : '$m min';
    }
    return '$s sec';
  }

  void _showHealthRecordsDialog(BuildContext context, _ActivityData data) {
    final records = data.records;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: color.bgColors.bgWhite,
        title: Text(
          'HealthRecords of "${data.dialogTitle}":',
          style: textStyle.body.oRBody14.copyWith(
            color: color.textColors.textStrong950,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: records.isEmpty
            ? Text(
                'No records',
                style: textStyle.body.oRBody14.copyWith(
                  color: color.textColors.textSub600,
                ),
              )
            : SizedBox(
                width: double.maxFinite,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 320.h),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: records.length,
                    itemBuilder: (context, index) {
                      final number = index + 1;
                      final r = records[index];
                      final unit = _formatRecordUnit(r.unit);
                      final unitSuffix = unit.isNotEmpty ? ' $unit' : '';
                      // Для native показываем интервал времени замера, для backend —
                      // обычную подпись "Record" (времени там нет).
                      final label = (r.timeText != null && r.timeText!.isNotEmpty) ? r.timeText! : 'Record';
                      return Padding(
                        padding: EdgeInsets.only(bottom: 4.h),
                        child: Text(
                          '$number. $label = ${r.valueText}$unitSuffix',
                          style: textStyle.body.oRBody14.copyWith(
                            color: color.textColors.textSub600,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'OK',
              style: textStyle.body.oRBody14.copyWith(
                color: color.textColors.textStrong950,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LargeActivityCard extends StatelessWidget {
  const _LargeActivityCard({
    super.key,
    required this.activity,
    required this.onChevronTap,
    required this.textStyle,
    required this.color,
  });

  final _ActivityData activity;
  final VoidCallback onChevronTap;
  final AppThemeTextStyles textStyle;
  final AppThemeColors color;

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;
    return CommonContainer(
      borderRadius: 26.5.r,
      width: double.infinity,
      height: 76.h,
      borderColor: color.button.strokeSoft200,
      bgColor: color.button.bgSub300,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 13.5.h),
        child: Row(
          children: [
            FitIcon(
              size: 24.w,
              borderRadius: 24.5.r,
              icon: activity.icon,
              padding: 12.5.w,
              bgColor: activity.iconBgColor,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    activity.durationText.isNotEmpty ? activity.durationText : (activity.subTitle ?? ''),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle.body.oRBody12.copyWith(
                      color: color.textColors.textGray600,
                    ),
                  ),
                  Text(
                    '${activity.title}: ${activity.subTitle ?? ''}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle.body.oRBody14.copyWith(
                      color: color.textColors.textStrong950,
                    ),
                  ),
                ],
              ),
            ),
            if (activity.deviceName.isNotEmpty)
              Text(
                activity.deviceName,
                style: textStyle.body.oRBody14.copyWith(
                  color: color.textColors.textSub600,
                ),
              ),
            GestureDetector(
              onTap: onChevronTap,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: icon.chevronRight.svg(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallActivityCard extends StatelessWidget {
  const _SmallActivityCard({
    super.key,
    required this.activity,
    required this.onTap,
    required this.textStyle,
    required this.color,
  });

  final _ActivityData activity;
  final VoidCallback onTap;
  final AppThemeTextStyles textStyle;
  final AppThemeColors color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CommonContainer(
        borderRadius: 26.5,
        width: 105.w,
        borderColor: color.button.strokeSoft200,
        bgColor: color.button.bgSub,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
          child: Row(
            spacing: 10.w,
            children: [
              FitIcon(
                icon: activity.icon,
                size: 14.7.w,
                padding: 10.6.w,
                bgColor: activity.iconBgColor,
              ),
              Flexible(
                child: Text(
                  activity.smallText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle.body.oRBody14.copyWith(
                    color: color.textColors.textStrong950,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
