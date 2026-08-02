import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notification/notification.dart';

/// Карточка уведомления: сверху иконка и время, снизу заголовок и описание.
///
/// Контейнер повторяет `SessionCard` из leisure_relaxation, чтобы списки в
/// разных модулях выглядели одинаково.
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
    final textStyle = context.themes.textStyles.body;
    final locale = context.notificationLocale;
    final icon = Assets.icons;

    final createdAt = notification.createdAt;
    final title = notification.title.trim();
    final subtitle = notification.subtitle?.trim();

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CommonContainer(
        width: double.infinity,
        borderRadius: 16.r,
        // Непрочитанное выделяем зелёной рамкой; у прочитанного она прозрачная,
        // как у SessionCard.
        borderColor:
            notification.isRead ? colors.colorTransparent.transparent : colors.containerColors.greenBorderColor,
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
                  icon.icBell.svg(
                    width: 17.w,
                    height: 17.w,
                  ),
                  SizedBox(width: 6.w),
                  if (createdAt != null)
                    Expanded(
                      child: Text(
                        DateFormat('HH:mm').format(createdAt.toLocal()),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle.sfLBody14.copyWith(
                          color: colors.textColors.textStrong950,
                        ),
                      ),
                    )
                  else
                    const Spacer(),
                  SizedBox(width: 8.w),
                  Text(
                    notification.isRead ? locale.read : locale.unread,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle.cDMBody14.copyWith(
                      color: notification.isRead ? colors.textColors.textGrey500 : colors.textColors.textBrand900,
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
              if (subtitle != null && subtitle.isNotEmpty)
                Text(
                  subtitle,
                  style: textStyle.sfRBody14.copyWith(
                    color: colors.textColors.textHintOldSilver,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
