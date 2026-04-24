import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EditActivity extends StatefulWidget {
  const EditActivity({
    required this.activityId,
    required this.title,
    required this.startTime,
    required this.ednTime,
    required this.subCategory,
    required this.status,
    required this.back,
    required this.toActivities,
    required this.categoryId,
    this.customActivityId,
    this.eventId,
    this.module = const ActivitiesDiModule(),
    super.key,
  });
  final ActivitiesDiModule module;
  final int? eventId;
  final String? customActivityId;
  final ActivityId activityId;
  final int categoryId;
  final String title;
  final DateTime startTime;
  final DateTime ednTime;
  final int subCategory;
  final String status;
  final VoidCallback back;
  final VoidCallback toActivities;

  @override
  State<EditActivity> createState() => _EditActivityState();
}

class _EditActivityState extends State<EditActivity> {
  late final TextEditingController _titleController;
  late final TextEditingController _startTimeController;
  late final TextEditingController _endTimeController;

  int? _selectedCategory;
  String? _selectedStatus;
  DateTime? _startTime;
  DateTime? _endTime;

  @override
  void initState() {
    super.initState();
    _startTime = widget.startTime;
    _endTime = widget.ednTime;
    _titleController = TextEditingController(text: widget.title);
    _startTimeController = TextEditingController(
      text:
          "${Formatter.shortDateFormat.format(widget.startTime)}  ${Formatter.hoursDateFormat.format(widget.startTime)}",
    );
    _endTimeController = TextEditingController(
      text:
          "${Formatter.shortDateFormat.format(widget.ednTime)}  ${Formatter.hoursDateFormat.format(widget.ednTime)}",
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.actionLocale;
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<EditActivityBloc>(
        create: (context) => widget.module.get<EditActivityBloc>(),
        builder: (_, bloc) {
          return BlocProvider<EditActivityBloc>(
            create: (_) => bloc,
            child: Dialog(
              backgroundColor: color.bgColors.bgWarmBlack,
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 20.h,
                  horizontal: 20.w,
                ),
                child: BlocConsumer<EditActivityBloc, EditActivityState>(
                  listener: (context, state) {
                    if (state.editStatus.isSuccess) {
                      widget.back();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            locale.activtiyAdded,
                            style: TextStyle(
                              color: color.textColors.textWhite,
                            ),
                          ),
                          behavior: SnackBarBehavior.fixed,
                          backgroundColor: color.button.bgPrimary,
                          duration: Duration(seconds: 3),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    final bloc = context.read<EditActivityBloc>();
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Spacer(
                              flex: 1,
                            ),
                            Text(
                              locale.edit,
                              style: textStyle.heading.sbHead20,
                            ),
                            Spacer(
                              flex: 1,
                            ),
                            GestureDetector(
                              onTap: () => showDialog(
                                context: context,
                                builder: (_) {
                                  return CustomDialog(
                                    bgColor: color.bgColors.bgWarmBlack,
                                    title: 'Confirm Deletion',
                                    titleStyle: textStyle.body.sbBody14,
                                    subtitle:
                                        'Are you sure you want to delete this activity?',
                                    subStyle: textStyle.body.rBody14,
                                    rightText: 'Yes',
                                    leftText: 'No',
                                    buttonBgColor: color.button.bgPrimary,
                                    leftButton: widget.back,
                                    rightButton: () async {
                                      bloc.add(
                                        DeleteActivityEvent(
                                          activityId: widget.activityId,
                                        ),
                                      );
                                      widget.toActivities();
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            state.deleteStatus.isSuccess
                                                ? 'Activity deleted'
                                                : 'Activity didn\'t delete',
                                            style: TextStyle(
                                              color: color.textColors.textWhite,
                                            ),
                                          ),
                                          behavior: SnackBarBehavior.fixed,
                                          backgroundColor:
                                              color.button.bgPrimary,
                                          duration: Duration(seconds: 3),
                                        ),
                                      );
                                    },
                                    borderColor:
                                        color.colorTransparent.transparent,
                                  );
                                },
                              ),
                              child: Icon(
                                Icons.delete,
                                color: color.button.bgPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        TextInputField(
                          controller: _titleController,
                          label: locale.title,
                          hintText: "Enter title",
                          maxLength: 30,
                          maxLengthEnforcement: MaxLengthEnforcement.enforced,
                        ),

                        const SizedBox(height: 12),
                        TextInputField(
                          controller: _startTimeController,
                          label: locale.startDate,
                          hintText: "Enter start time",
                          readOnly: true,
                          onTap: () async {
                            final fullDate =
                                await showDateTime(context, widget.startTime);
                            _startTime = fullDate;
                            bloc.add(
                              EditStartDate(
                                date: fullDate,
                              ),
                            );
                            _startTimeController.text =
                                "${Formatter.shortDateFormat.format(fullDate)}  ${Formatter.hoursDateFormat.format(
                              fullDate,
                            )}";
                          },
                        ),
                        const SizedBox(height: 12),
                        TextInputField(
                          controller: _endTimeController,
                          label: locale.endDate,
                          hintText: "Enter end time",
                          readOnly: true,
                          onTap: () async {
                            final fullDate =
                                await showDateTime(context, widget.ednTime);
                            _endTime = fullDate;
                            bloc.add(
                              EditEndDate(
                                date: fullDate,
                              ),
                            );

                            _endTimeController.text =
                                "${Formatter.shortDateFormat.format(fullDate)}  ${Formatter.hoursDateFormat.format(fullDate)}";
                            _endTimeController.text =
                                fullDate.toIso8601String();
                          },
                        ),
                        const SizedBox(height: 12),
                        // SubCategoriesDropdown(
                        //   onChanged: (subCategory) {
                        //     _selectedCategory = subCategory;
                        //   },
                        // ),
                        Row(
                          spacing: 20.w,
                          children: [
                            Text(
                              "${locale.category}:",
                              style: textStyle.body.sbBody16,
                            ),
                            Expanded(
                              child: SubCategoriesDropdown(
                                categoryId: widget.categoryId,
                                onChanged: (value) {
                                  _selectedCategory = value;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          spacing: 20.w,
                          children: [
                            Text(
                              "${locale.status}:",
                              style: textStyle.body.sbBody16,
                            ),
                            Expanded(
                              child: StatusDropdown(
                                value: widget.status,
                                onChanged: (value) {
                                  _selectedStatus = value;
                                },
                              ),
                            ),
                          ],
                        ),
                        if (state.editStatus.isError) ...[
                          const SizedBox(height: 12),
                          Text(
                            state.eventError?.first ?? locale.oops,
                            style: textStyle.body.mBody14.copyWith(
                              color: color.textColors.textFireOral,
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: widget.back,
                              child: Text(
                                locale.cancel,
                                style: textStyle.body.rBody14,
                              ),
                            ),
                            CustomButton(
                              isLoading: state.editStatus.isLoading,
                              onPressed: () {
                                final title = _titleController.text.trim();
                                final start = _startTimeController.text.trim();
                                final end = _endTimeController.text.trim();

                                if (title.isEmpty) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text(
                                        'Title ${locale.canNotBeEmpty}',
                                        style: textStyle.body.mBody14),
                                    behavior: SnackBarBehavior.fixed,
                                    backgroundColor: color.button.bgPrimary,
                                    duration: Duration(seconds: 3),
                                  ));
                                  return;
                                }

                                if (start.isEmpty || end.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          'Date ${locale.canNotBeEmpty}',
                                          style: textStyle.body.mBody14),
                                      behavior: SnackBarBehavior.fixed,
                                      backgroundColor: color.button.bgPrimary,
                                      duration: Duration(seconds: 3),
                                    ),
                                  );
                                  return;
                                }

                                bloc.add(
                                  SetEditActivityEvent(
                                    customActivityId: widget.customActivityId ??
                                        "custom_activity_${DateTime.now().millisecondsSinceEpoch}",
                                    activityId: widget.activityId,
                                    event: widget.eventId,
                                    title: _titleController.text,
                                    subCategory:
                                        _selectedCategory ?? widget.subCategory,
                                    startTime: _startTime ?? widget.startTime,
                                    endTime: _endTime ?? widget.ednTime,
                                    status: _selectedStatus ?? widget.status,
                                  ),
                                );
                              },
                              borderRadius: 8.r,
                              buttonColor: color.button.bgPrimary,
                              height: 36.h,
                              width: 98.w,
                              child: Text(
                                locale.edit,
                                style: textStyle.body.rBody14,
                              ),
                            ),
                          ],
                        )
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
