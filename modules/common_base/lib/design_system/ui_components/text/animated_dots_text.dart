import 'dart:async';

import 'package:flutter/material.dart';

/// Ticking suffix (`.` → `..` → `...`) for the "waiting" captions on the
/// sign-up intro screens. Use this builder form when the suffix has to live
/// inside a richer layout (e.g. a [RichText] with several spans); for a plain
/// caption use [AnimatedDotsText].
class AnimatedDotsBuilder extends StatefulWidget {
  const AnimatedDotsBuilder({
    super.key,
    required this.builder,
    this.symbol = '.',
    this.maxCount = 3,
    this.interval = const Duration(milliseconds: 500),
  });

  /// Called on every tick with the current suffix, e.g. `'..'`.
  final Widget Function(BuildContext context, String dots) builder;

  /// Repeated character. Screens use `.` for waiting and `?` for questions.
  final String symbol;

  /// Suffix length cycles from 1 to [maxCount] inclusive.
  final int maxCount;

  final Duration interval;

  @override
  State<AnimatedDotsBuilder> createState() => _AnimatedDotsBuilderState();
}

class _AnimatedDotsBuilderState extends State<AnimatedDotsBuilder> {
  Timer? _timer;
  int _count = 1;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didUpdateWidget(covariant AnimatedDotsBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.interval != widget.interval || oldWidget.maxCount != widget.maxCount) {
      _count = 1;
      _startTimer();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(widget.interval, (_) {
      setState(() => _count = (_count % widget.maxCount) + 1);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, widget.symbol * _count);
}

/// Plain `text` + animated dots rendered as a single [Text].
class AnimatedDotsText extends StatelessWidget {
  const AnimatedDotsText({
    super.key,
    required this.text,
    this.style,
    this.textAlign,
    this.symbol = '.',
    this.maxCount = 3,
    this.interval = const Duration(milliseconds: 500),
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final String symbol;
  final int maxCount;
  final Duration interval;

  @override
  Widget build(BuildContext context) {
    return AnimatedDotsBuilder(
      symbol: symbol,
      maxCount: maxCount,
      interval: interval,
      builder: (context, dots) => Text(
        '$text$dots',
        style: style,
        textAlign: textAlign,
      ),
    );
  }
}
