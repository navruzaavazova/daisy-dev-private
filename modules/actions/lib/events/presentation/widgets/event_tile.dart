import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class EventTile extends StatelessWidget {
  const EventTile({
    super.key,
    required this.title,
    required this.description,
    required this.toCreateActivity,
    required this.category,
    required this.status,
    required this.toEditRemoveEvent,
    required this.editRemove,
    required this.hasActivity,
    this.endTime,
  });
  final String title;
  final String description;
  final VoidCallback toCreateActivity;
  final String category;
  final String status;
  final DateTime? endTime;
  final String editRemove;
  final VoidCallback toEditRemoveEvent;
  final bool hasActivity;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Padding(
      padding: EdgeInsetsGeometry.only(
        top: 7.h,
        bottom: 12.h,
        left: 14.w,
        right: 14.w,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    category,
                    style: textStyle.body.sbBody12,
                  ),
                  SizedBox(
                    width: 26.w,
                  ),
                  Text(
                    status.toString(),
                    style: textStyle.body.mBody12.copyWith(
                      color: color.textColors.textWhite.withValues(
                        alpha: 0.5,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Text(
                    Formatter.shortDateFormat.format(endTime ?? DateTime.now()),
                    style: textStyle.body.mBody12.copyWith(
                      color: color.textColors.textWhite.withValues(
                        alpha: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  top: 3.h,
                  bottom: 5.h,
                ),
                child: Text(
                  title,
                  style: textStyle.body.sbBody16.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                ),
              ),
              SizedBox(
                width: 200.w,
                child: Text(
                  description,
                  style: textStyle.body.rBody12,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 7.h,
            children: [
              GestureDetector(
                onTap: hasActivity ? null : toCreateActivity,
                child: CommonContainer(
                  borderRadius: 8.r,
                  width: 37.w,
                  height: 37.h,
                  borderColor: color.colorTransparent.transparent,
                  bgColor: color.button.bgPrimary,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child:
                        hasActivity ? asset.iconDone.svg() : asset.plus.svg(),
                  ),
                ),
              ),
              GestureDetector(
                onTap: toEditRemoveEvent,
                child: Text(
                  editRemove,
                  style: textStyle.body.rBody12.copyWith(
                    color: color.textColors.textWhite.withValues(
                      alpha: 0.5,
                    ),
                    decoration: TextDecoration.underline,
                    decorationColor: color.textColors.textWhite.withValues(
                      alpha: 0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
