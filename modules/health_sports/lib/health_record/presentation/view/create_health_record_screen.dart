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
      // appBar: ,

    );
  }
}
