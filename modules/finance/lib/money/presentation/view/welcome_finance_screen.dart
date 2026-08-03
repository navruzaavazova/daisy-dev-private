import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

/// First-open greeting for the Finance category. Mirrors the health module's
/// [WelcomeHealthScreen] pattern: shown when the user opens Finance with no
/// data yet, and hands off to the dashboard via [onGetStarted].
class WelcomeFinanceScreen extends StatelessWidget {
  const WelcomeFinanceScreen({
    required this.back,
    required this.onGetStarted,
    super.key,
  });

  final VoidCallback back;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      body: SafeArea(
        child: Column(
          children: [
            MainTopBar(
              onBackPressed: back,
              title: locale.finance,
              icon: Padding(
                padding: const EdgeInsets.all(17),
                child: icon.icBell.svg(
                  width: 18.w,
                  height: 18.h,
                ),
              ),
            ),
            Expanded(
              // Centre the illustration + copy with the button pinned to the
              // bottom, but scroll instead of overflowing on short screens: the
              // ConstrainedBox(minHeight) + IntrinsicHeight lets the Spacers
              // centre the content when there's room and collapse when there
              // isn't, handing the excess to the scroll view.
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 25.h,
                        ),
                        child: Column(
                          children: [
                            const Spacer(),
                            icon.welcomeFinance.svg(
                              fit: BoxFit.contain,
                              width: 240.w,
                              height: 240.h,
                            ),
                            SizedBox(height: 25.h),
                            Text(
                              locale.financeWelcomeTitle,
                              style: textStyle.body.cDSBBody24.copyWith(
                                color: color.textColors.textBlack,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 25.h),
                            Text(
                              locale.financeWelcomeSubtitle,
                              style: textStyle.body.sfRBody18.copyWith(
                                color: color.textColors.textBlack.withValues(
                                  alpha: 0.6,
                                ),
                                fontSize: 20.sp,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const Spacer(),
                            SizedBox(height: 25.h),
                            CustomButton(
                              onPressed: onGetStarted,
                              borderRadius: 40.r,
                              buttonColor: color.button.bgDark200,
                              height: 87.h,
                              width: double.infinity,
                              child: Text(
                                locale.getStarted,
                                style: textStyle.body.pMBody20.copyWith(
                                  color: color.textColors.textWhite,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
