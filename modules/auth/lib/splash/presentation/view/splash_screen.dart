import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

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
    context.read<SplashBloc>().add(
          SetSplashEvent(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final assets = Assets.icons;
    final image = Assets.images;
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state.status.isSuccess) {
          if (state.readToken != null &&
              (state.readToken?.isNotEmpty ?? false)) {
            widget.router.navigateToMain(context: context, skipVerify: false);
          } else {
            widget.router.navigateToStart(context);
          }
        } else if (state.status.isError) {
          widget.router.navigateToStart(context);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: image.bgSignUp.provider(),
            fit: BoxFit.cover,

          ),
        ),
        child: Scaffold(
          backgroundColor: Color(0xffF5F4F9),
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
        ),
      ),
    );
  }
}
