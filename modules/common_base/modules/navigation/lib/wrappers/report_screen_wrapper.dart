import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/routes/report_router_impl.dart';
import 'package:reports/reports.dart';

@RoutePage()
class ReportScreenWrapper extends StatelessWidget {
  const ReportScreenWrapper({super.key, this.module = const ReportsDiModule()});

  final ReportsDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer(
          create: (_) => module.get<CreateReportBloc>(),
          builder: (_, bloc) {
          return BlocProvider<CreateReportBloc>(
              create: (_) => bloc,
            child: ReportScreen(
              router: ReportRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
