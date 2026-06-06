import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:work_study/work_study.dart';

@RoutePage()
class WorkStudyScreenWrapper extends StatelessWidget {
  const WorkStudyScreenWrapper({
    super.key,
    this.tasksModule = const TasksDiModule(),
  });

  final TasksDiModule tasksModule;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: tasksModule,
      child: BlocDisposer<GetTasksBloc>(
        create: (_) => tasksModule.get<GetTasksBloc>(),
        builder: (_, bloc) {
          return MultiBlocProvider(
            providers: [
              BlocProvider<GetTasksBloc>(create: (_) => bloc),
              BlocProvider<WorkWeekStatsCubit>(
                create: (_) => WorkWeekStatsCubit(
                  taskStatsUseCase: tasksModule.get<TaskStatsUseCase>(),
                  getCategoriesUseCase: tasksModule.get<GetCategoriesUseCase>(),
                ),
              ),
            ],
            child: WorkStudyScreen(
              router: WorkStudyRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
