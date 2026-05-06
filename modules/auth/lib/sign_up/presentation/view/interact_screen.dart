import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class InteractScreen extends StatefulWidget {
  const InteractScreen({
    super.key,
    required this.router,
  });

  final InteractRouter router;

  @override
  State<InteractScreen> createState() => _InteractScreenState();
}

class _InteractScreenState extends State<InteractScreen> {
  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;
    final icon = Assets.icons;

    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: BlocListener<SignUpFormBloc, SignUpFormState>(
                listenWhen: (previous, current) =>
                    previous.gender != current.gender,
                listener: (context, state) {
                  widget.router.navigateToSetPassword(context);
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: 12.h,
                        right: 12.h,
                        bottom: 14.w,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          locale.voice,
                          style: textStyle.heading.cDSBHead36.copyWith(
                            color: color.textColors.textBrand700,
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      height: 1.h,
                      color: color.progressColors.lineGrey400,
                      indent: 12.w,
                      endIndent: 12.w,
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: 50.h,
                        bottom: 20.h,
                      ),
                      child: Hero(
                        tag: 'aiPetal',
                        child: image.newAiPetal.image(
                          fit: BoxFit.contain,
                          width: 200,
                          height: 200,
                        ),
                      ),
                    ),
                    Text(
                      locale.mayIAskYou,
                      style: textStyle.heading.cDRHead36.copyWith(
                        color: color.textColors.textBrand900,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      locale.gender,
                      style: textStyle.heading.cDSBHead36.copyWith(
                        color: color.textColors.textBrand900,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomButton(
                            onPressed: () {
                              context.read<SignUpFormBloc>().add(
                                    GenderSignUpFormEvent(
                                      gender: 'male',
                                    ),
                                  );

                              widget.router.navigateToSetPassword(
                                context,
                              );
                            },
                            borderRadius: 100,
                            buttonColor: color.button.tertiary100,
                            height: 76.h,
                            width: 166.w,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                icon.icMale.svg(
                                  width: 24.w,
                                  height: 24.h,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  locale.male,
                                  style: textStyle.body.sfMBody20.copyWith(
                                    color: color.textColors.textDark200,
                                  ),
                                ),
                              ],
                            )),
                        CustomButton(
                          onPressed: () {
                            context.read<SignUpFormBloc>().add(
                                  GenderSignUpFormEvent(
                                    gender: 'female',
                                  ),
                                );
                            widget.router.navigateToSetPassword(
                              context,
                            );
                          },
                          borderRadius: 100,
                          buttonColor: color.button.female,
                          height: 76.h,
                          width: 166.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              icon.icFemale.svg(
                                width: 24.w,
                                height: 24.h,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                locale.female,
                                style: textStyle.body.sfMBody20.copyWith(
                                  color: color.textColors.textDark200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 17.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomButton(
                            onPressed: () {
                              context.read<SignUpFormBloc>().add(
                                    GenderSignUpFormEvent(
                                      gender: locale.other,
                                    ),
                                  );
                            },
                            borderRadius: 100,
                            buttonColor: color.button.tertiary100,
                            height: 76.h,
                            width: 166.w,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                icon.icStop.svg(
                                  width: 24.w,
                                  height: 24.h,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  'other',
                                  style: textStyle.body.sfMBody20.copyWith(
                                    color: color.textColors.textDark200,
                                  ),
                                ),
                              ],
                            )),
                        CustomButton(
                          onPressed: () {
                            context.read<SignUpFormBloc>().add(
                                  GenderSignUpFormEvent(
                                    gender: '',
                                  ),
                                );
                          },
                          borderRadius: 100,
                          //TODO: change color To Gradient
                          buttonColor: color.button.bgSecondary,
                          height: 76.h,
                          width: 166.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              icon.icStop.svg(
                                width: 24.w,
                                height: 24.h,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                locale.skip,
                                style: textStyle.body.sfMBody20.copyWith(
                                  color: color.textColors.textDark200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
