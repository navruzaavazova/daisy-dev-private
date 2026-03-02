import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyUpcomingScreen extends StatelessWidget {
  const MoneyUpcomingScreen({
    super.key,
    required this.router,
  });
  final MoneyUpcomingRouter router;
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      body: Padding(
        padding: EdgeInsets.all(
          10.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10.h,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 13.w),
              child: Text(
                '${locale.allUpcomingExpenses}:',
                style: textStyle.body.sbBody14,
              ),
            ),
            MoneyUpcomingActivity(
              category: 'Home',
              days: '4',
              title: 'Pay for rent',
              onTap: () {},
              description:
                  'Accidentally drove through a red light, need to separatethe workload at work',
              amount: 1500,
              isRepetitive: true,
              date: '16/08/2025',
            ),
            MoneyUpcomingActivity(
              category: 'Other',
              days: '6',
              title: 'Pay a fine',
              onTap: () {},
              description:
                  'Accidentally drove through a red light, need to separate the workload at work',
              amount: 300,
              isRepetitive: true,
              date: '20/08/2025',
            ),
            MoneyUpcomingActivity(
              category: 'Family',
              days: '4',
              title: 'Trip with family',
              onTap: () {},
              description:
                  'Last time we had such a great picnic that we planned another one',
              amount: 700,
              isRepetitive: true,
              date: '11/08/2025',
            ),
          ],
        ),
      ),
    );
  }
}
