import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class CreateHealthRecordScreen extends StatelessWidget {
  const CreateHealthRecordScreen({
    super.key,
    required this.router,
    required this.activityId,
  });
  final CreateHealthRecordRouter router;
  final int activityId;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    final asset = Assets.icons;
    return Scaffold(
      backgroundColor: color.bgColors.bgCadmiumGreen,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => router.back(context),
              child: asset.chevronLeft.svg(
                width: 17.w,
                height: 16.h,
              ),
            ),
            Spacer(
              flex: 1,
            ),
            asset.workIcon.svg(
              width: 20.w,
              height: 16.h,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 12.w,
              ),
              child: Text(
                //TODO add all health record locale
                "",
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10.h,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 15.w,
                ),
                child: Text(
                  ':',
                  style: textStyle.body.sbBody16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
