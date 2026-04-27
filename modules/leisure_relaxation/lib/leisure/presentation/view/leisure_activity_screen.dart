import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureActivityScreen extends StatelessWidget {
  const LeisureActivityScreen({
    super.key,
    required this.router,
  });
  final LeisureActivityRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 25.h,
          horizontal: 10.w,
        ),
        child: Column(
          spacing: 10.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 13.w),
              child: Text(
                "${locale.allActivity}:",
                style: textStyle.body.sbBody14,
              ),
            ),
            LeisureActivity(
              category: 'Active rest (20%)',
              days: '1 hour',
              title: 'A walk in the park',
              duration: '01:12:32',
              onTap: () {},
              description: 'I had a wonderful walk in the park, I rebooted',
            ),
            LeisureActivity(
                category: 'Passive rest (60%)',
                days: '1 hour',
                title: 'Watched YouTube',
                duration: '02:32:15',
                onTap: () {},
                description:
                    'I was so exhausted and tired that I just wanted to watch a video about car restoration'),
            LeisureActivity(
                category: 'Active rest (20%)',
                days: '1 hour',
                title: 'A walk in the park',
                duration: '01:12:32',
                onTap: () {},
                description: 'I had a wonderful walk in the park, I rebooted'),
          ],
        ),
      ),
    );
  }
}
