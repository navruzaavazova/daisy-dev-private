import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/routes/report_router_impl.dart';
import 'package:reports/reports.dart';

@RoutePage()
class ReportScreenWrapper extends StatelessWidget {
  const ReportScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return ReportScreen(
      router: ReportRouterImpl(),
    );
  }
}
