import 'dart:io';

import 'package:auth/auth.dart';
import 'package:auth/social_auth/presentation/widgets/test.dart';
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
    final assets = Assets.icons;
    final locale = context.appLocale;
    final auth = GoogleAuthService();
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
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Column(
                    spacing: 8.h,
                    children: [
                      CustomButton(
                        onPressed: () => context.read<SocialAuthBloc>().add(
                              GetGoogleTokenIdEvent(),
                            ),
                        borderRadius: 28.r,
                        buttonColor: color.button.bgSecondary,
                        height: 40.h,
                        width: double.infinity,
                        isLoading:
                            true == state.googleIdTokenStatus.isLoading ||
                                state.googleSignInStatus.isLoading,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 8.h,
                          children: [
                            assets.googleIcon.svg(),
                            Text(
                              locale.continueGoogle,
                              style: textStyle.mBody14.copyWith(
                                color: color.textColors.textWarmBlack,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (Platform.isIOS)
                        CustomButton(
                          onPressed: () => context.read<SocialAuthBloc>().add(
                                GetAppleDataEvent(),
                              ),
                          borderRadius: 28.r,
                          buttonColor: color.button.bgSecondary,
                          // verticalPadding: 10,
                          height: 40.h,
                          width: double.infinity,
                          isLoading: true == state.appleDataStatus.isLoading ||
                              state.appleStatus.isLoading,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              assets.apple2Icon.svg(),
                              Text(
                                locale.continueApple,
                                style: textStyle.mBody14.copyWith(
                                  color: color.textColors.textWarmBlack,
                                ),
                              ),
                            ],
                          ),
                        ),
                      CustomButton(
                        onPressed: () async {
                          final tokens =
                              await auth.signInAndAuthorizeCalendar();
                          final serverCode = tokens.serverAuthCode;

                          final api = AuthApi(
                              baseUrl:
                                  'https://backend.aidaisy.ai/api/v1/accounts/auth/google/authorization-token/',
                              defaultHeaders: {
                                'Authorization':
                                    'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU1Njg3Mjc3LCJpYXQiOjE3NTU2NzI4NzcsImp0aSI6IjczOTc2NjM2MWQ1ZDQ0ODg5NjEyNzAzMTM0OWRiZjFmIiwidXNlcl9pZCI6MzV9.VeC6QESsJQsucpSUdA6sKuPWV9fp-A7dKztGishI6o8'
                              });

                          final result =
                              await api.exchangeServerCode(serverCode ?? '');

                          showDialog(
                            context: context,
                            builder: (context) => Text('$result'),
                          );
                        },
                        borderRadius: 28.r,
                        buttonColor: color.button.bgSecondary,
                        // verticalPadding: 10,
                        height: 40.h,
                        width: double.infinity,
                        isLoading: false,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            assets.googleIcon.svg(),
                            Text(
                              'Calendar test',
                              style: textStyle.mBody14.copyWith(
                                color: color.textColors.textWarmBlack,
                              ),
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
