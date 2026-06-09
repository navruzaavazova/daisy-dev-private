import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class DeviceConnectionScreen extends StatelessWidget {
  const DeviceConnectionScreen({
    required this.router,
    required this.isGarmin,
    required this.garminRouter,
    required this.whoopRouter,
    super.key,
  });

  final DeviceConnectionRouter router;
  final bool isGarmin;
  final GarminSyncRouter garminRouter;
  final WhoopSyncRouter whoopRouter;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final image = Assets.images;
    final icon = Assets.icons;
    final locale = context.healthLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      body: Stack(
        children: [
          Positioned(
            bottom: 15,
            top: -5,
            right: -5,
            left: 0,
            child: image.bgLeftEllipse.image(
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                MainTopBar(
                  onBackPressed: () => router.back(context),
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
                  child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        children: [
                          if (isGarmin) GarminSync(router: garminRouter),
                          if (!isGarmin) WhoopSync(router: whoopRouter),
                        ],
                      )),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
