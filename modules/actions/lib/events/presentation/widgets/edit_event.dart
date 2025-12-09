import 'dart:io';

import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EditEvent extends StatefulWidget {
  const EditEvent({
    required this.eventId,
    required this.customEventId,
    required this.title,
    required this.description,
    required this.startTime,
    required this.ednTime,
    required this.subCategory,
    required this.status,
    required this.back,
    required this.toWork,
    required this.source,
    required this.categoryId,
    required this.isSyncWithAppleCalendar,
    this.module = const EventsDiModule(),
    super.key,
  });
  final EventsDiModule module;
  final String customEventId;
  final EventId eventId;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime ednTime;
  final int subCategory;
  final String source;
  final String status;
  final bool isSyncWithAppleCalendar;
  final VoidCallback back;
  final VoidCallback toWork;
  final int categoryId;

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  late final TextEditingController _titleController;
  late final TextEditingController _startTimeController;
  late final TextEditingController _endTimeController;
  late final TextEditingController _descriptionController;
  final plugin = DeviceCalendarPlugin();

  int? _selectedCategory;
  String? _selectedStatus;
  DateTime? _startTime;
  DateTime? _endTime;
  String? _calendarId;

  @override
  void initState() {
    super.initState();
    _startTime = widget.startTime;
    _endTime = widget.ednTime;
    _titleController = TextEditingController(text: widget.title);
    _descriptionController = TextEditingController(
      text: widget.description,
    );
    _startTimeController = TextEditingController(
      text:
          "${Formatter.shortDateFormat.format(widget.startTime)}  ${Formatter.hoursDateFormat.format(widget.startTime)}",
    );
    _endTimeController = TextEditingController(
      text:
          "${Formatter.shortDateFormat.format(widget.ednTime)}  ${Formatter.hoursDateFormat.format(widget.ednTime)}",
    );
    getCalendarId();
  }

  Future<void> getCalendarId() async {
    final calendarsRes = await plugin.retrieveCalendars();
    final calendars = calendarsRes.data ?? [];
    final defaultCalendar = calendars.firstWhere(
      (c) => c.isDefault == true,
    );
    _calendarId = defaultCalendar.id;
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
      child: BlocDisposer<EditRemoveEventBloc>(
        create: (context) => widget.module.get<EditRemoveEventBloc>(),
        builder: (_, bloc) {
          return BlocProvider<EditRemoveEventBloc>(
            create: (_) => bloc,
            child: Dialog(
              backgroundColor: color.bgColors.bgWarmBlack,
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 20.h,
                  horizontal: 20.w,
                ),
                child: BlocConsumer<EditRemoveEventBloc, EditRemoveEventState>(
                  listener: (context, state) {
                    if (state.editStatus.isSuccess) {
                      widget.back();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            locale.eventEdited,
                            style: TextStyle(
                              color: color.textColors.textWhite,
                            ),
                          ),
                          behavior: SnackBarBehavior.fixed,
                          backgroundColor: color.button.bgPrimary,
                          duration: Duration(seconds: 3),
                        ),
                      );
                    } else if (state.editStatus.isError) {
                      widget.back();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            locale.eventDidntEdit,
                            style: TextStyle(
                              color: color.textColors.textWhite,
                            ),
                          ),
                          behavior: SnackBarBehavior.fixed,
                          backgroundColor: color.inputField.inputError,
                          duration: Duration(
                            seconds: 3,
                          ),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    final bloc = context.read<EditRemoveEventBloc>();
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
                                        'Are you sure you want to delete this event?',
                                    subStyle: textStyle.body.rBody14,
                                    rightText: 'Yes',
                                    leftText: 'No',
                                    buttonBgColor: color.button.bgPrimary,
                                    leftButton: widget.back,
                                    rightButton: () async {
                                      bloc.add(
                                        DeleteEventEvent(
                                          id: widget.eventId,
                                        ),
                                      );
                                      if (widget.isSyncWithAppleCalendar ==
                                          true) {
                                        final editAppleBloc = context
                                            .read<EditAppleCalendarBloc>();
                                        editAppleBloc.add(
                                          DeleteAppleCalendarEvent(
                                            eventId: widget.customEventId,
                                            calendarId: _calendarId!,
                                          ),
                                        );
                                      }
                                      widget.toWork();
                                      if (state.deleteStatus.isSuccess) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Activity deleted',
                                              style: TextStyle(
                                                color:
                                                    color.textColors.textWhite,
                                              ),
                                            ),
                                            behavior: SnackBarBehavior.fixed,
                                            backgroundColor:
                                                color.button.bgPrimary,
                                            duration: Duration(seconds: 3),
                                          ),
                                        );
                                      }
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
                          controller: _descriptionController,
                          minLines: 1,
                          maxLines: 3,
                          label: locale.description,
                          hintText: "Enter description",
                          maxLength: 60,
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
                              EventStartDate(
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
                              EventEndDate(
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
                                onChanged: (subCategory) {
                                  _selectedCategory = subCategory;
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
                        SizedBox(height: 12.h),
                        Row(
                          spacing: 20.w,
                          children: [
                            Text(
                              "${Platform.isIOS ? locale.syncWithAppleCalendar : locale.syncWithGoogleCalendar}:",
                              style: textStyle.body.sbBody16,
                            ),
                            Expanded(
                              child: Text(
                                widget.isSyncWithAppleCalendar == true
                                    ? locale.yes
                                    : locale.no,
                                style: textStyle.body.rBody16,
                              ),
                            ),
                          ],
                        ),
                        if (state.editStatus.isError) ...[
                          const SizedBox(height: 12),
                          Text(
                            locale.oops,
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
                              onPressed: () async {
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
                                if (widget.isSyncWithAppleCalendar == true) {
                                  final editAppleBloc =
                                      context.read<EditAppleCalendarBloc>();
                                  editAppleBloc.add(
                                    EditAppleEvent(
                                      calendarId: _calendarId!,
                                      appleEvent: AppleEventModel(
                                        id: widget.customEventId,
                                        title: _titleController.text,
                                        startTime:
                                            _startTime ?? widget.startTime,
                                        endTime: _endTime ?? widget.ednTime,
                                      ),
                                    ),
                                  );
                                }
                                bloc.add(
                                  SetEditEventEvent(
                                    customId: widget.customEventId,
                                    id: widget.eventId,
                                    title: _titleController.text,
                                    description: _descriptionController.text,
                                    category:
                                        _selectedCategory ?? widget.subCategory,
                                    startDate: _startTime ?? widget.startTime,
                                    endDate: _endTime ?? widget.ednTime,
                                    source: widget.source,
                                    status: _selectedStatus ?? widget.status,
                                    relatedPeople: [],
                                    
                                    isGoogleSync: false,
                                    isAppleSync: widget.isSyncWithAppleCalendar,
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
