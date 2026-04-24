import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ActionInfo extends StatelessWidget {
  const ActionInfo({
    super.key,
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.category,
    required this.subCategory,
    required this.status,
    required this.duration,
    required this.back,
    this.description,
  });

  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final String category;
  final String subCategory;
  final String status;
  final String duration;
  final VoidCallback back;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    Widget buildRow(String label, String value) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: textStyle.body.sbBody12.copyWith(
                color: color.textColors.textDarkPastelGreen,
              ),
            ),
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: textStyle.body.mBody12.copyWith(
                  color: color.textColors.textWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              title,
              style: textStyle.heading.sbHead20.copyWith(
                color: color.textColors.textWhite,
              ),
            ),
          ),
          if (description != null) ...[
            SizedBox(height: 12.h),
            Center(
              child: Text(
                description!,
                style: textStyle.heading.sbHead16.copyWith(
                  color: color.textColors.textWhite,
                ),
              ),
            ),
          ],
          SizedBox(height: 20.h),
          buildRow("Category:", category),
          buildRow("Subcategory:", subCategory),
          buildRow(
            "Start:",
            "${Formatter.shortDateFormat.format(startTime)} ${Formatter.hoursDateFormat.format(startTime)}",
          ),
          buildRow(
            "End:",
            "${Formatter.shortDateFormat.format(endTime)} ${Formatter.hoursDateFormat.format(endTime)}",
          ),
          buildRow("Duration:", Formatter.cutAfterDot(duration)),
          buildRow("Status:", status),
          SizedBox(height: 20.h),
          Align(
            alignment: Alignment.center,
            child: CustomButton(
              onPressed: back,
              borderRadius: 8.r,
              buttonColor: color.button.bgPrimary,
              height: 40.h,
              width: 90.w,
              child: Text(
                'Close',
                style: textStyle.body.mBody14,
              ),
            ),
          )
        ],
      ),
    );
  }
}
