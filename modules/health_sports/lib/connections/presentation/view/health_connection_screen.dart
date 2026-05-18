import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthConnection extends StatefulWidget {
  const HealthConnection({
    required this.router,
    super.key,
  });

  final HealthConnectionRouter router;

  @override
  State<HealthConnection> createState() => _HealthConnectionState();
}

class _HealthConnectionState extends State<HealthConnection> {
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
            child: image.bgLeftEllipse.image(
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ),
              child: Column(
                children: [
                  MainTopBar(
                    back: () => widget.router.back(context),
                    title: locale.health,
                    icon: Padding(
                      padding: EdgeInsets.all(17),
                      child: icon.workNotificationRed.svg(
                        width: 18.w,
                        height: 18.h,
                      ),
                    ),
                  ),
                  SizedBox(height: 19.h),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 19.h,
                        children: [
                          Column(
                            children: [
                              Text(
                                locale.welcomeToHealth,
                                style: textStyle.body.cDSBBody24,
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                locale.daisyHealthHelp,
                                style: textStyle.body.sfRBody14.copyWith(
                                  color: color.textColors.textBlack
                                      .withValues(alpha: 0.6),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 8.h,
                              bottom: 8.h,
                            ),
                            child: GestureDetector(
                              onTap: () => widget.router
                                  .navigateToBluetoothSearch(context),
                              child: CommonContainer(
                                hasShadow: true,
                                borderRadius: 20,
                                borderColor: color.colorTransparent.transparent,
                                bgColor: color.bgColors.bgWhite,
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 6.w,
                                        vertical: 4.h,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            locale.connectFitnessPal,
                                            style: textStyle.body.cDMBody16
                                                .copyWith(
                                              color:
                                                  color.textColors.textBrand900,
                                            ),
                                          ),
                                          CommonContainer(
                                            borderRadius: 26.5,
                                            width: 40.w,
                                            height: 40.h,
                                            borderColor: color
                                                .colorTransparent.transparent,
                                            bgColor: color.button.bgSub,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(11.0),
                                              child: icon.chevronRight.svg(
                                                width: 18.w,
                                                height: 18.h,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SingleLine(
                                      width: double.infinity,
                                      height: 1,
                                      color:
                                          color.daisyWareframeColors.lightGrey,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 20.h,
                                      ),
                                      child: image.connectionWatch.image(
                                        width: 90.w,
                                        height: 90.h,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 70,
                                      width: 220.w,
                                      child: Text(
                                        locale.noDevicesFound,
                                        style:
                                            textStyle.body.sfRBody14.copyWith(
                                          color: color.textColors.textBlack
                                              .withValues(
                                            alpha: 0.6,
                                          ),
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Column(
                            spacing: 10.h,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 10.w,
                                children: [
                                  Text(
                                    locale.linkServices,
                                    style: textStyle.body.cDMBody16.copyWith(
                                      color: color.textColors.textBrand900,
                                    ),
                                  ),
                                  Expanded(
                                    child: SingleLine(
                                      width: double.infinity,
                                      height: 1,
                                      color:
                                          color.daisyWareframeColors.lightGrey,
                                    ),
                                  ),
                                ],
                              ),
                              ServiceCard(
                                onDelete: () {},
                                onAddAccount: () =>
                                    widget.router.navigateToDeviceConnection(
                                  context: context,
                                  isGarmin: false,
                                ),
                                watchName: locale.whoopFitness,
                                watchModel: locale.linkServices,
                              ),
                              ServiceCard(
                                onDelete: () {},
                                onAddAccount: () =>
                                    widget.router.navigateToDeviceConnection(
                                  context: context,
                                  isGarmin: true,
                                ),
                                watchName: locale.garminHealth,
                                watchModel: locale.linkServices,
                              ),
                              ServiceCard(
                                onDelete: () {},
                                watchName: locale.appleHealth,
                                watchModel: locale.linkServices,
                              ),
                            ],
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
