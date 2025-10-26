import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class CreateHealthRecordScreenWrapper extends StatelessWidget {
  const CreateHealthRecordScreenWrapper({
    super.key,
    this.module = const HealthRecordDiModule(),
    required this.activityId,
  });

  final HealthRecordDiModule module;
  final int activityId;


  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<CreateHealthRecordBloc>(
          create: (context) => module.get<CreateHealthRecordBloc>(),
          builder: (_, bloc) {
            return BlocProvider<CreateHealthRecordBloc>(
              create: (_) => bloc,
              child: CreateHealthRecordScreen(
                  activityId: activityId,
                router: CreateHealthRecordRouterImpl(),
              ),
            );
          }),
    );
  }
}
