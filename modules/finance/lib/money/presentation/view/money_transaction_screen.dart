import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyTransactionScreen extends StatelessWidget {
  const MoneyTransactionScreen({super.key, required this.router});
  final MoneyTransactionRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      appBar: CustomAppBar(
        title: locale.finance,
        avatar: CustomAvatar(
          onTap: () => router.navigateToProfile(context),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 1.5,
          imageUrl:
              'https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D',
        ),
        leftIconPress: () => router.navigateToBack(context),
        leftIcon: asset.backMain.svg(width: 17, height: 16),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.moneyIcon.svg(
          width: 21.w,
          height: 21.h,
        ),
      ),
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
              date: '11/08/2025', percentage: 35,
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
