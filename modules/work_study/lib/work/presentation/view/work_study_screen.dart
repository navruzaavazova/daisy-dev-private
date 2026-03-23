import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';
import 'package:common_base/common_base.dart';

class WorkStudyScreen extends StatefulWidget {
  const WorkStudyScreen({
    super.key,
    required this.router,
  });
  final WorkStudyRouter router;

  @override
  State<WorkStudyScreen> createState() => _WorkStudyScreenState();
}

class _WorkStudyScreenState extends State<WorkStudyScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetActivitiesBloc>().add(
          FetchActivitiesEvent(
            categoryId: 1,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: color.bgColors.bgWhite,
      body: SizedBox.shrink(),
    );
  }
}
