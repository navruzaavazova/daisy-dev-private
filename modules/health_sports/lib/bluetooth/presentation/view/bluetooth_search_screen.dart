import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class BluetoothSearchScreen extends StatelessWidget {
  const BluetoothSearchScreen({
    required this.router,
    super.key,
  });

  final BluetoothSearchRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final image = Assets.images;
    final icon = Assets.icons;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      body: Stack(
        children: [
          Positioned(
            bottom: 15,
            top: -5,
            right: -5,
            left: 0,
            child: image.bgRightEllipse.image(
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MainTopBar(
                    back: () => router.back(context),
                    title: locale.health,
                    icon: Padding(
                      padding: EdgeInsets.all(17),
                      child: icon.workNotificationRed.svg(
                        width: 18.w,
                        height: 18.h,
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(
                        top: 28.h,
                        bottom: 40.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 28.h),
                            child: image.searchHealth.image(
                              width: 94.w,
                              height: 94.h,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 13.h),
                            child: Text(
                              locale.lookingForDevices,
                              style: textStyle.body.cDSBBody24,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 35.h),
                            child: Text(
                              locale.exploreNature,
                              style: textStyle.body.sfRBody14.copyWith(
                                color: color.textColors.textBlack
                                    .withValues(alpha: 0.6),
                                height: 20 / 14,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 28.h),
                            child: Text(
                              locale.availableDevices,
                              style: textStyle.body.sfRBody14.copyWith(
                                color: color.textColors.textBlack
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                          GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            crossAxisSpacing: 6.w,
                            mainAxisSpacing: 6.h,
                            childAspectRatio: 170 / 159,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              BlueContainer(
                                image: image.whoopExpandd.image(
                                  width: 113.w,
                                  height: 30.h,
                                  fit: BoxFit.contain,
                                ),
                                onTap: () => router.navigateToBluetoothPairing(
                                  context,
                                ),
                                title: locale.whoopFitness,
                                actionTitle: 'Pair',
                              ),
                              BlueContainer(
                                image: image.garminImage.image(
                                  width: 113.w,
                                  height: 30.h,
                                  fit: BoxFit.contain,
                                ),
                                title: locale.garminHealth,
                                actionTitle: 'Pair',
                              ),
                              BlueContainer(
                                image: image.appleImage.image(
                                  width: 30.w,
                                  height: 30.h,
                                  fit: BoxFit.contain,
                                ),
                                title: locale.appleHealth,
                                actionTitle: 'Connected',
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 21.h),
                            child: Center(
                              child: Text(
                                locale.scanAgain,
                                style: textStyle.body.cDMBody16.copyWith(
                                  color: color.textColors.textBrand900,
                                  fontSize: 18.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
