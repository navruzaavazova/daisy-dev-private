import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:health_sports/localization/generated/localization.dart'
    as health_l10n;

enum _ActivityType {
  running,
  workout,
  kcal,
  yoga,
}

class _ActivityData {
  const _ActivityData({
    required this.type,
    required this.icon,
    required this.time,
    required this.title,
    required this.smallText,
    this.iconBgColor,
  });

  final _ActivityType type;
  final SvgGenImage icon;
  final String time;
  final String title;
  final String smallText;
  final Color? iconBgColor;
}

class ActivitiesType extends StatefulWidget {
  const ActivitiesType({
    super.key,
    required this.runningTime,
    required this.runningValue,
    required this.runningUnit,
    required this.workOutTime,
    required this.workOutValue,
    required this.workOutUnit,
    required this.relaxValue,
    required this.relaxUnit,
    required this.kcalValue,
    required this.deviceName,
  });
  final String runningTime;
  final String runningValue;
  final String runningUnit;
  final String workOutTime;
  final String workOutValue;
  final String workOutUnit;
  final String relaxValue;
  final String relaxUnit;
  final String kcalValue;
  final String deviceName;

  @override
  State<ActivitiesType> createState() => _ActivitiesTypeState();
}

class _ActivitiesTypeState extends State<ActivitiesType> {
  static const _animationDuration = Duration(milliseconds: 320);
  static const _animationCurve = Curves.easeInOutCubic;

  _ActivityType _selectedActivity = _ActivityType.running;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    final selectedActivity = _dataForType(
      _selectedActivity,
      color: color,
      locale: locale,
      icon: icon,
    );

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
                scale: Tween<double>(begin: 0.96, end: 1).animate(
                  curvedAnimation,
                ),
                child: child,
              ),
            );
          },
          child: _LargeActivityCard(
            key: ValueKey(selectedActivity.type),
            activity: selectedActivity,
            deviceName: widget.deviceName,
            textStyle: textStyle,
            color: color,
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _smallActivityTypes.map((type) {
            final activity = _dataForType(
              type,
              color: color,
              locale: locale,
              icon: icon,
            );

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
                    scale: Tween<double>(begin: 0.88, end: 1).animate(
                      curvedAnimation,
                    ),
                    child: child,
                  ),
                );
              },
              child: _SmallActivityCard(
                key: ValueKey(activity.type),
                activity: activity,
                canSelect: true,
                onTap: () => _selectActivity(activity.type),
                textStyle: textStyle,
                color: color,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  List<_ActivityType> get _smallActivityTypes {
    switch (_selectedActivity) {
      case _ActivityType.running:
        return const [
          _ActivityType.workout,
          _ActivityType.kcal,
          _ActivityType.yoga,
        ];
      case _ActivityType.workout:
        return const [
          _ActivityType.running,
          _ActivityType.kcal,
          _ActivityType.yoga,
        ];
      case _ActivityType.yoga:
        return const [
          _ActivityType.workout,
          _ActivityType.kcal,
          _ActivityType.running,
        ];
      case _ActivityType.kcal:
        return const [
          _ActivityType.workout,
          _ActivityType.running,
          _ActivityType.yoga,
        ];
    }
  }

  void _selectActivity(_ActivityType type) {
    if (type == _selectedActivity) {
      return;
    }

    setState(() {
      _selectedActivity = type;
    });
  }

  _ActivityData _dataForType(
    _ActivityType type, {
    required AppThemeColors color,
    required health_l10n.L10n locale,
    required $AssetsIconsGen icon,
  }) {
    switch (type) {
      case _ActivityType.running:
        return _ActivityData(
          type: type,
          icon: icon.icRunning,
          time: widget.runningTime,
          title:
              '${locale.basicRun}. ${widget.runningValue} ${widget.runningUnit}',
          smallText: widget.runningTime,
        );
      case _ActivityType.workout:
        return _ActivityData(
          type: type,
          icon: icon.icDumbbell,
          time: widget.workOutTime,
          title:
              '${locale.workout}. ${widget.workOutValue} ${widget.workOutUnit}',
          smallText: widget.workOutTime,
          iconBgColor: color.button.blue100,
        );
      case _ActivityType.kcal:
        return _ActivityData(
          type: type,
          icon: icon.icFire2,
          time: locale.kcalBurned,
          title: '${widget.kcalValue} ${locale.kCal}',
          smallText: widget.kcalValue,
          iconBgColor: color.button.teal200,
        );
      case _ActivityType.yoga:
        return _ActivityData(
          type: type,
          icon: icon.icYoga,
          time: widget.relaxValue,
          title: '${widget.relaxValue} ${widget.relaxUnit}'.trim(),
          smallText: widget.relaxValue,
          iconBgColor: color.button.brown100,
        );
    }
  }
}

class _LargeActivityCard extends StatelessWidget {
  const _LargeActivityCard({
    super.key,
    required this.activity,
    required this.deviceName,
    required this.textStyle,
    required this.color,
  });

  final _ActivityData activity;
  final String deviceName;
  final AppThemeTextStyles textStyle;
  final AppThemeColors color;

  @override
  Widget build(BuildContext context) {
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
            SizedBox(
              width: 10.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.time,
                  style: textStyle.body.oRBody14.copyWith(
                    color: color.textColors.textSub600,
                  ),
                ),
                Text(
                  activity.title,
                  style: textStyle.body.oRBody14.copyWith(
                    color: color.textColors.textStrong950,
                  ),
                ),
              ],
            ),
            Spacer(),
            Text(
              deviceName,
              style: textStyle.body.oRBody14.copyWith(
                color: color.textColors.textSub600,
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
    required this.canSelect,
    required this.onTap,
    required this.textStyle,
    required this.color,
  });

  final _ActivityData activity;
  final bool canSelect;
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
        borderColor: color.colorTransparent.transparent,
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
