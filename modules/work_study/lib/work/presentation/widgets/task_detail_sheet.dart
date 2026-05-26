import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work/presentation/widgets/task_date_format.dart';

import '../../../localization/locale.dart';


enum TaskSheetOutcome { updated, deleted }

Future<TaskSheetOutcome?> showTaskDetailSheet(
  BuildContext context,
  TaskModel task,
) {
  final colors = context.themes.colors;
  return showModalBottomSheet<TaskSheetOutcome>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bgColors.bgWeak50,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => BlocProvider<TaskDetailCubit>(
      create: (_) => GetIt.I<TaskDetailCubit>(param1: task),
      child: const _TaskDetailSheet(),
    ),
  );
}

class _TaskDetailSheet extends StatefulWidget {
  const _TaskDetailSheet();

  @override
  State<_TaskDetailSheet> createState() => _TaskDetailSheetState();
}

class _TaskDetailSheetState extends State<_TaskDetailSheet> {
  late final TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: context.read<TaskDetailCubit>().state.task.title,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TaskDetailCubit, TaskDetailState>(
      listenWhen: (prev, next) =>
          prev.view != next.view ||
          (prev.error != next.error && next.error != null),
      listener: (context, state) {
        if (state.view == TaskDetailView.deleted) {
          Navigator.of(context).pop(TaskSheetOutcome.deleted);
          return;
        }
        final error = state.error;
        if (error != null) context.showFailureSnackBar(error);
      },
      builder: (context, state) {
        return AnimatedPadding(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: KeyedSubtree(
                key: ValueKey(state.view),
                child: _viewFor(context, state),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _viewFor(BuildContext context, TaskDetailState state) {
    final cubit = context.read<TaskDetailCubit>();
    switch (state.view) {
      case TaskDetailView.edit:
        return _EditView(
          controller: _titleController,
          submitting: state.submitting,
          onBack: cubit.showDetail,
          onSubmit: () => cubit.submitUpdate(_titleController.text),
        );
      case TaskDetailView.confirmDelete:
        return _ConfirmDeleteView(
          submitting: state.submitting,
          onCancel: cubit.showDetail,
          onConfirm: cubit.confirmDelete,
        );
      case TaskDetailView.updated:
        return _UpdatedView(
          task: state.task,
          onDone: () =>
              Navigator.of(context).pop(TaskSheetOutcome.updated),
        );
      case TaskDetailView.detail:
      case TaskDetailView.deleted:
        return _DetailView(
          task: state.task,
          onEdit: cubit.showEdit,
          onDelete: cubit.showConfirmDelete,
          onClose: () => Navigator.of(context).pop(),
        );
    }
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({this.onBack, required this.onClose});

  final VoidCallback? onBack;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;
    final icons = Assets.icons;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (onBack != null)
          _CircleIconButton(
            icon: Icon(Icons.arrow_back_ios_new),
            onTap: onBack!,
          ),
        if (onBack != null) SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                locale.taskDetails,
                style: textStyle.heading.sbHead20.copyWith(
                  color: colors.textColors.textGrey900,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                locale.youCanEditDelete,
                style: textStyle.body.sfRBody14.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        _CircleIconButton(icon: Padding(
          padding: const EdgeInsets.all(10.0),
          child: icons.workClose.svg(height: 44, width: 44),
        ), onTap: onClose,  color: colors.bgColors.bgWhite),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
   const _CircleIconButton({required this.icon, required this.onTap, this.buttonSize = const Size(44, 44), this.color, this.iconColor});

  final Widget icon;
  final VoidCallback onTap;
  final Size? buttonSize;
  final Color? color;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: buttonSize?.width.w,
        height: buttonSize?.height.h,
        decoration: BoxDecoration(
          color: color ?? colors.bgColors.bgWeak50,
          shape: BoxShape.circle,
        ),
        child: icon,
      ),
    );
  }
}

EdgeInsets _sheetPadding(BuildContext context) => EdgeInsets.only(
      left: 24.w,
      right: 24.w,
      top: 24.h,
      bottom: 24.h,
    );

class _DetailView extends StatelessWidget {
  const _DetailView({
    required this.task,
    required this.onEdit,
    required this.onDelete,
    required this.onClose,
  });

  final TaskModel task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;
    final day = task.startTime ?? task.createdAt;
    final icons = Assets.icons;

    return Padding(
      padding: _sheetPadding(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SheetHeader(onClose: onClose),
          SizedBox(height: 24.h),
          Text(
            dayHeaderLabel(day),
            style: textStyle.body.sfRBody13.copyWith(
              color: colors.textColors.textGrey700,
            ),
          ),
          SizedBox(height: 10.h),
          CommonContainer(
            width: double.infinity,
            borderRadius: 20.r,
            borderColor: colors.button.bgSecondary,
            bgColor: colors.button.bgSub,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
              child: Text(
                task.title,
                style: textStyle.body.sfRBody14.copyWith(
                  color: colors.textColors.textGrey900,
                ),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              _CircleIconButton(
                color: colors.bgColors.bgWhite,
                icon: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: icons.icTrashBin.svg(width: 44, height: 44),
                ),
                onTap: onDelete,
                buttonSize: const Size(71, 71),
                iconColor: colors.textColors.textRed400,
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: PrimarySolidButton(
                  onPressed: onEdit,
                  label: locale.editTask,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConfirmDeleteView extends StatelessWidget {
  const _ConfirmDeleteView({
    required this.submitting,
    required this.onCancel,
    required this.onConfirm,
  });

  final bool submitting;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;

    return Padding(
      padding: _sheetPadding(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SheetHeader(onBack: onCancel, onClose: onCancel),
          SizedBox(height: 24.h),
          Text(
            locale.deleteConfirmMessage,
            textAlign: TextAlign.center,
            style: textStyle.body.sfRBody16.copyWith(
              color: colors.textColors.textGrey900,
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: PrimarySolidButton(
                  onPressed: submitting ? null : onCancel,
                  backgroundColor: colors.button.bgSub,
                  textColor: colors.textColors.textGrey900,
                  label: locale.cancel,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: PrimarySolidButton(
                  onPressed: onConfirm,
                  isLoading: submitting,
                  backgroundColor: colors.textColors.textRed400,
                  label: locale.delete,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EditView extends StatelessWidget {
  const _EditView({
    required this.controller,
    required this.submitting,
    required this.onBack,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final bool submitting;
  final VoidCallback onBack;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;

    return Padding(
      padding: _sheetPadding(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SheetHeader(onBack: onBack, onClose: onBack),
          SizedBox(height: 24.h),
          TextField(
            controller: controller,
            minLines: 2,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            style: textStyle.body.sfRBody16.copyWith(
              color: colors.textColors.textGrey900,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              filled: true,
              fillColor: colors.button.bgSub,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: colors.button.bgGrey200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: colors.button.bgGrey200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(
                  color: colors.textColors.textBrand700,
                  width: 1.5,
                ),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          PrimarySolidButton(
            onPressed: onSubmit,
            isLoading: submitting,
            label: locale.updateTask,
          ),
        ],
      ),
    );
  }
}

class _UpdatedView extends StatelessWidget {
  const _UpdatedView({required this.task, required this.onDone});

  final TaskModel task;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;

    return Padding(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 32.h,
        bottom: 24.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: SuccessCheck(size: 75)),
          SizedBox(height: 20.h),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: locale.yourTaskUpdate,
              style: textStyle.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
              children: [
                TextSpan(
                  text: '${locale.successfully} ',
                  style: textStyle.heading.cDRHead24.copyWith(
                    color: colors.textColors.textBrand700,
                  ),
                ),
                TextSpan(text: locale.done),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          PrimarySolidButton(onPressed: onDone, label: locale.goToWork),
        ],
      ),
    );
  }
}
