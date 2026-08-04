import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.router,
  });
  final SettingsRouter router;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final asset = Assets.icons;
    final image = Assets.images;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      appBar: MainTopBar(
        title: locale.settings,
        onBackPressed: () => widget.router.navigateToBack(context),
      ),
      backgroundColor: color.bgColors.bgSub,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            right: -5,
            left: 0,
            child: image.bgLeftEllipse.image(
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: 20.w,
                top: 24.h,
                right: 20.w,
                bottom: 10.h,
              ),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 10.h,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CommonContainer(
                      bgColor: color.button.bgSub300.withValues(
                        alpha: 0.5,
                      ),
                      borderRadius: 20.r,
                      borderColor: color.button.bgSecondary,
                      height: 250.h,
                      width: double.infinity,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 24.h,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                                padding: EdgeInsets.only(
                                  bottom: 20.h,
                                ),
                                child: image.settingImage.image(width: 100.w, height: 100.h)),
                            Text(
                              locale.settings,
                              style: textStyle.body.cDSBBody24,
                            ),
                            Text(
                              locale.manageYourPreferences,
                              style: textStyle.body.sfRBody16.copyWith(
                                color: color.textColors.textGray600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    AccountButton(
                      onTap: () => widget.router.navigateToNotifications(context),
                      title: 'Notifications',
                      subtitle: 'View your notifications feed',
                      icon: asset.icBell.svg(
                        width: 24.w,
                        height: 24.h,
                        color: color.bgColors.bgBlack,
                      ),
                    ),
                    AccountButton(
                      onTap: () => widget.router.navigateToCalendarSync(context),
                      title: 'Calendar Sync',
                      subtitle: 'Sync work tasks & family meet-ups',
                      icon: asset.icCalendar.svg(
                        width: 24.w,
                        height: 24.h,
                        color: color.bgColors.bgBlack,
                      ),
                    ),
                    AccountButton(
                      onTap: () => widget.router.navigateToPrivacyPolicy(context),
                      title: 'Privacy Policy',
                      subtitle: 'Read our privacy policy',
                      icon: asset.icPrivacy.svg(
                        width: 28.w,
                        height: 28.h,
                        color: color.bgColors.bgBlack,
                      ),
                    ),
                    AccountButton(
                      enabled: false,
                      // TODO: подставить навигацию на экран Help & Support, когда появится
                      onTap: () => widget.router.navigateToHelpSupport(context),
                      title: 'Help and Support',
                      subtitle: 'Help and Support',
                      icon: asset.icHeadphone.svg(
                        width: 24.w,
                        height: 24.h,
                        color: color.bgColors.bgBlack,
                      ),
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
