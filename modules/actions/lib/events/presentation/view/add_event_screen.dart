import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AddEventScreen extends StatelessWidget {
  const AddEventScreen(
      {super.key, required this.router, required this.isEdit, this.eventId});

  final AddEventRouter router;
  final bool isEdit;
  final int? eventId;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.actionLocale;
    final asset = Assets.icons;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => router.navigateToBack(context),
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
      body: Center(
        child: Text(''),
      ),
    );
  }
}
