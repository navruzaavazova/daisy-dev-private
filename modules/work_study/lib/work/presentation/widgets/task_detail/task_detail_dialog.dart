import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

import '../../../../localization/locale.dart';
import 'task_detail_state.dart';
import 'task_detail_status.dart';
import 'task_top_row.dart';

class TaskDetailDialog extends StatefulWidget {
  const TaskDetailDialog(
      {super.key,
      required this.date,
      required this.content,
      required this.edit,
      required this.delete,
      required this.back});
  final String date;
  final String content;
  final VoidCallback edit;
  final VoidCallback delete;
  final VoidCallback back;
  @override
  State<TaskDetailDialog> createState() => _TaskDetailDialogState();
}

class _TaskDetailDialogState extends State<TaskDetailDialog> {
  ValueNotifier<TaskDetailState> get dialogState => ValueNotifier(
        TaskDetailState(
          status: TaskDetailStatus.view,
          text: widget.content,
        ),
      );
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;

    return Material(
      color: color.colorTransparent.transparent,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 11.h,
              horizontal: 11.w,
            ),
            child: CommonContainer(
              borderRadius: 15.r,
              borderColor: color.containerColors.greenBorderColor,
              bgColor: color.colorTransparent.transparent,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 13.h,
                  horizontal: 23.w,
                ),
                child: ValueListenableBuilder<TaskDetailState>(
                  valueListenable: dialogState,
                  builder: (context, state, _) {
                    switch (state.status) {
                      case TaskDetailStatus.view:
                        return _buildView(
                          date: widget.date,
                          content: widget.content,
                          onDelete: widget.delete,
                          onEdit: () {
                            dialogState.value = state.copyWith(
                              status: TaskDetailStatus.edit,
                            );
                          },
                        );

                      case TaskDetailStatus.edit:
                        return TextField(
                          controller: TextEditingController(text: state.text),
                          onChanged: (v) {
                            dialogState.value = state.copyWith(text: v);
                          },
                        );

                      case TaskDetailStatus.success:
                        return Text("Done");
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildView({
    required String date,
    required String content,
    required VoidCallback onDelete,
    required VoidCallback onEdit,
  }) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final icon = Assets.icons;
    final locale = context.workLocale;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        TaskTopRow(back: widget.back),
        Text(
          date,
          style: textStyle.body.sfRBody12.copyWith(
            color: color.textColors.textGrey900,
          ),
        ),
        CommonContainer(
          borderRadius: 20.r,
          borderColor: color.button.bgSecondary,
          bgColor: color.button.bgSub,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 15.w,
              vertical: 15.h,
            ),
            child: Text(
              content,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textGrey900,
              ),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          spacing: 10.w,
          children: [
            CustomButton(
              onPressed: onDelete,
              borderRadius: 40.r,
              height: 71.h,
              width: 71.w,
              borderColor: color.button.bgSecondary,
              buttonColor: color.button.bgSub,
              child: icon.icTrashBin.svg(
                width: 18.w,
                height: 18.h,
              ),
            ),
            CustomButton(
              onPressed: onEdit,
              borderRadius: 40.r,
              height: 71.h,
              width: double.infinity,
              borderColor: color.button.bgSecondary,
              buttonColor: color.button.bgSub,
              child: Center(
                child: Text(
                  locale.editTask,
                  style: textStyle.body.sfMBody20,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildEdit({
    required String content,
    required VoidCallback onEdit,
    required TextEditingController controller,
  }) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final icon = Assets.icons;
    final locale = context.workLocale;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        TaskTopRow(back: widget.back),
        CommonContainer(
          borderRadius: 20.r,
          borderColor: color.button.bgSecondary,
          bgColor: color.button.bgSub,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 15.w,
              vertical: 15.h,
            ),
            child: TextField(
              controller: controller,
              maxLines: 2,
              minLines: 1,
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textGrey900,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          spacing: 10.w,
          children: [
            CustomButton(
              onPressed: onEdit,
              borderRadius: 40.r,
              height: 71.h,
              width: double.infinity,
              borderColor: color.button.bgSecondary,
              buttonColor: color.button.bgSub,
              child: Center(
                child: Text(
                  locale.updateTask,
                  style: textStyle.body.sfMBody20,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
