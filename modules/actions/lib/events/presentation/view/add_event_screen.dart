import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen(
      {super.key,
      required this.router,
      required this.isEdit,
      required this.categoryId,
      this.eventId});

  final AddEventRouter router;
  final bool isEdit;
  final int? eventId;
  final int categoryId;

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _endTimeController = TextEditingController();
  int? _selectedCategory;
  String? _selectedStatus;
  String? _startTime;
  String? _endTime;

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
      body: BlocConsumer<CreateEventBloc, CreateEventState>(
        listener: (context, state) {
          if (state.status.isSuccess) {
            widget.router.navigateToEvents(categoryId: widget.categoryId, context: context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  locale.eventAdded,
                  style: TextStyle(
                    color: color.textColors.textWhite,
                  ),
                ),
                behavior: SnackBarBehavior.fixed,
                backgroundColor: color.button.bgPrimary,
                duration: Duration(seconds: 3),
              ),
            );
          } else if (state.status.isError) {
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
                  maxLength: 30,
                  maxLengthEnforcement: MaxLengthEnforcement.enforced,
                ),
                const SizedBox(height: 12),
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
                    context.read<CreateEventBloc>().add(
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
                  controller: TextEditingController(text: _endTime),
                  label: locale.endDate,
                  hintText: locale.enterEndTime,
                  readOnly: true,
                  onTap: () async {
                    final fullDate =
                        await showDateTime(context, DateTime.now());

                    context.read<CreateEventBloc>().add(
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
                      child: DropdownButtonFormField<int>(
                        style: textStyle.body.rBody14,
                        dropdownColor: color.button.bgPrimary,
                        iconEnabledColor: color.button.bgSecondary,
                        decoration: InputDecoration(
                          fillColor: color.button.bgPrimary,
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: color.textColors.textWhite.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color: color.textColors.textWhite.withValues(
                                  alpha: 0.5,
                                ),
                                width: 2),
                          ),
                        ),
                        value: 1,
                        items: [
                          DropdownMenuItem(
                            value: 1,
                            child: Text(
                              locale.tasks,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 2,
                            child: Text(
                              locale.meetings,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 3,
                            child: Text(
                              locale.calls,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 4,
                            child: Text(
                              locale.projects,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 5,
                            child: Text(
                              locale.reports,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 6,
                            child: Text(
                              locale.study,
                            ),
                          ),
                        ],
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
                      child: DropdownButtonFormField<String>(
                        style: textStyle.body.rBody14,
                        dropdownColor: color.button.bgPrimary,
                        iconEnabledColor: color.button.bgSecondary,
                        decoration: InputDecoration(
                          fillColor: color.button.bgPrimary,
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: color.textColors.textWhite.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color: color.textColors.textWhite.withValues(
                                  alpha: 0.5,
                                ),
                                width: 2),
                          ),
                        ),
                        value: "in_progress",
                        items: [
                          DropdownMenuItem(
                            value: "not_completed",
                            child: Text(
                              locale.notCompleted,
                            ),
                          ),
                          DropdownMenuItem(
                            value: "in_progress",
                            child: Text(
                              locale.inProgress,
                            ),
                          ),
                          DropdownMenuItem(
                            value: "completed",
                            child: Text(
                              locale.completed,
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          _selectedStatus = value;
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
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
                      onPressed: () {
                        final title = _titleController.text.trim();
                        final description = _descriptionController.text.trim();
                        final start = _startTimeController.text.trim();
                        final end = _endTimeController.text.trim();

                        if (title.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Title${locale.canNotBeEmpty}',
                                style: textStyle.body.mBody14),
                            behavior: SnackBarBehavior.fixed,
                            backgroundColor: color.button.bgPrimary,
                            duration: Duration(seconds: 3),
                          ));
                          return;
                        }
                        if (description.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Description ${locale.canNotBeEmpty}',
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
                              content: Text('Date ${locale.canNotBeEmpty}',
                                  style: textStyle.body.mBody14),
                              behavior: SnackBarBehavior.fixed,
                              backgroundColor: color.button.bgPrimary,
                              duration: Duration(seconds: 3),
                            ),
                          );
                          return;
                        }
                        context.read<CreateEventBloc>().add(
                              SetCreateEventEvent(
                                customId:
                                    "${_titleController.text}${DateTime.now()}",
                                title: _titleController.text,
                                description: _descriptionController.text,
                                category: _selectedCategory ?? 1,
                                startDate: DateTime.parse(
                                  _startTimeController.text,
                                ),
                                endDate: DateTime.parse(
                                  _endTimeController.text,
                                ),
                                status: _selectedStatus ?? "in_progress",
                                relatedPeople: [],
                                isGoogleSync: false,
                              ),
                            );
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
    );
  }
}
