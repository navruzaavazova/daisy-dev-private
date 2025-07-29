import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:work_study/work_study.dart';

@RoutePage()
class WorkStudyScreenWrapper extends StatelessWidget {
  const WorkStudyScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return WorkStudyScreen(
      router: WorkStudyRouterImpl(),
    );
  }
}
