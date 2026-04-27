import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({
    super.key,
    required this.router,
  });

  final ListScreenRouter router;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final icon = Assets.icons;
    final locale = context.appLocale;
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.1),
                  Colors.white,
                ],
                begin: Alignment.topRight,
                end: Alignment.center,
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Assets.images.backgroundUp
              .image(fit: BoxFit.cover, opacity: AlwaysStoppedAnimation(0.8)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                right: 30.w,
                left: 30.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(flex: 2),
                  icon.happyMainIcon.svg(width: 74.w, height: 76.h),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 50.h,
                      top: 20.h,
                    ),
                    child: Text(
                      locale.howDaisyWorks,
                      style: textStyle.heading.cDSMHead30.copyWith(
                        color: Color(0xff08121E),
                      ),
                    ),
                  ),
                  _HowItWorksList(textStyle: textStyle),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 10.h,
                    ),
                    child: Text(
                      "\"${locale.noJudgment}\"",
                      style: textStyle.body.sfMBody16I
                          .copyWith(color: Color(0xff7B7B7B)),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 24.h,
                    ),
                    child: CustomButton(
                        onPressed: () => router.navigateToMicAccess(context),
                        borderRadius: 40.r,
                        buttonColor: Color(0xff0C1B2C),
                        height: 71.h,
                        width: double.infinity,
                        child: Text(
                          locale.tContinue,
                          style: textStyle.body.pMBody20
                              .copyWith(color: colors.textColors.textWhite),
                        )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HowItWorksList extends StatelessWidget {
  const _HowItWorksList({required this.textStyle});

  final dynamic textStyle;

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;

    final items = [
      _ItemData(
        svgWidget: icon.icYouSpeak.svg(width: 32.w, height: 32.h),
        bgColor: const Color(0xFF3CFFE6),
        title: 'You Speak',
        subtitle: 'Tell Daisy what you did today',
      ),
      _ItemData(
        svgWidget: icon.icDaisyObserve.svg(width: 32.w, height: 32.h),
        bgColor: const Color(0xFFAFBFFF),
        title: 'Daisy Observes',
        subtitle: 'We gather data from your apps',
      ),
      _ItemData(
        svgWidget: icon.icYouUnderstand.svg(width: 32.w, height: 32.h),
        bgColor: const Color(0xFFB1F2C8),
        title: 'You understand',
        subtitle: 'See patterns, connections, balance',
      ),
    ];

    return Column(
      children: [
        for (int i = 0; i < items.length; i++) ...[
          Padding(
            padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
            child: _HowItWorksItem(data: items[i], textStyle: textStyle),
          ),
          if (i < items.length - 1)
            SizedBox(
              height: 28.h,
              child: Row(
                children: [
                  SizedBox(
                    width: 52.w,
                    child: Center(
                      child: Container(
                        width: 1.5,
                        height: 28.h,
                        color: const Color(0xFFCBD5E0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _ItemData {
  const _ItemData({
    required this.svgWidget,
    required this.bgColor,
    required this.title,
    required this.subtitle,
  });

  final Widget svgWidget;
  final Color bgColor;
  final String title;
  final String subtitle;
}

class _HowItWorksItem extends StatelessWidget {
  const _HowItWorksItem({required this.data, required this.textStyle});

  final _ItemData data;
  final dynamic textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 60.w,
          height: 60.h,
          decoration: BoxDecoration(
            color: data.bgColor,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Center(child: data.svgWidget),
        ),
        SizedBox(width: 20.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              data.title,
              style: textStyle.body.sfSBBody24.copyWith(
                color: const Color(0xFF08121E),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              data.subtitle,
              style: textStyle.body.sfRBody14.copyWith(
                color: const Color(0xFF8E9BAA),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
