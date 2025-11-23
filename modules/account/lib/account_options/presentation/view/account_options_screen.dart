import 'dart:io';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class AccountOptionsScreen extends StatelessWidget {
  const AccountOptionsScreen({
    super.key,
    required this.router,
  });
  final AccountOptionsRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: GestureDetector(
          onTap: () => router.navigateToBack(context),
          child: asset.backMain.svg(
            width: 17.w,
            height: 14.h,
          ),
        ),
      ),
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.h,
          ),
          child: Column(
            spacing: 10.h,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => LogOut(navigateToStart: () => router.navigateToStart(context), back: ()=> router.navigateToBack(context))
                ),
                width: double.infinity,
                height: 40.h,
                borderRadius: 15.r,
                buttonColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                borderColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                child: Text(
                  locale.logOut,
                  style: textStyle.body.rBody12,
                ),
              ),

              CustomButton(
                onPressed: () => router.navigateToSubscriptionStatus(
                  context: context,
                  isPro: false,
                ),
                width: double.infinity,
                height: 40.h,
                borderRadius: 15.r,
                buttonColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                borderColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                child: Text(
                  locale.subscription,
                  style: textStyle.body.rBody12,
                ),
              ),
              if(Platform.isAndroid)
               CustomButton(
                onPressed: () => router.navigateToCalendar(
                  context
                ),
                width: double.infinity,
                height: 40.h,
                borderRadius: 15.r,
                buttonColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                borderColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                child: Text(
                  "Google Calendar",
                  style: textStyle.body.rBody12,
                ),
              ),
            

               CustomButton(
                onPressed: () => router.navigateToHealthProvider(
                  context
                ),
                width: double.infinity,
                height: 40.h,
                borderRadius: 15.r,
                buttonColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                borderColor: color.button.bgPrimary.withValues(
                  alpha: 0.5,
                ),
                //TODO: needs localization
                child: Text(
                  "Health Providers",
                  style: textStyle.body.rBody12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
