import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({
    super.key,
    required this.router,
  });
  final HealthRouter router;

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  @override
  void initState() {
    super.initState();
    healthInit();
  }

  Future<void> healthInit() async {
    context.read<AppleHealthBloc>().add(const InitializeAppleHealth());
    context.read<GoogleFitBloc>().add(const InitializeGoogleFit());
  }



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
          onTap: () => widget.router.navigateToProfile(context),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 2,
          imageUrl: '',
        ),
        leftIconPress: () => widget.router.navigateToBack(context),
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
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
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
            sliver: SliverToBoxAdapter(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 10.h,
                  ),
                  child: GestureDetector(
                    onTap: () => widget.router
                        .navigateToActivities(
                      categoryId: 2,
                      categoryName: locale.health,
                      context: context,
                    )
                        .then((_) {
                      HealthRefreshController(context).reloadAll();
                    }),
                    child: Text(
                      'All Activity',
                      style: textStyle.body.mBody14.copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: color.textColors.textWhite,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: 10.w,

            ),
            sliver: HealthActivityWrapper(
              router: widget.router,
              toCreateActivity: () => showDialog(
                context: context,
                builder: (_) => AddActivity(
                  isHealthRecord: true,
                  onActivityCreated: (activity) {
                    widget.router
                        .navigateToHealthRecords(
                      user: activity.user,
                      context: context,
                      activityId: activity.id,
                    )
                        .then((_) {
                      HealthRefreshController(context).reloadAll();
                    });
                  },
                  categoryId: 2,
                  back: () => widget.router.navigateToBack(
                    context,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: EdgeInsetsGeometry.only(
          bottom: 55.h,
        ),
        child: FloatingActionButton(
          onPressed: () => widget.router
              .navigateToEvents(
            categoryName: locale.health,
            context: context,
            categoryId: 1,
          )
              .then((_) {
            HealthRefreshController(context).reloadAll();
          }),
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
