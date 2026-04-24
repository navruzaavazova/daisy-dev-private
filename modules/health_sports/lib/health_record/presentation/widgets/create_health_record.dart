import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:health_sports/health_sports.dart';

class CreateHealthRecord extends StatefulWidget {
  const CreateHealthRecord(
      {super.key,
      required this.activityId,
      required this.userId,
      required this.router,
      this.module = const HealthRecordDiModule()});
  final int activityId;
  final int userId;
  final HealthRecordsRouter router;
  final HealthRecordDiModule module;

  @override
  State<CreateHealthRecord> createState() => _CreateHealthRecordState();
}

class _CreateHealthRecordState extends State<CreateHealthRecord> {
  final TextEditingController _valueController = TextEditingController();
  HealthUnit _selectedUnit = HealthUnit.seconds;

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<CreateHealthRecordBloc>(
        create: (context) => widget.module.get<CreateHealthRecordBloc>(),
        builder: (_, bloc) {
          return BlocProvider<CreateHealthRecordBloc>(
            create: (_) => bloc,
            child:
                BlocConsumer<CreateHealthRecordBloc, CreateHealthRecordState>(
                    listener: (context, state) {
              if (state.status.isSuccess) {
                widget.router.back(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Created",
                      style: textStyle.body.sbBody16.copyWith(
                        color: color.textColors.textWhite,
                      ),
                    ),
                    backgroundColor: color.button.bgPrimary,
                  ),
                );
              } else if (state.status.isError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Error occurred",
                      style: textStyle.body.sbBody16.copyWith(
                        color: color.textColors.textWhite,
                      ),
                    ),
                    backgroundColor: color.textColors.textFireOral,
                  ),
                );
              }
            }, builder: (context, state) {
              return Padding(
                padding: EdgeInsets.only(
                  top: 20.h,
                  bottom: 20.h,
                  left: 10.w,
                  right: 10.w,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Center(
                      child: Text(
                        locale.createHealthRecord,
                        style: textStyle.heading.sbHead20,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          locale.enterUnits,
                          style: textStyle.body.sbBody14,
                        ),
                        HealthUnitDropdown(
                          value: _selectedUnit,
                          onChanged: (unit) {
                            setState(() => _selectedUnit = unit);
                          },
                        ),
                      ],
                    ),
                    TextInputField(
                      controller: _valueController,
                      label: locale.enterValue,
                      hintText: locale.exampleValue,
                      maxLength: 30,
                      onlyNumbers: true,
                      maxLengthEnforcement: MaxLengthEnforcement.enforced,
                    ),
                    CustomButton(
                      onPressed: () {
                        context.read<CreateHealthRecordBloc>().add(
                              SetCreateHealthRecordEvent(
                                user: widget.userId,
                                activity: widget.activityId,
                                unit: _selectedUnit.nameString,
                                value: double.parse(_valueController.text),
                                source: 'manual',
                              ),
                            );
                      },
                      borderRadius: 15.r,
                      buttonColor: color.button.bgPrimary,
                      height: 50,
                      width: double.infinity,
                      child: Text(
                        locale.save,
                        style: textStyle.body.sbBody16.copyWith(
                          color: color.textColors.textWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
