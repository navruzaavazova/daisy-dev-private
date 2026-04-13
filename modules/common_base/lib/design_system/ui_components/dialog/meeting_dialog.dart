import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MeetingDialog extends StatelessWidget {
  const MeetingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.commonLocale;

    return Material(
      color: color.colorTransparent.transparent,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 20.w,
              right: 28.w,
              bottom: 24.h,
            ),
            child: Column(
              spacing: 10.h,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.meetings,
                  style: textStyle.body.cDSBBody24.copyWith(
                    color: color.textColors.textWhite,
                  ),
                ),
                MeetingCard(
                  title: 'Meeting Details',
                  startFrom: '10:00 pm',
                  endTo: '11:00 pm',
                  date: '23rd Mar',
                  imageUrl1: '',
                  imageUrl2: '',
                  numberOfParticipants: '2',
                ),
                MeetingCard(
                  title: 'Meeting Details',
                  startFrom: '10:00 pm',
                  endTo: '11:00 pm',
                  date: '23rd Mar',
                  imageUrl1: '',
                  imageUrl2: '',
                  numberOfParticipants: '2',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
