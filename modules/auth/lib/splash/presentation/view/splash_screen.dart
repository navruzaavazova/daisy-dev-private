import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    required this.router,
    super.key,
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
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    final locale = context.appLocale;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            bottom: 0,
            right: 0,
            child: Assets.images.grassImage.image(fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Assets.images.background.image(fit: BoxFit.cover),
          ),
          BlocListener<SplashBloc, SplashState>(
            listener: (context, state) {
              if (state.status.isSuccess) {
                final session = state.session;
                final isLoggedIn =
                    session == SplashSessionResult.authenticated ||
                        session == SplashSessionResult.offline;
                if (isLoggedIn) {
                  // verify уже выполнен здесь → на Home повторять не нужно.
                  widget.router
                      .navigateToMain(context: context, skipVerify: true);
                } else {
                  widget.router.navigateToStart(context);
                }
              } else if (state.status.isError) {
                widget.router.navigateToStart(context);
              }
            },
            child: SafeArea(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.only(
                  top: 48.h,
                  right: 22.w,
                  left: 22.w,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    icon.icDaisyHappy.svg(
                      width: 245.w,
                      height: 250.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: 20.h,
                        bottom: 36.h,
                      ),
                      child: Column(
                        children: [
                          Text(
                            locale.welcomeToDaisy,
                            style: textStyle.heading.cDLHead48.copyWith(
                              color: const Color(0xff08121E),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            locale.daisy,
                            style: textStyle.heading.cDSBHead48.copyWith(
                              color: const Color(0xff08121E),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
