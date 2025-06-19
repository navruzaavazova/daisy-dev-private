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
        body: Center(
          child: Text('Hello Daisy'),
        ),
      ),
    );
  }
}
