import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class Waveform extends StatefulWidget {
  const Waveform({super.key, required this.wave});
  final List<double> wave;

  @override
  State<Waveform> createState() => _WaveformState();
}

class _WaveformState extends State<Waveform> {
  final _controller = ScrollController();

  @override
  void didUpdateWidget(covariant Waveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.wave.length != oldWidget.wave.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_controller.hasClients) {
          _controller.jumpTo(_controller.position.maxScrollExtent);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return SizedBox(
      height: 60.h,
      child: ListView.builder(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        itemCount: widget.wave.length,
        itemBuilder: (context, index) {
          final amp = widget.wave[index];
          final barHeight = (amp * 50).clamp(2, 50).toDouble();
          return Container(
            width: 3.w,
            margin: EdgeInsets.symmetric(
              horizontal: 2.w,
            ),
            alignment: Alignment.center,
            child: Container(
              decoration: BoxDecoration(
                color: color.button.bgPrimary,
                borderRadius: BorderRadius.circular(2.r),
              ),
              width: 4.w,
              height: barHeight * 2, // вверх + вниз

            ),
          );
        },
      ),
    );
  }
}
