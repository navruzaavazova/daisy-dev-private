import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({
    super.key,
    required this.router,
  });
  final HealthRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgCadmiumGreen,
      appBar: CustomAppBar(
        title: locale.health,
        avatar: CustomAvatar(
          onTap: () => router.navigateToProfile(context),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 2,
          imageUrl:
              '',
        ),
        leftIconPress: () => router.navigateToBack(context),
        leftIcon: asset.backMain.svg(width: 17, height: 16),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.heartIcon.svg(
          width: 21.w,
          height: 21.h,
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            sliver: SliverToBoxAdapter(
              child: CommonContainer(
                borderRadius: 15.r,
                borderColor:
                    color.containerColors.pastelBgColor.withValues(alpha: 0.7),
                bgColor: color.containerColors.bgColor,
                child: RestTimeWidget(),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: 10.w,
            ),
            sliver: HealthActivityWrapper(
              router: router,
              toCreateActivity: () => showDialog(
                context: context,
                builder: (_) => AddActivity(
                  isHealthRecord: true,
                  onActivityCreated: (activity) {
                    router.navigateToHealthRecords(
                      user: activity.user,

                      context: context,
                      activityId: activity.id,
                    );
                  },
                  categoryId: 2,
                  back: () => router.navigateToBack(
                    context,
                  ),
                ),
              ),
            ),
          ),
        ],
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
