import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:webview_flutter/webview_flutter.dart';

class GarminWebViewScreen extends StatefulWidget {
  const GarminWebViewScreen({
    required this.url,
    required this.router,
    super.key,
  });

  final String url;
  final GarminWebViewRouter router;

  @override
  State<GarminWebViewScreen> createState() => _GarminWebViewScreenState();
}

class _GarminWebViewScreenState extends State<GarminWebViewScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final icon = Assets.icons;
    final locale = context.healthLocale;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWhite,
      body: SafeArea(
        child: Column(
          children: [
            MainTopBar(
              onBackPressed: () => widget.router.back(context),
              title: locale.health,
              icon: Padding(
                padding: EdgeInsets.all(17),
                child: icon.workNotificationRed.svg(
                  width: 18.w,
                  height: 18.h,
                ),
              ),
            ),
            Expanded(
              child: WebViewWidget(controller: _controller),
            ),
          ],
        ),
      ),
    );
  }
}
