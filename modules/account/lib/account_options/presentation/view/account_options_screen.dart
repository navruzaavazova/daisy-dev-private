import 'dart:io';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AccountOptionsScreen extends StatefulWidget {
  const AccountOptionsScreen({
    super.key,
    required this.router,
  });
  final AccountOptionsRouter router;

  @override
  State<AccountOptionsScreen> createState() => _AccountOptionsScreenState();
}

class _AccountOptionsScreenState extends State<AccountOptionsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetProfileInfoBloc>().add(SetGetProfileInfoEvent());
  }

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
          onTap: () => widget.router.navigateToBack(context),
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
          child: BlocBuilder<GetProfileInfoBloc, GetProfileInfoState>(
              builder: (context, state) {
            return Column(
              spacing: 10.h,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => widget.router.navigateToEditProfile(context),
                  child: ProfileAvatar(
                    imageUrl: state.profile?.profilePicture,
                  ),
                ),
                Text(
                  "${state.profile?.firstName} ${state.profile?.lastName}",
                  style: textStyle.body.mBody32,
                ),
                SizedBox(
                  height: 20.h,
                ),
                CustomButton(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => LogOut(
                      navigateToStart: () =>
                          widget.router.navigateToStart(context),
                      back: () => widget.router.navigateToBack(
                        context,
                      ),
                    ),
                  ),
                  width: double.infinity,
                  height: 40.h,
                  borderRadius: 15.r,
                  buttonColor: color.button.bgPrimary.withValues(
                    alpha: 0.5,
                  ),
                  child: Text(
                    locale.logOut,
                    style: textStyle.body.rBody12,
                  ),
                ),
                CustomButton(
                  onPressed: () => widget.router.navigateToSubscriptionStatus(
                    context: context,
                    isPro: false,
                  ),
                  width: double.infinity,
                  height: 40.h,
                  borderRadius: 15.r,
                  buttonColor: color.button.bgPrimary.withValues(
                    alpha: 0.5,
                  ),
                  child: Text(
                    locale.subscription,
                    style: textStyle.body.rBody12,
                  ),
                ),
                if (Platform.isAndroid)
                  CustomButton(
                    onPressed: () => widget.router.navigateToCalendar(context),
                    width: double.infinity,
                    height: 40.h,
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary.withValues(
                      alpha: 0.5,
                    ),
                    child: Text(
                      "Google Calendar",
                      style: textStyle.body.rBody12,
                    ),
                  ),
                CustomButton(
                  onPressed: () =>
                      widget.router.navigateToHealthProvider(context),
                  width: double.infinity,
                  height: 40.h,
                  borderRadius: 15.r,
                  buttonColor: color.button.bgPrimary.withValues(
                    alpha: 0.5,
                  ),

                  //TODO: needs localization
                  child: Text(
                    "Health Providers",
                    style: textStyle.body.rBody12,
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
