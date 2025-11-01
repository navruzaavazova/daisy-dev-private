import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureLatestActivities extends StatelessWidget {
  const LeisureLatestActivities({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    return Column(
      spacing: 5.h,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 15.w,
          ),
          child: TextRow(
            leftText: locale.latestActivity,
            rightText: locale.allActivity,
            onTap: onTap,
          ),
        ),
        LeisureLastActivity(
          category: locale.activeRest,
          days: '1 hour',
          title: 'A walk in the park',
          duration: "01:12:32",
        ),
        LeisureLastActivity(
          category: locale.activeRest,
          days: '1 hour',
          title: 'A walk in the park',
          duration: "01:12:32",
        ),
        LeisureLastActivity(
          category: locale.activeRest,
          days: '1 hour',
          title: 'A walk in the park',
          duration: "01:12:32",
        ),
        LeisureAddActivity(),

      ],
    );
  }
}
