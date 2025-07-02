import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.router,
  });
  final SplashRouter router;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigateToStart();
  }

  Future<void> navigateToStart() async {
    await Future.delayed(Duration(seconds: 3));
    if (mounted) {
      widget.router.navigateToStart(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final assets = Assets.icons;
    final color = context.themes.colors;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            assets.mainIcon.svg(),
            Padding(
              padding: EdgeInsets.only(
                top: 25.h,
              ),
              child: assets.daisyAiTextIcon.svg(),
            ),
          ],
        ),
      ),
    );
  }
}
