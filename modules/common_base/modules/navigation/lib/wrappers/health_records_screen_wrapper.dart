import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class HealthRecordsScreenWrapper extends StatelessWidget {
  const HealthRecordsScreenWrapper({
    required this.activityId,
    super.key,
    this.module = const HealthRecordDiModule(),
  });
  final HealthRecordDiModule module;
  final int activityId;
  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GetHealthRecordsBloc>(
          create: (context) => module.get<GetHealthRecordsBloc>(),
          builder: (_, bloc) {
            return BlocProvider<GetHealthRecordsBloc>(
              create: (_) => bloc,
              child: HealthRecordsScreen(
                  activityId: activityId,
                router: HealthRecordsRouterImpl(),
              ),
            );
          }),
    );
  }
}
