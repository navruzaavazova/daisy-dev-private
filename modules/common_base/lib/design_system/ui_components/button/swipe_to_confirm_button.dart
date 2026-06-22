
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SwipeToConfirmButton extends StatefulWidget {
  const SwipeToConfirmButton({super.key,
    required this.onConfirmed,
    required this.label,
    required this.isLoading,
  });

  final VoidCallback onConfirmed;
  final String label;
  final bool isLoading;

  @override
  State<SwipeToConfirmButton> createState() => SwipeToConfirmButtonState();
}

class SwipeToConfirmButtonState extends State<SwipeToConfirmButton>
    with SingleTickerProviderStateMixin {
  double _dragOffset = 0;
  late final AnimationController _resetController;
  Animation<double> _resetAnimation = const AlwaysStoppedAnimation(0);

  @override
  void initState() {
    super.initState();
    _resetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _resetController.dispose();
    super.dispose();
  }

  void _animateReset() {
    _resetAnimation = Tween<double>(begin: _dragOffset, end: 0).animate(
      CurvedAnimation(parent: _resetController, curve: Curves.easeOut),
    )..addListener(() {
        if (mounted) setState(() => _dragOffset = _resetAnimation.value);
      });
    _resetController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icons = Assets.icons;
    final buttonHeight = 65.h;

    return LayoutBuilder(
      builder: (context, constraints) {
        final buttonWidth = constraints.maxWidth;
        final circleSize = buttonHeight;
        final maxDrag = buttonWidth - circleSize;
        final labelOpacity = maxDrag > 0 ? (1.0 - (_dragOffset / maxDrag)).clamp(0.0, 1.0) : 1.0;

        return GestureDetector(
          onHorizontalDragUpdate: widget.isLoading
              ? null
              : (details) {
                  _resetController.stop();
                  setState(() {
                    _dragOffset = (_dragOffset + details.delta.dx).clamp(0.0, maxDrag);
                  });
                },
          onHorizontalDragEnd: widget.isLoading
              ? null
              : (_) {
                  if (_dragOffset >= maxDrag * 0.85) {
                    setState(() => _dragOffset = maxDrag);
                    widget.onConfirmed();
                    Future.delayed(const Duration(milliseconds: 400), () {
                      if (mounted) _animateReset();
                    });
                  } else {
                    _animateReset();
                  }
                },
          child: Container(
            height: buttonHeight,
            width: buttonWidth,
            decoration: BoxDecoration(
              color: colors.button.brandMain,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: Stack(
              clipBehavior: Clip.antiAlias,
              children: [
                Center(
                  child: Opacity(
                    opacity: labelOpacity,
                    child: Text(
                      widget.label,
                      style: textStyle.heading.cDMHead24.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: _dragOffset + 10,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 50,
                    decoration: BoxDecoration(
                      color: colors.button.brandMain,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: widget.isLoading
                          ? const CircularProgressIndicator.adaptive(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            )
                          : icons.arrowRight.svg(
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                              width: 13.w,
                              height: 13.h,
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
