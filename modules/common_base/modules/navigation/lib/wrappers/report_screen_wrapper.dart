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
      child: BlocDisposer<CreateReportBloc>(
        create: (_) => module.get<CreateReportBloc>(),
        builder: (_, createReportBloc) {
          return BlocProvider<CreateReportBloc>(
            create: (_) => createReportBloc,
            // Второй блок — данные нового макета отчётов. Провайдится здесь, а
            // не внутри [ReportsOverviewScreen]: экран строится из
            // [ReportScreen] по ветке подписки, и блок обязан быть выше неё.
            child: BlocDisposer<ReportsOverviewBloc>(
              create: (_) => module.get<ReportsOverviewBloc>(),
              builder: (_, overviewBloc) {
                return BlocProvider<ReportsOverviewBloc>(
                  create: (_) => overviewBloc,
                  // Экспорт в PDF — по той же причине здесь, рядом с
                  // [ReportsOverviewBloc].
                  child: BlocDisposer<ExportReportBloc>(
                    create: (_) => module.get<ExportReportBloc>(),
                    builder: (_, exportBloc) {
                      return BlocProvider<ExportReportBloc>(
                        create: (_) => exportBloc,
                        child: ReportScreen(
                          router: ReportRouterImpl(),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
