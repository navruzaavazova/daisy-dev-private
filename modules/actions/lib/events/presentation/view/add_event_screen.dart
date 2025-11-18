import 'dart:io';

import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({
    super.key,
    required this.router,
    required this.categoryId,
  });

  final AddEventRouter router;
  final int categoryId;

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _endTimeController = TextEditingController();
  final plugin = DeviceCalendarPlugin();
  int? _selectedCategory;
  String? _selectedStatus;
  String? _startTime;
  String? _endTime;
  bool? _isCalendarSync;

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
    final asset = Assets.icons;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => widget.router.navigateToBack(context),
              child: asset.chevronLeft.svg(
                width: 17.w,
                height: 16.h,
              ),
            ),
            Spacer(
              flex: 1,
            ),
            Text(
              locale.addEvent,
              style: textStyle.heading.sbHead20,
            ),
            Spacer(
              flex: 1,
            ),
          ],
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<CreateEventBloc, CreateEventState>(
            listener: (context, state) {
              if (state.status.isSuccess) {
                widget.router.navigateToBack(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      locale.eventAdded,
                    ),
                  ),
                );
              }
            },
          ),
          BlocListener<AddAppleEventBloc, AddAppleEventState>(
            listener: (context, state) {
              if (state.status.isSuccess) {
                final bloc = context.read<CreateEventBloc>();

                bloc.add(
                  SetCreateEventEvent(
                    customId: state.eventResult ??
                        "${_titleController.text}${DateTime.now()}",
                    title: _titleController.text,
                    description: _descriptionController.text,
                    category: _selectedCategory ?? 1,
                    startDate: DateTime.parse(_startTimeController.text),
                    endDate: DateTime.parse(_endTimeController.text),
                    status: _selectedStatus ?? "in_progress",
                    source: 'apple_calendar',
                    relatedPeople: [],
                    isAppleSync: true,
                    isGoogleSync: false,
                  ),
                );
              } else if (state.status.isError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Error sync with  Apple Calendar",
                    ),
                  ),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<CreateEventBloc, CreateEventState>(
          builder: (context, state) {
            final bloc = context.read<CreateEventBloc>();
            final appleEventBloc = context.read<AddAppleEventBloc>();
            return Padding(
              padding: EdgeInsetsGeometry.symmetric(
                vertical: 20.h,
                horizontal: 20.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextInputField(
                    controller: _titleController,
                    label: locale.title,
                    hintText: locale.enterTitle,
                    maxLength: 20,
                    maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  ),
                  SizedBox(height: 12.h),
                  TextInputField(
                    controller: _descriptionController,
                    minLines: 1,
                    maxLines: 3,
                    label: locale.description,
                    hintText: locale.enterDescription,
                    maxLength: 60,
                    maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  ),
                  const SizedBox(height: 12),
                  TextInputField(
                    controller: TextEditingController(text: _startTime),
                    label: locale.startDate,
                    hintText: locale.enterStartTime,
                    readOnly: true,
                    onTap: () async {
                      final fullDate =
                          await showDateTime(context, DateTime.now());
                      bloc.add(
                        SelectStartDate(
                          date: fullDate,
                        ),
                      );
                      _startTime = "${Formatter.shortDateFormat.format(
                        fullDate,
                      )}  ${Formatter.hoursDateFormat.format(
                        fullDate,
                      )}";
                      _startTimeController.text = fullDate.toIso8601String();
                    },
                  ),
                  const SizedBox(height: 12),
                  TextInputField(
                    controller: TextEditingController(
                      text: _endTime,
                    ),
                    label: locale.endDate,
                    hintText: locale.enterEndTime,
                    readOnly: true,
                    onTap: () async {
                      final fullDate = await showDateTime(
                        context,
                        DateTime.now(),
                      );

                      bloc.add(
                        SelectEndDate(
                          date: fullDate,
                        ),
                      );

                      _endTime =
                          "${Formatter.shortDateFormat.format(fullDate)}  ${Formatter.hoursDateFormat.format(
                        fullDate,
                      )}";
                      _endTimeController.text = fullDate.toIso8601String();
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    spacing: 20.w,
                    children: [
                      Text(
                        "${locale.category}:",
                        style: textStyle.body.sbBody16,
                      ),
                      Expanded(
                        child: SubCategoriesDropdown(
                          onChanged: (subCategory) {
                            _selectedCategory = subCategory;
                          },
                          categoryId: widget.categoryId,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    spacing: 20.w,
                    children: [
                      Text(
                        "${Platform.isIOS ? locale.syncWithAppleCalendar : locale.syncWithGoogleCalendar}:",
                        style: textStyle.body.sbBody16,
                      ),
                      Expanded(
                        child: YesNotDropdown(
                          onChanged: (value) async {
                            if (value == true) {
                              var hasPermissions =
                                  await plugin.hasPermissions();
                              if (hasPermissions.data != true) {
                                final result =
                                    await plugin.requestPermissions();
                                if (result.data != true) {
                                  setState(() {
                                    _isCalendarSync = false;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "Calendar permissions are required to sync events."),
                                    ),
                                  );
                                  return;
                                }
                              }

                              setState(() {
                                _isCalendarSync = true;
                              });
                            } else {
                              setState(() {
                                _isCalendarSync = false;
                                value = false;
                              });
                            }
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
                          onChanged: (value) {
                            _selectedStatus = value;
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 24.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => widget.router.navigateToBack(context),
                        child: Text(
                          locale.cancel,
                          style: textStyle.body.rBody14,
                        ),
                      ),
                      CustomButton(
                        isLoading: state.status.isLoading,
                        onPressed: () async {
                          final title = _titleController.text.trim();
                          final description =
                              _descriptionController.text.trim();
                          final start = _startTimeController.text.trim();
                          final end = _endTimeController.text.trim();
                          if (title.isEmpty ||
                              description.isEmpty ||
                              start.isEmpty ||
                              end.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(locale.canNotBeEmpty),
                                backgroundColor: color.button.bgPrimary,
                                duration: const Duration(seconds: 3),
                              ),
                            );
                            return;
                          }

                          if (_isCalendarSync == true && Platform.isIOS) {
                            final calendarsRes =
                                await plugin.retrieveCalendars();
                            final calendars = calendarsRes.data ?? [];
                            final defaultCalendar = calendars.firstWhere(
                              (c) => c.isDefault == true,
                            );

                            appleEventBloc.add(
                              AddAppleEvent(
                                calendarId: defaultCalendar.id,
                                title: title,
                                startTime: DateTime.parse(start),
                                endTime: DateTime.parse(end),
                              ),
                            );
                          } else {
                            // без синка сразу в бэкенд
                            bloc.add(
                              SetCreateEventEvent(
                                customId:
                                    "${_titleController.text}${DateTime.now()}",
                                title: title,
                                description: description,
                                category: _selectedCategory ?? 1,
                                startDate: DateTime.parse(start),
                                endDate: DateTime.parse(end),
                                status: _selectedStatus ?? "in_progress",
                                source: 'manual',
                                relatedPeople: [],
                                isAppleSync: false,
                                isGoogleSync: false,
                              ),
                            );
                          }
                         
                        },
                        borderRadius: 8.r,
                        buttonColor: color.button.bgPrimary,
                        height: 36.h,
                        width: 98.w,
                        child: Text(
                          locale.add,
                          style: textStyle.body.rBody14,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
