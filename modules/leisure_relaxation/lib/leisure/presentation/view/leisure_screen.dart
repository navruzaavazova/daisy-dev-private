import 'package:actions/actions.dart';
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

  static const double _horizontalPadding = 20;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final icon = Assets.icons;
    // TEMP: превью пустого экрана нового пользователя. Убрать вместе с
    // подключением реального «нет данных» условия.
    // return LeisureEmptyScreen(router: router);
    // ignore: dead_code
    return Updater(
      // Coming back from the relax flow (or any pushed screen) re-fetches the
      // activities so a just-created one shows up right away.
      onResume: () => context.read<GetActivitiesBloc>().add(
            LeisureActivitiesQuery.event(),
          ),
      child: Scaffold(
        backgroundColor: color.bgColors.bgWhite,
        // Mic straight into the relax flow — the same affordance the home
        // screen uses, tinted dark so it reads on this white background.
        floatingActionButton: RoundButton(
          idleColor: color.button.bgDark200,
          onTap: () => router.navigateToRelaxInteraction(context),
          child: icon.icMic01.svg(
            width: 18.w,
            height: 18.h,
            color: color.textColors.textWhite,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        appBar: MainTopBar(
          title: locale.relaxation,
          isNotificationEnabled: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 22.h,
              horizontal: _horizontalPadding.w,
            ),
            child: SingleChildScrollView(
              child: Column(
                spacing: 30.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const RelaxedHours(
                    hours: 2,
                    minutes: 12,
                  ),
                  const TimesWidget(
                    time: TimesModel(
                      activeTimeMinutes: 12,
                      leisureTimeMinutes: 12,
                    ),
                  ),
                  DailyHealth(
                    onMore: () => router.navigateToLeisureActivities(context),
                  ),
                  const LifeBalance(),
                  const MonthlyRelaxedHours(),
                  // Пока только UI: обработчик Add подключим вместе с флоу
                  // создания активности.
                  const AddTaskCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
