import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class MeetupCard extends StatelessWidget {
  const MeetupCard({super.key, required this.onPlanMeetup});

  final VoidCallback onPlanMeetup;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.familyLocale;
    final textStyle = context.themes.textStyles;

    return CommonContainer(
      borderRadius: 15.r,
      borderColor: color.button.bgSecondary,
      bgColor: color.bgColors.bgSub,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(locale.meetup, style: textStyle.body.sbBody16),
                  SizedBox(height: 4.h),
                  Text(
                    locale.meetupDescription,
                    style: textStyle.body.rBody12.copyWith(
                      color: color.textColors.textGreyScale600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            GestureDetector(
              onTap: onPlanMeetup,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    locale.planMeetup,
                    style: textStyle.body.sbBody12,
                  ),
                  SizedBox(width: 2.w),
                  Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: color.textColors.textWarmBlack,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
