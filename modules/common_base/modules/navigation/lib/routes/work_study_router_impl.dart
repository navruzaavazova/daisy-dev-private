import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';

class WorkStudyRouterImpl implements WorkStudyRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
