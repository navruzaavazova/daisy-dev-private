import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class NameIntroScreen extends StatefulWidget {
  const NameIntroScreen({
    super.key,
    required this.router,
  });

  final NameIntroRouter router;

  @override
  State<NameIntroScreen> createState() => _NameIntroScreenState();
}

class _NameIntroScreenState extends State<NameIntroScreen> {
  late final Stream<int> _dotStream;

  @override
  void initState() {
    super.initState();
    _dotStream =
        Stream.periodic(const Duration(milliseconds: 500), (i) => (i % 3) + 1);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) widget.router.navigateToNameField(context);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        locale.signUp,
                        style: textStyle.heading.cDSBHead36.copyWith(
                          color: color.textColors.textBrand700,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Divider(
                    height: 1.h,
                    color: color.progressColors.lineGrey400,
                    indent: 12.w,
                    endIndent: 12.w,
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 40.h,
                    ),
                    child: Hero(
                      tag: 'aiPetal',
                      child: image.newAiPetal.image(width: 200, height: 200),
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${locale.hey} ',
                          style: textStyle.heading.cDLHead48.copyWith(
                            color: color.textColors.textBrand900,
                          ),
                        ),
                        TextSpan(
                          text: 'John!',
                          style: textStyle.heading.cDSBHead48.copyWith(
                            color: color.textColors.textBrand900,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
                  StreamBuilder<int>(
                    stream: _dotStream,
                    initialData: 1,
                    builder: (context, snapshot) {
                      final questions = '?' * (snapshot.data ?? 1);
                      return RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${locale.notNameAskName}, ',
                              style: textStyle.heading.cDRHead36.copyWith(
                                color: color.textColors.textBrand900,
                              ),
                            ),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.bottom,
                              child: image.icJhon.image(
                                width: 38.w,
                                height: 38.h,
                              ),
                            ),
                            TextSpan(
                              text: '${locale.letMeKnowYourName} ',
                              style: textStyle.heading.cDSBHead36.copyWith(
                                color: color.textColors.textBrand900,
                              ),
                            ),
                            TextSpan(
                              text: '${locale.orAreYou}$questions',
                              style: textStyle.heading.cDRHead36.copyWith(
                                color: color.textColors.textBrand900,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      );
                    },
                  ),
                  Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
