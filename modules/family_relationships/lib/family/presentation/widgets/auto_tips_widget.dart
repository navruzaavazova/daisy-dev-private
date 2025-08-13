import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class AutoTipsWidget extends StatefulWidget {
  final List<String> tips;
  const AutoTipsWidget({super.key, required this.tips});

  @override
  State<AutoTipsWidget> createState() => _AutoTipsWidgetState();
}

class _AutoTipsWidgetState extends State<AutoTipsWidget> {
  late final PageController _controller;
  int _page = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    _timer = Timer.periodic(Duration(seconds: 4), (timer) {
      if (_controller.hasClients) {
        final next = (_page + 1) % widget.tips.length;
        _controller.animateToPage(
          next,
          duration: Duration(milliseconds: 420),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 12.h,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              asset.leftIcon.svg(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                  vertical: 2.h,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: color.button.bgPrimary.withValues(
                      alpha: 0.7,
                    ),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(10.r),
                  color: color.button.bgPrimary.withValues(
                    alpha: 0.4,
                  ),
                ),
                child: Text(
                  "${_page + 1} / ${widget.tips.length}",
                  style: textStyle.body.rBody9.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (v) => setState(() => _page = v),
              itemCount: widget.tips.length,
              itemBuilder: (context, i) => Padding(
                padding: EdgeInsets.only(
                  left: 2.w,
                  top: 10.h,
                ),
                child: Text(
                  widget.tips[i],
                  style: textStyle.body.rBody14.copyWith(
                    height: 1,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.tips.length,
              (i) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: 4.w,
                  ),
                  child: SizedBox(
                    width: 3.w,
                    height: 17.h,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: i == _page
                            ? color.button.bgSecondary
                            : color.button.bgSecondary.withValues(alpha: 0.3),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
