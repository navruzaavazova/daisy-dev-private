import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:actions/actions.dart';

class ChallengesWidget extends StatefulWidget {
  const ChallengesWidget({
    super.key,
    required this.todayChallenges,
    required this.completed,
    required this.planned,
    required this.toActivities,
  });
  final String todayChallenges;
  final String completed;
  final String planned;
  final VoidCallback toActivities;

  @override
  State<ChallengesWidget> createState() => _ChallengesWidgetState();
}

class _ChallengesWidgetState extends State<ChallengesWidget> {
  final List<ChallengeTask> _tasks = [
    ChallengeTask(title: 'Prepare a presentation for the performance'),
    ChallengeTask(
        title: 'Organize a presentation of a new product', done: true),
    ChallengeTask(title: 'Call the Beeline manager', done: true),
    ChallengeTask(title: 'Book tickets for event'),
    ChallengeTask(title: 'Review feedback'),
  ];

  bool _showAll = false;

  int get doneCount => _tasks.where((t) => t.done).length;
  @override
  Widget build(BuildContext context) {
    final planned = _tasks.length;
    final completed = doneCount;

    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: widget.toActivities,
          child: GreenTopRectangle(
            color: color.containerColors.pastelBgColor,
            child: Padding(
              padding: EdgeInsets.only(
                left: 15.w,
                top: 7.h,
                right: 18.w,
                bottom: 10.h,
              ),
              child: Column(
                spacing: 4.h,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TitleCompletedPlanned(
                        title: widget.todayChallenges,
                        completed: widget.completed,
                        planned: widget.planned,
                        subtitleColor: color.textColors.textWarmBlack,
                      ),
                      Text(
                        "$completed/$planned",
                        style: textStyle.body.sbBody32,
                      ),
                    ],
                  ),
                  EfficiencyLevel(
                    value: completed,
                    width: 322.w,
                    height: 11.h,
                    borderWidth: 2.h,
                    fillColor: color.progressColors.darkIndicatorColor,
                    bgColor: color.bgColors.transparent,
                    borderColor: color.progressColors.darkIndicatorColor,
                    maxValue: planned,
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 13.h,
            left: 15.w,
            right: 16.w,
            bottom: 10.h,
          ),
          child: Column(
            children: [
              ...List.generate(
                _showAll
                    ? _tasks.length
                    : (_tasks.length > 3 ? 3 : _tasks.length),
                (i) => ChallengeTaskTile(
                  task: _tasks[i],
                  onTap: () {
                    setState(() {
                      _tasks[i].done = !_tasks[i].done;
                    });
                  },
                ),
              ),
              if (_tasks.length > 3)
                SizedBox(
                  height: 13.h,
                  width: 13.w,
                  child: GestureDetector(
                    child: Icon(
                        _showAll
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: color.button.bgPrimary,
                        size: 13),
                    onTap: () => setState(() => _showAll = !_showAll),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
