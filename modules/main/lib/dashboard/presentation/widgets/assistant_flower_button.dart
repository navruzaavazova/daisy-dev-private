import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Зелёный цветок под лепестками — вход в ассистента.
///
/// Не `floatingActionButton`: по макету кнопка входит в композицию цветка, а
/// FAB жёстко привязан к [FloatingActionButtonLocation] и на этой раскладке
/// встал бы не туда.
class AssistantFlowerButton extends StatefulWidget {
  const AssistantFlowerButton({
    super.key,
    required this.onTap,
    this.size = 72,
  });

  final VoidCallback onTap;
  final double size;

  @override
  State<AssistantFlowerButton> createState() => _AssistantFlowerButtonState();
}

class _AssistantFlowerButtonState extends State<AssistantFlowerButton> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat(reverse: true);

  late final Animation<double> _scale = Tween<double>(begin: 0.96, end: 1.04).animate(
    CurvedAnimation(parent: _pulse, curve: Curves.easeInOut),
  );

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final side = widget.size.w;
    return Semantics(
      label: 'Daisy assistant',
      button: true,
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: ScaleTransition(
          scale: _scale,
          child: CommonContainer(
            width: side,
            height: side,
            borderRadius: side / 2,
            borderColor: colors.colorTransparent.transparent,
            bgColor: Color(0xff93FF50).withValues(alpha: 0.2),
            child: Padding(
              padding: EdgeInsets.all(14.w),
              child: Assets.icons.happyMainIcon.svg(fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }
}
