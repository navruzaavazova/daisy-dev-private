import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';
import 'package:common_base/common_base.dart';

class WorkStudyScreen extends StatefulWidget {
  const WorkStudyScreen({
    super.key,
    required this.router,
  });
  final WorkStudyRouter router;

  @override
  State<WorkStudyScreen> createState() => _WorkStudyScreenState();
}

class _WorkStudyScreenState extends State<WorkStudyScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetActivitiesBloc>().add(
          FetchActivitiesEvent(
            categoryId: 1,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: color.bgColors.bgCadmiumGreen,
      appBar: CustomAppBar(
        title: locale.workStudy,
        avatar: CustomAvatar(
          onTap: () {},
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 1.5,
          imageUrl: '',
        ),
        leftIconPress: () => widget.router.navigateToBack(context),
        leftIcon: asset.backMain.svg(width: 17, height: 16),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.workIcon.svg(
          width: 20.w,
          height: 16.h,
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.only(
          top: 10.h,
          left: 10.w,
          right: 10.w,
          bottom: 10.h,
        ),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10.h,
            children: [
              CommonContainer(
                borderRadius: 15.r,
                borderColor: color.containerColors.bgColor,
                bgColor: color.containerColors.bgColor,
                child: StatisticsWidget(),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 10.h,
                  ),
                  child: GestureDetector(
                    onTap: () => widget.router
                        .navigateToActivities(
                      categoryId: 1,
                      categoryName: locale.workStudy,
                      context: context,
                    )
                        .then((_) {
                      WorkRefreshController(context).reloadAll();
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
              CommonContainer(
                borderRadius: 15.r,
                borderColor:
                    color.containerColors.pastelBgColor.withValues(alpha: 0.7),
                bgColor: color.containerColors.bgColor,
                child: ActivityWrapper(
                  todayChallenges: locale.todayChallenges,
                  completed: locale.completed,
                  planned: locale.planned,
                ),
              ),
              CommonContainer(
                borderRadius: 15.r,
                borderColor:
                    color.containerColors.pastelBgColor.withValues(alpha: 0.7),
                bgColor: color.containerColors.bgColor,
                child: RememberBalanceWidget(),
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
          onPressed: () => widget.router.navigateToEvents(
            categoryName: locale.workStudy,
            context: context,
            categoryId: 1,
          ).then((_) {
                      WorkRefreshController(context).reloadAll();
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
