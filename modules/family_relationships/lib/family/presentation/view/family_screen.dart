import 'package:ai_assistant/ai_assistant.dart';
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
      resizeToAvoidBottomInset: true,
      backgroundColor: color.bgColors.bgCadmiumGreen,
      appBar: CustomAppBar(
        title: locale.familyRelationships,
        avatar: CustomAvatar(
          onTap: () => router.navigateToProfile(
            context,
          ),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 1.5,
          imageUrl: '',
        ),
        leftIconPress: () => router.navigateToBack(
          context,
        ),
        leftIcon: asset.backMain.svg(width: 17, height: 16),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.workIcon.svg(
          width: 20.w,
          height: 16.h,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(
            10.h,
          ),
          child: Column(
            spacing: 10.h,
            children: [
              GestureDetector(
                onTap: () => router.navigateToActivities(
                  context: context,
                  categoryId: 3,
                  categoryName: locale.familyRelationships,
                ),
                child: CommonContainer(
                  borderRadius: 15.r,
                  borderColor: color.containerColors.pastelBgColor.withValues(
                    alpha: 0.7,
                  ),
                  bgColor: color.containerColors.bgColor,
                  child: const DynamicActivityChart(),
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
                      height: 170.h,
                      width: double.infinity,
                      sections: [
                        PercentSection(
                          label: locale.family,
                          percent: 30,
                          color: color.containerColors.pastelBgColor,
                        ),
                        PercentSection(
                          label: locale.parents,
                          percent: 40,
                          color: color.containerColors.pantoneBgColor,
                        ),
                        PercentSection(
                          label: locale.friends,
                          percent: 30,
                          color: color.containerColors.bgColor,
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
              GestureDetector(
                onTap: () => router.navigateToEvents(
                  context: context,
                  categoryId: 3,
                  categoryName: locale.familyRelationships,
                ),
                child: CommonContainer(
                  borderRadius: 15.r,
                  borderColor: color.containerColors.pastelBgColor.withValues(
                    alpha: 0.7,
                  ),
                  bgColor: color.containerColors.bgColor,
                  child: EventsWidget(
                    onAddEvent: () => router.navigateToAddEvent(
                      context: context,
                      categoryId: 3,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        color: color.bgColors.bgCadmiumGreen,
        padding: EdgeInsets.only(
          left: 10.w,
          right: 10.w,
          top: 5.h,
          bottom: 20.h,
        ),
        child: const AssistantTextField(),
      ),
    );
  }
}
