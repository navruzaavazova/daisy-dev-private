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
    final textStyle = context.themes.textStyles.body;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final icon = Assets.icons;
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
                        titleStyle: textStyle.sbBody16.copyWith(
                          color: color.textColors.textWarmBlack,
                        ),
                        subtitle: locale.smthngWentWrong,
                        subStyle: textStyle.mBody14.copyWith(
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
                          titleStyle: textStyle.sbBody16.copyWith(
                            color: color.textColors.textWarmBlack,
                          ),
                          subtitle: locale.smthngWentWrong,
                          subStyle: textStyle.mBody14.copyWith(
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
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 25.h),
                  child: Column(
                    spacing: 11.h,
                    children: [
                      CustomButton(
                        onPressed: () => context.read<SocialAuthBloc>().add(
                              GetGoogleTokenIdEvent(),
                            ),
                        borderRadius: 12.r,
                        buttonColor: color.daisyWareframeColors.grey3,
                        height: 50.h,
                        width: double.infinity,
                        isLoading:
                            true == state.googleIdTokenStatus.isLoading ||
                                state.googleSignInStatus.isLoading,
                        child: Center(
                          child: Text(
                            locale.loginWithGoogle,
                            style: textStyle.sfRBody17,
                          ),
                        ),
                      ),
                      if (Platform.isIOS)
                        CustomButton(
                          onPressed: () => context.read<SocialAuthBloc>().add(
                                GetAppleDataEvent(),
                              ),
                          borderRadius: 12.r,
                          buttonColor: color.daisyWareframeColors.grey3,
                          // verticalPadding: 10,
                          height: 50.h,
                          width: double.infinity,
                          isLoading: true == state.appleDataStatus.isLoading ||
                              state.appleStatus.isLoading,
                          child: Row(
                            spacing: 8.h,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              icon.logosApple.svg(
                                color: Colors.white,
                                width: 20.w,
                                height: 20.h,
                              ),
                              Text(
                                locale.loginWithApple,
                                style: textStyle.sfRBody17,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
