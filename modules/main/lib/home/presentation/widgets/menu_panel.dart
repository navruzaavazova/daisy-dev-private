import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class MenuPanel extends StatelessWidget {
  const MenuPanel({super.key, required this.router});
  final HomeRouter router;


  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final locale = context.mainLocale;
    return Drawer(
      backgroundColor: color.bgColors.bgWarmBlack,
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                children: [
                  MenuTile(
                    onTap: () => router.navigateToHistoryAndReports(context,
          ),
                    icon: asset.iconHistory.svg(color: color.button.bgSecondary),
                    title: locale.historyAndReports,
                    locked: true,
                  ),
                  MenuTile(
                    icon: asset.iconOperating.svg(color: color.button.bgSecondary),
                    title: locale.operatingPrinciples,
                  ),
                  MenuTile(
                    icon: asset.iconSettings.svg(color:color.button.bgSecondary),
                    title: locale.settings,
                    onTap: () => router.navigateToAccount(context),
                  ),
                  MenuTile(
                    icon: asset.iconReview.svg(color:color.button.bgSecondary),
                    title: locale.review,
                  ),
                  Divider(
                    height: 30.h,
                    color: color.button.bgSecondary,
                    thickness: 0.5,
                  ),
                  MenuTile(title: locale.subscription, onTap: () => router.navigateToSubscription(context),),
                  MenuTile(title: locale.exports, locked: true),
                  MenuTile(title: locale.logout, onTap: () => showDialog(context: context, builder: (context) => LogOut(navigateToStart: () => router.navigateToLogout(context), back: () => router.back(context)))),
                ],
              ),
            ),

            // // нижняя часть
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            //   child: InkWell(
            //     onTap: () {},
            //     borderRadius: BorderRadius.circular(12.r),
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         Text(
            //           locale.upgradePlan,
            //           style: textStyle.body.sbBody16
            //               .copyWith(color: color.textColors.textWhite),
            //         ),
            //         Icon(
            //           Icons.arrow_forward_ios,
            //           size: 16.w,
            //           color: color.icons.white,
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
