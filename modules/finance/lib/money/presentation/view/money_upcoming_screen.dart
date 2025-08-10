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
