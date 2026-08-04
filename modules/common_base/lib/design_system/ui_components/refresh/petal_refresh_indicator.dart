import 'package:common_base/common_base.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Pull-to-refresh с фирменным лепестком вместо системного спиннера.
///
/// Material [RefreshIndicator] не позволяет подменить свой индикатор, поэтому
/// контрол собран на sliver-версии — она принимает builder. Физика жёстко
/// bouncing: без overscroll (на Android по умолчанию clamping) контрол просто
/// не раскроется.
class PetalRefreshIndicator extends StatelessWidget {
  const PetalRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.children,
    this.controller,
    this.petalSize = 48,
  });

  final Future<void> Function() onRefresh;
  final List<Widget> children;
  final ScrollController? controller;
  final double petalSize;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: controller,
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      slivers: [
        CupertinoSliverRefreshControl(
          onRefresh: onRefresh,
          refreshTriggerPullDistance: 110,
          refreshIndicatorExtent: 70,
          builder: (context, mode, pulledExtent, triggerDistance, _) => _SpinningPetal(
            mode: mode,
            progress: (pulledExtent / triggerDistance).clamp(0.0, 1.0),
            size: petalSize,
          ),
        ),
        SliverList.list(children: children),
      ],
    );
  }
}

/// Отступ лепестка от верха раскрывающейся области — повторяет поведение
/// системного индикатора, который тоже прижат к верху sliver'а.
const double _petalTopMargin = 12;

class _SpinningPetal extends StatefulWidget {
  const _SpinningPetal({
    required this.mode,
    required this.progress,
    required this.size,
  });

  final RefreshIndicatorMode mode;

  /// 0..1 — насколько список дотянут до срабатывания.
  final double progress;
  final double size;

  @override
  State<_SpinningPetal> createState() => _SpinningPetalState();
}

class _SpinningPetalState extends State<_SpinningPetal> with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  bool get _isSpinning => widget.mode == RefreshIndicatorMode.armed || widget.mode == RefreshIndicatorMode.refresh;

  @override
  void initState() {
    super.initState();
    _syncSpin();
  }

  @override
  void didUpdateWidget(covariant _SpinningPetal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.mode != oldWidget.mode) _syncSpin();
  }

  /// Пока тянут — угол следует за пальцем; после срабатывания и до конца
  /// запроса лепесток крутится сам.
  void _syncSpin() {
    if (_isSpinning) {
      if (!_spin.isAnimating) _spin.repeat();
    } else {
      _spin
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: _petalTopMargin,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: widget.progress,
              child: RotationTransition(
                turns: _isSpinning ? _spin : AlwaysStoppedAnimation<double>(widget.progress),
                child: Assets.images.aiPetal.image(
                  width: widget.size,
                  height: widget.size,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
