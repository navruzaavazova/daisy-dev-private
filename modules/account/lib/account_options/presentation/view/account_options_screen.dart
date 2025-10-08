import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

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
        child: BlocConsumer<LogOutBloc, LogOutState>(
          listener: (context, state) {
            if (state.status.isSuccess) {
              router.navigateToStart(context);
            } else if (state.status.isError) {
              showDialog(
                context: context,
                builder: (context) => ErrorDialog(
                  bgColor: color.dialogColors.bgColor,
                  title: 'Error',
                  titleStyle: textStyle.body.sbBody14,
                  subtitle: 'Something went wrong',
                  subStyle: textStyle.body.rBody14,
                  buttonText: locale.yes,
                  buttonBgColor: color.dialogColors.buttonBgColor,
                  buttonFunc: () => router.navigateToBack(context),
                ),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state.status.isLoading;
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.h,
              ),
              child: Column(
                spacing: 10.h,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomButton(
                    isLoading: isLoading,
                    onPressed: () => showDialog(
                      context: context,
                      builder: (_) => CustomDialog(
                        bgColor: color.dialogColors.bgColor,
                        title: locale.log_out_title,
                        titleStyle: textStyle.body.sbBody14
                            .copyWith(color: color.textColors.textWarmBlack),
                        subtitle: locale.log_out_subtitle,
                        subStyle: textStyle.body.rBody12
                            .copyWith(color: color.textColors.textWarmBlack),
                        rightText: locale.yes,
                        leftText: locale.no,
                        buttonBgColor: color.dialogColors.buttonBgColor,
                        leftButton: () => router.navigateToBack(context),
                        rightButton: () => context.read<LogOutBloc>().add(
                              SetLogOutEvent(),
                            ),
                        borderColor: color.colorTransparent.transparent,
                      ),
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
                    isLoading: isLoading,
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
                  CustomButton(
                    onPressed: () => router.navigateToCalendar(context),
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
                      locale.calendar,
                      style: textStyle.body.rBody12,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
