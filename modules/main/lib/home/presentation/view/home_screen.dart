import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:main/main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.router});
  final HomeRouter router;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: context.themes.colors.bgColors.bgGradient,
          center: Alignment(0, -0.3),
          stops: [0, 1],
          radius: 1.5
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
        ),

        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 30.h),
            child: Column(
              children: [
                DaisyFlower(),
              ],
            ),
          ),
        )
      ),
    );
  }
}
