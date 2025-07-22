import 'dart:io';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PlatformsForm extends StatelessWidget {
  const PlatformsForm({
    super.key,
    this.module = const SocialAuthDiModule(),
    required this.navigate,
  });
  final SocialAuthDiModule module;
  final VoidCallback navigate;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final color = context.themes.colors;
    final assets = Assets.icons;
    final locale = context.appLocale;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<SocialAuthBloc>(
          create: (_) => module.get<SocialAuthBloc>(),
          builder: (_, bloc) {
            return BlocProvider<SocialAuthBloc>(
              create: (_) => bloc,
              child: BlocConsumer<SocialAuthBloc, SocialAuthState>(
                  listener: (context, state) {
                if (state.appleStatus.isSuccess ||
                    state.googleSignInStatus.isSuccess) {
                  navigate;
                } else if (state.appleDataStatus.isError ||
                    state.googleIdTokenStatus.isError) {
                } else if (state.appleStatus.isError ||
                    state.googleSignInStatus.isError) {}
              }, builder: (context, state) {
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
                    ],
                  ),
                );
              }),
            );
          }),
    );
  }
}
