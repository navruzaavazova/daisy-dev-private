import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureScreen extends StatelessWidget {
  const LeisureScreen({
    super.key,
    required this.router,
    this.module = const ActivitiesDiModule(),
  });
  final LeisureRouter router;
  final ActivitiesDiModule module;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgCadmiumGreen,
      appBar: CustomAppBar(
        title: locale.leisure,
        avatar: CustomAvatar(
          onTap: () => router.navigateToProfile(context),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 2,
          imageUrl: '',
        ),
        leftIconPress: () => router.navigateToBack(context),
        leftIcon: asset.backMain.svg(width: 17, height: 16),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.restIcon.svg(
          width: 21.w,
          height: 21.h,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
          horizontal: 10.w,
        ),
        child: Column(
          spacing: 10.h,
          children: [
            CommonContainer(
              borderRadius: 15.r,
              borderColor: color.containerColors.greenBorderColor.withValues(
                alpha: 0.7,
              ),
              bgColor: color.containerColors.bgColor,
              child: LeisureDashboard(),
            ),
            CommonContainer(
              borderRadius: 15.r,
              borderColor: color.containerColors.greenBorderColor.withValues(
                alpha: 0.7,
              ),
              bgColor: color.containerColors.bgColor,
              child: LeisureBalance(),
            ),
            DiScopeWidget(
              module: module,
              child: BlocDisposer<GetActivitiesBloc>(
                create: (context) => module.get<GetActivitiesBloc>(),
                builder: (_, bloc) {
                  return BlocProvider<GetActivitiesBloc>(
                    create: (_) => bloc,
                    child: LeisureLatestActivities(
                      router: router,
                      onTap: () => router
                          .navigateToLeisureActivity(
                        context: context,
                        categoryId: 4,
                        categoryName: locale.leisure,
                      )
                          .then((_) {
                        LeisureRefreshController(context).reloadAll();
                      }),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsetsGeometry.only(
          bottom: 55.h,
        ),
        child: FloatingActionButton(
          onPressed: () => router
              .navigateToEvents(
            categoryName: locale.leisure,
            context: context,
            categoryId: 1,
          )
              .then((_) {
            LeisureRefreshController(context).reloadAll();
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
