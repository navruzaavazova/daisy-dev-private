import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class BlocScope extends StatelessWidget {
  const BlocScope({
    required this.child,
    super.key,
    required this.diModule,
    this.statisticsDiModule = const StatisticsDiModule(),
  });
  final Widget child;
  final CoreDiModule diModule;
  final StatisticsDiModule statisticsDiModule;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => DailyStatsBloc(
            dailyStatsUseCase: statisticsDiModule.get<DailyStatsUseCase>(),
          ),
        )
      ],
      child: child,
    );
  }
}
