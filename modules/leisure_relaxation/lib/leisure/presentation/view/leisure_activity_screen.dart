import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureActivityScreen extends StatelessWidget {
  const LeisureActivityScreen({
    super.key,
    required this.router,
  });
  final LeisureActivityRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    // final textStyle = context.themes.textStyles;
    // final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      body: SafeArea(child: Column(
        children: [],
      ))

    );
  }
}
