import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notification/notification.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    required this.notification,
    this.onTap,
    super.key,
  });

  final NotificationModel notification;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final createdAt = notification.createdAt;

    return GestureDetector(
      onTap: onTap,
      child: CommonContainer(
        borderRadius: 15.r,
        width: double.infinity,
        borderColor: notification.isRead
            ? colors.containerColors.bgColor
            : colors.containerColors.greenBorderColor,
        bgColor: colors.containerColors.bgColor,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 15.w,
            vertical: 14.h,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12.w,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Assets.icons.icBell.svg(
                  width: 18.w,
                  height: 18.h,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6.h,
                  children: [
                    Text(
                      notification.title,
                      style: textStyles.body.sbBody16,
                    ),
                    if (notification.subtitle case final subtitle?)
                      Text(
                        subtitle,
                        style: textStyles.body.rBody14.copyWith(
                          color: colors.textColors.textHintOldSilver,
                        ),
                      ),
                    if (createdAt != null)
                      Text(
                        DateFormat('HH:mm').format(createdAt.toLocal()),
                        style: textStyles.body.rBody12.copyWith(
                          color: colors.textColors.textHintOldSilver,
                        ),
                      ),
                  ],
                ),
              ),
              if (!notification.isRead)
                Container(
                  margin: EdgeInsets.only(top: 6.h),
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.containerColors.greenBorderColor,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
