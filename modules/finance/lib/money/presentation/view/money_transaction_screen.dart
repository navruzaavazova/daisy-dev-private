import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyTransactionScreen extends StatelessWidget {
  const MoneyTransactionScreen({super.key, required this.router});
  final MoneyTransactionRouter router;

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
                '${locale.allTransaction}:',
                style: textStyle.body.sbBody14,
              ),
            ),
            MoneyTransactionActivity(
              category: 'Other',
              title: 'Buy a video game',
              description:
                  'There was a sale on steam and i wanted to spend the evening playing it',
              amount: 150,
              isRepetitive: false,
              date: '11/08/2025',
              percentage: 35,
            ),
            MoneyTransactionActivity(
              percentage: 15,
              category: 'Home',
              title: 'Buy a video game',
              description:
                  'There was a sale on steam and i wanted to spend the evening playing it',
              amount: 7000,
              isRepetitive: true,
              date: '11/08/2025',
            ),
            MoneyTransactionActivity(
              percentage: 25,
              category: 'Family',
              title: 'Trip with family',
              description:
                  'There was a sale on steam and i wanted to spend the evening playing it',
              amount: 150,
              isRepetitive: false,
              date: '11/08/2025',
            ),
            MoneyTransactionActivity(
              percentage: 25,
              category: 'Food',
              title: 'Dinner',
              description:
                  'Found a great place with healthy and balanced lunches',
              amount: 150,
              isRepetitive: true,
              date: '11/08/2025',
            ),
          ],
        ),
      ),
    );
  }
}
