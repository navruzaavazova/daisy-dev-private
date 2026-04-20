import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class VoiceScreen extends StatefulWidget {
  const VoiceScreen({
    super.key,
    required this.router,
  });
  final VoiceRouter router;

  @override
  State<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends State<VoiceScreen> {
  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final image = Assets.images;
    final icon = Assets.icons;
    final locale = context.aiLocale;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.daisyAI,
                    style: textStyle.heading.cDSBHead36.copyWith(
                      color: color.textColors.textBrand700,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 14.h,
                    ),
                    child: Divider(
                      height: 1.h,
                      color: color.progressColors.lineGrey400,
                    ),
                  ),
                  Hero(
                    tag: 'aiPetal',
                    child: image.newAiPetal.image(
                      fit: BoxFit.contain,
                      width: double.infinity,
                      height: 350.h,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 40.h,
                    ),
                    child: Text(
                      locale.whatsTheTaskYouWantDaisyAddTask,
                      textAlign: TextAlign.center,
                      style: textStyle.body.sfRBody26.copyWith(
                        fontSize: 24.sp,
                        color: color.textColors.textBrand900,
                      ),
                    ),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlowingButton(
                        onPressed: () {},
                        borderRadius: 32.5.r,
                        height: 64.h,
                        width: 64.w,
                        glassColor:
                            color.button.bgSecondary.withValues(alpha: 0.05),
                        child: Padding(
                          padding: EdgeInsets.all(22.w),
                          child: icon.icMic01.svg(
                            width: 18.w,
                            height: 18.h,
                            color: color.button.iconSub600,
                          ),
                        ),
                      ),

                      // TODO: Realize voice chat

                      GlowingButton(
                        onPressed: () {},
                        borderRadius: 32.5.r,
                        height: 64.h,
                        width: 64.w,
                        glassColor:
                            color.button.bgSecondary.withValues(alpha: 0.05),
                        child: Padding(
                          padding: EdgeInsets.all(22.w),
                          child: icon.icKeyboard.svg(
                            width: 24.w,
                            height: 24.h,
                            color: color.button.iconSub600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
