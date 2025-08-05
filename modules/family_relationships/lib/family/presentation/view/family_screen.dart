import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key, required this.router});
  final FamilyRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgCadmiumGreen,
      appBar: CustomAppBar(
        title: locale.familyRelationships,
        avatar: CustomAvatar(
          onTap: () {},
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 1.5,
          imageUrl:
              'https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D',
        ),
        leftIconPress: () => router.navigateToBack(context),
        leftIcon: asset.backMain.svg(width: 17, height: 16),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.workIcon.svg(
          width: 20.w,
          height: 16.h,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(
          10.h,
        ),
        child: Column(
          spacing: 10.h,
          children: [
            CommonContainer(
              borderRadius: 15.r,
              borderColor: color.containerColors.pastelBgColor.withValues(
                alpha: 0.7,
              ),
              bgColor: color.containerColors.bgColor,
              child: Stack(
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: color.chartColors.lowGradientColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(
                            15.r,
                          ),
                          bottomRight: Radius.circular(
                            15.r,
                          ),
                        ),
                      ),
                    ),
                  ),
                  DynamicActivityChart(),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonContainer(
                  borderRadius: 15.r,
                  width: 172.w,
                  height: 180.h,
                  borderColor: color.containerColors.pastelBgColor.withValues(
                    alpha: 0.7,
                  ),
                  bgColor: color.containerColors.bgColor,
                  child: ProportionalBlocks(
                    height: 180,
                    width: double.infinity,
                    sections: [
                      PercentSection(
                        label: locale.family,
                        percent: 30,
                        color: color
                            .containerColors.pastelBgColor, // Светло-зелёный
                        textColor: Colors.white,
                      ),
                      PercentSection(
                        label: locale.parents,
                        percent: 40,
                        color: color
                            .containerColors.pantoneBgColor, // Средне-зелёный
                        textColor: Colors.white,
                      ),
                      PercentSection(
                        label: locale.friends,
                        percent: 30,
                        color: color.containerColors.bgColor,
                        textColor: Colors.white,
                      ),
                    ],
                  ),
                ),
                CommonContainer(
                  borderRadius: 15.r,
                  height: 180.h,
                  width: 172.w,
                  borderColor: color.containerColors.pastelBgColor.withValues(
                    alpha: 0.7,
                  ),
                  bgColor: color.containerColors.bgColor,
                  child: AutoTipsWidget(
                    tips: [
                      "You rarely communicate with friends, maybe you could arrange a meeting?",
                      "Remember to keep in touch with your family more often.",
                      "Try organizing a group activity this weekend!",
                    ],
                  ),
                ),
              ],
            ),
            CommonContainer(
              borderRadius: 15.r,
              borderColor: color.containerColors.pastelBgColor.withValues(
                alpha: 0.7,
              ),
              bgColor: color.containerColors.bgColor,
              child: EventsWidget(),
            )
          ],
        ),
      ),
    );
  }
}
