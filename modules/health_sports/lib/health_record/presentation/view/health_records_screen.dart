import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthRecordsScreen extends StatefulWidget {
  const HealthRecordsScreen(
      {super.key,
      required this.router,
      required this.activityId,
      required this.user});
  final HealthRecordsRouter router;
  final int activityId;
  final int user;

  @override
  State<HealthRecordsScreen> createState() => _HealthRecordsScreenState();
}

class _HealthRecordsScreenState extends State<HealthRecordsScreen> {
  @override
  initState() {
    super.initState();
    context.read<GetHealthRecordsBloc>().add(
          FetchHealthRecordsEvent(
            activityId: widget.activityId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    final asset = Assets.icons;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => widget.router.back(context),
              child: asset.chevronLeft.svg(
                width: 17.w,
                height: 16.h,
              ),
            ),
            Spacer(
              flex: 1,
            ),
            asset.heartIcon.svg(
              width: 20.w,
              height: 16.h,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 12.w,
              ),
              child: Text(
                locale.healthRecords,
                style: textStyle.heading.sbHead20,
              ),
            ),
            Spacer(
              flex: 1,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: 22.h,
            left: 10.w,
            right: 10.w,
            bottom: 10.h,
          ),
          child: BlocBuilder<GetHealthRecordsBloc, GetHealthRecordsState>(
            builder: (context, state) {
              if (state.status.isLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: color.button.bgSecondary,
                  ),
                );
              } else if (state.status.isSuccess) {
                final healthRecords = state.listHealthRecords ?? [];

                return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10.h,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: 15.w,
                        ),
                        child: Text(
                          '${locale.allHealthRecords} :',
                          style: textStyle.body.sbBody16,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => showModalBottomSheet(
                          backgroundColor: color.bgColors.bgDeepJungleGreen,
                          context: context,
                          builder: (context) => CreateHealthRecord(
                            userId: widget.user,
                            activityId: widget.activityId,
                            router: widget.router,
                          ),
                        ),
                        child: AddHealthRecordButton(),
                      ),
                      Column(
                          spacing: 12.h,
                          children: healthRecords.map((record) {
                            return HealthRecordWidget(
                              units: record.unit,
                              value: record.value,
                              source: record.source,
                              onEditTap: () {},
                            );
                          }).toList())
                    ]);
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10.h,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: 15.w,
                    ),
                    child: Text(
                      '${locale.allHealthRecords} :',
                      style: textStyle.body.sbBody16,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => showModalBottomSheet(
                      backgroundColor: color.bgColors.bgDeepJungleGreen,
                      context: context,
                      builder: (context) => CreateHealthRecord(
                        userId: widget.user,
                        activityId: widget.activityId,
                        router: widget.router,
                      ),
                    ),
                    child: AddHealthRecordButton(),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
