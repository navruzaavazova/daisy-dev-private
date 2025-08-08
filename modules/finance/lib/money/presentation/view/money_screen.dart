import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyScreen extends StatelessWidget {
  const MoneyScreen({
    super.key,
    required this.router,
  });
  final MoneyRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgCadmiumGreen,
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
          spacing: 10.h,
          children: [
            CommonContainer(
              borderRadius: 15.r,
              borderColor: color.containerColors.pastelBgColor.withValues(
                alpha: 0.7,
              ),
              bgColor: color.containerColors.bgColor,
              child: FinancialDashboard(
                navigateToAllTransaction: () =>
                    router.navigateToTransaction(context),
              ),
            ),
            UpcomingWidget(
              navigateToAllUpcoming: () => router.navigateToUpcoming(context),
            ),
            FinancialGoalsWidget(navigateToGoals: (){})
          ],
        ),
      ),
    );
  }
}
