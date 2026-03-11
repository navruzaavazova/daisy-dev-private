import 'dart:io';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PlatformsForm extends StatelessWidget {
  const PlatformsForm({
    super.key,
    this.module = const SocialAuthDiModule(),
    required this.navigateToHome,
    required this.navigateToBack,
  });
  final SocialAuthDiModule module;
  final VoidCallback navigateToHome;
  final VoidCallback navigateToBack;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final icons = Assets.icons;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<SocialAuthBloc>(
        create: (_) => module.get<SocialAuthBloc>(),
        builder: (_, bloc) {
          return BlocProvider<SocialAuthBloc>(
            create: (_) => bloc,
            child: BlocConsumer<SocialAuthBloc, SocialAuthState>(
              listener: (context, state) {
                if (state.googleSignInStatus.isError ||
                    state.googleIdTokenStatus.isError) {
                  showDialog(
                    builder: (context) {
                      return ErrorDialog(
                        bgColor: color.dialogColors.bgColor,
                        title: locale.troubleGoogle,
                        titleStyle: textStyle.body.gSBBody14.copyWith(
                          color: color.textColors.textWarmBlack,
                        ),
                        subtitle: locale.smthngWentWrong,
                        subStyle: textStyle.body.oRBody12.copyWith(
                          color: color.textColors.textWarmBlack,
                        ),
                        buttonText: locale.tryGoogleAgain,
                        buttonBgColor: color.dialogColors.buttonBgColor,
                        buttonFunc: navigateToBack,
                      );
                    },
                    context: context,
                  );
                } else if (state.appleDataStatus.isError ||
                    state.appleStatus.isError) {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return ErrorDialog(
                          bgColor: color.dialogColors.bgColor,
                          title: locale.troubleApple,
                          titleStyle: textStyle.body.gSBBody14.copyWith(
                            color: color.textColors.textWarmBlack,
                          ),
                          subtitle: locale.smthngWentWrong,
                          subStyle: textStyle.body.oRBody12.copyWith(
                            color: color.textColors.textWarmBlack,
                          ),
                          buttonText: locale.retryWithApple,
                          buttonBgColor: color.dialogColors.buttonBgColor,
                          buttonFunc: navigateToBack,
                        );
                      });
                } else if (state.appleStatus.isSuccess ||
                    state.googleSignInStatus.isSuccess) {
                  navigateToHome();
                }
              },
              builder: (context, state) {
                return Column(
                  spacing: 11.h,
                  children: [
                    CustomButton(
                      onPressed: () => context.read<SocialAuthBloc>().add(
                            GetGoogleTokenIdEvent(),
                          ),
                      isLoading:
                          true == state.googleIdTokenStatus.isLoading ||
                              state.googleSignInStatus.isLoading,
                      borderRadius: 40.r,
                      buttonColor: color.button.bgSecondary,
                      height: 58.h,
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          icons.googleIcon.svg(width: 20.w, height: 20.h),
                          SizedBox(width: 8.w),
                          Text(
                            locale.signUpGoogle,
                            style: textStyle.body.oLBody16,
                          ),
                        ],
                      ),
                    ),
                    if (Platform.isIOS)
                      CustomButton(
                        onPressed: () => context.read<SocialAuthBloc>().add(
                              GetAppleDataEvent(),
                            ),
                        isLoading: true == state.appleDataStatus.isLoading ||
                            state.appleStatus.isLoading,
                        borderRadius: 40.r,
                        buttonColor: Colors.black,
                        height: 58.h,
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            icons.icApple3.svg(
                              width: 24.w,
                              height: 24.h,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              locale.signUpApple,
                              style: textStyle.body.gLBody18.copyWith(
                                color: color.textColors.textWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
