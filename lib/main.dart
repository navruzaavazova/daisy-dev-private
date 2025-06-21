import 'package:common_base/common_base.dart';
import 'package:common_base/design_system/themes/green/green.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        extensions: [
          greenThemeExtension
        ],
      ),
      home: Scaffold(
        backgroundColor: DaisyThemeColors.darkPastelGreen100,
        body: Center(
          child: Text('Hello Daisy', style: context.themes.textStyles.heading.sbHead20,),
        ),
      ),
    );
  }
}
