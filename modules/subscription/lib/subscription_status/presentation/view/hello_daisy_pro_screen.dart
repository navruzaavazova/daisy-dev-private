import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class HelloDaisyProScreen extends StatelessWidget {
  const HelloDaisyProScreen({
    super.key,
    required this.router,
  });

  final HelloDaisyProRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      appBar: AppBar(
        foregroundColor: color.button.bgSecondary,
        backgroundColor: color.bgColors.bgWarmBlack,
        leading: BackButton(onPressed: () => router.back(context)),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TODO: replace with the real Hello Daisy Pro design + localized copy
              Text(
                'Hello Daisy Pro',
                style: textStyle.body.mBody32.copyWith(
                  color: color.button.bgSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
