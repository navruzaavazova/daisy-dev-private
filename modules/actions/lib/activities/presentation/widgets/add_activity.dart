import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddActivity extends StatefulWidget {
  const AddActivity({
    this.eventId,
    required this.back,
    required this.categoryId,
    this.toHealthRecords,
    this.module = const ActivitiesDiModule(),
    super.key,
  });
  final int? eventId;
  final VoidCallback? toHealthRecords;

  final ActivitiesDiModule module;
  final VoidCallback back;
  final int categoryId;

  @override
  State<AddActivity> createState() => _AddActivityState();
}

class _AddActivityState extends State<AddActivity> {
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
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
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<CreateActivityBloc>(
        create: (context) => widget.module.get<CreateActivityBloc>(),
        builder: (_, bloc) {
          return BlocProvider<CreateActivityBloc>(
            create: (_) => bloc,
            child: Dialog(
              backgroundColor: color.bgColors.bgWarmBlack,
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 20.h,
                  horizontal: 20.w,
                ),
                child: BlocConsumer<CreateActivityBloc, CreateActivityState>(
                  listener: (context, state) {
                    if (state.status.isSuccess) {
                      if (widget.toHealthRecords != null) {
                        widget.toHealthRecords!();
                      } else {
                        widget.back();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              locale.activtiyAdded,
                              style: textStyle.body.mBody14,
                            ),
                            behavior: SnackBarBehavior.fixed,
                            backgroundColor: color.button.bgPrimary,
                            duration: Duration(
                              seconds: 3,
                            ),
                          ),
                        );
                      }
                    }
                  },
                  builder: (context, state) {
                    final bloc = context.read<CreateActivityBloc>();
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            locale.addActivity,
                            style: textStyle.heading.sbHead20,
                          ),
                        ),
                        SizedBox(height: 20.h),
                        TextInputField(
                          controller: _titleController,
                          label: locale.title,
                          hintText: locale.enterTitle,
                          maxLength: 30,
                          maxLengthEnforcement: MaxLengthEnforcement.enforced,
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        TextInputField(
                          controller: TextEditingController(text: _startTime),
                          label: locale.startDate,
                          hintText: locale.enterStartTime,
                          readOnly: true,
                          onTap: () async {
                            final fullDate =
                                await showDateTime(context, DateTime.now());
                            bloc.add(StartDate(date: fullDate));
                            _startTime =
                                "${Formatter.shortDateFormat.format(fullDate)}  ${Formatter.hoursDateFormat.format(
                              fullDate,
                            )}";
                            _startTimeController.text =
                                fullDate.toIso8601String();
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
                            bloc.add(EndDate(date: fullDate));

                            _endTime =
                                "${Formatter.shortDateFormat.format(fullDate)}  ${Formatter.hoursDateFormat.format(
                              fullDate,
                            )}";
                            _endTimeController.text =
                                fullDate.toIso8601String();
                          },
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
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
                                onChanged: (value) {
                                  _selectedStatus = value;
                                },
                              ),
                            ),
                          ],
                        ),
                        if (state.status.isError) ...[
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
                              isLoading: state.status.isLoading,
                              onPressed: () {
                                final title = _titleController.text.trim();
                                final start = _startTimeController.text.trim();
                                final end = _endTimeController.text.trim();

                                if (title.isEmpty) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text(
                                        '${locale.title} ${locale.canNotBeEmpty}',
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
                                          '${locale.date} ${locale.canNotBeEmpty}',
                                          style: textStyle.body.mBody14),
                                      behavior: SnackBarBehavior.fixed,
                                      backgroundColor: color.button.bgPrimary,
                                      duration: Duration(seconds: 3),
                                    ),
                                  );
                                  return;
                                }

                                bloc.add(
                                  SetCreateActivityEvent(
                                    customActivityId:
                                        "custom_activity_${DateTime.now().millisecondsSinceEpoch}",
                                    event: widget.eventId,
                                    title: _titleController.text,
                                    subCategory: _selectedCategory ?? 1,
                                    startTime: DateTime.parse(
                                      _startTimeController.text,
                                    ),
                                    endTime: DateTime.parse(
                                      _endTimeController.text,
                                    ),
                                    status: _selectedStatus ?? "in_progress",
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
