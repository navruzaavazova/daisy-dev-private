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
    final locale = context.familyLocale;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: EdgeInsets.all(
          10.h,
        ),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10.h,
            children: [
              GestureDetector(
                onTap: () => router
                    .navigateToActivities(
                  context: context,
                  categoryId: 3,
                  categoryName: locale.familyRelationships,
                )
                    .then((_) {
                  HealthRefreshController(context).reloadAll();
                }),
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
                  FamilySubCategory(),
                  CommonContainer(
                    borderRadius: 15.r,
                    height: 180.h,
                    width: 172.w,
                    borderColor: color.containerColors.pastelBgColor.withValues(
                      alpha: 0.7,
                    ),
                    bgColor: color.containerColors.bgColor,
                    child: AutoTipsWidget(),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => router
                    .navigateToEvents(
                  context: context,
                  categoryId: 3,
                  categoryName: locale.familyRelationships,
                )
                    .then((_) {
                  HealthRefreshController(context).reloadAll();
                }),
                child: CommonContainer(
                  borderRadius: 15.r,
                  borderColor: color.containerColors.pastelBgColor.withValues(
                    alpha: 0.7,
                  ),
                  bgColor: color.containerColors.bgColor,
                  child: EventsWidget(
                    toInteractions: () => router
                        .navigateToInteractions(
                      context,
                    )
                        .then((_) {
                      HealthRefreshController(context).reloadAll();
                    }),
                    onAddEvent: () => router
                        .navigateToAddEvent(
                      context: context,
                      categoryId: 3,
                    )
                        .then((_) {
                      HealthRefreshController(context).reloadAll();
                    }),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => router.navigateToPlanMeetUp(context),
                child: CommonContainer(
                  borderRadius: 15.r,
                  borderColor: color.containerColors.pastelBgColor.withValues(
                    alpha: 0.7,
                  ),
                  bgColor: color.containerColors.bgColor,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 18.h),
                    child: Center(
                      child: Text(
                        // TODO(l10n): add `planMeetUp` to app_en.arb + gen-l10n.
                        'Plan Meet Up',
                        style: context.themes.textStyles.body.mBody24.copyWith(
                          color: color.textColors.textWhite,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsetsGeometry.only(
          bottom: 55.h,
        ),
        child: FloatingActionButton(
          onPressed: () => router.navigateToEvents(
            categoryName: locale.familyRelationships,
            context: context,
            categoryId: 3,
          ),
          backgroundColor: color.button.bgSecondary,
          shape: CircleBorder(),
          child: asset.plus.svg(
            width: 24.w,
            height: 24.h,
            color: color.button.bgPrimary,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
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
