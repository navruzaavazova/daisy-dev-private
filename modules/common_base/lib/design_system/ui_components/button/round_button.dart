import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Circular icon button used across the app — the voice/keyboard controls in the
/// assistant's bottom bar, the home screen's mic button, etc.
///
/// Two interaction modes:
///  • a plain tap via [onTap];
///  • press-and-hold via [onPressDown]/[onPressUp]/[onPressCancel] (e.g.
///    hold-to-talk). Passing [onPressDown] switches the button into hold mode,
///    and [onTap] is ignored.
///
/// [held] toggles the filled "active" colour ([heldColor]) vs the idle one
/// ([idleColor]).
class RoundButton extends StatelessWidget {
  const RoundButton({
    required this.child,
    this.held = false,
    this.onTap,
    this.onPressDown,
    this.onPressUp,
    this.onPressCancel,
    this.idleColor = _idleColor,
    this.heldColor = _heldColor,
    super.key,
  });

  final Widget child;
  final bool held;
  final VoidCallback? onTap;
  final Future<void> Function()? onPressDown;
  final Future<void> Function()? onPressUp;
  final Future<void> Function()? onPressCancel;
  final Color idleColor;
  final Color heldColor;

  static const Color _heldColor = Color(0xFF22C55E);
  static const Color _idleColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    final isHoldButton = onPressDown != null;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isHoldButton ? null : onTap,
      onTapDown: isHoldButton ? (_) => onPressDown?.call() : null,
      onTapUp: isHoldButton ? (_) => onPressUp?.call() : null,
      onTapCancel: isHoldButton ? () => onPressCancel?.call() : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        width: 64.w,
        height: 64.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: held ? heldColor : idleColor,
        ),
        alignment: Alignment.center,
        child: Padding(
          padding: EdgeInsets.all(22.w),
          child: child,
        ),
      ),
    );
  }
}
