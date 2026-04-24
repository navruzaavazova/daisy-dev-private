import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MeetingCard extends StatelessWidget {
  const MeetingCard({
    super.key,
    required this.title,
    required this.startFrom,
    required this.endTo,
    required this.date,
    this.imageUrl1,
    this.imageUrl2,
    this.numberOfParticipants,
  });
  final String title;
  final String startFrom;
  final String endTo;
  final String date;
  final String? imageUrl1;
  final String? imageUrl2;
  final String? numberOfParticipants;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;

    return CommonContainer(
      borderRadius: 16.r,
      borderColor: color.button.bgSecondary,
      bgColor: color.button.bgSecondary,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 17.h,
          vertical: 15.w,
        ),
        child: Column(
          spacing: 8.h,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 6.w,
              children: [
                icon.activityCloc.svg(
                  width: 15.w,
                  height: 15.h,
                ),
                Text("$startFrom To $endTo", style: textStyle.body.sfLBody14),
                SizedBox(width: 2.w),
                icon.activityDate.svg(
                  width: 16.w,
                  height: 16.h,
                ),
                Text(date, style: textStyle.body.sfLBody14),
                Spacer(),
                icon.activityCup.svg(
                  width: 16.w,
                  height: 16.h,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: textStyle.body.cDMBody24.copyWith(
                    color: color.textColors.textDark200,
                  ),
                ),
                Spacer(),
                AvatarsGroup(
                  url1: imageUrl1 ?? '',
                  url2: imageUrl2 ?? '',
                  count: numberOfParticipants != null
                      ? int.parse(numberOfParticipants!)
                      : 0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
