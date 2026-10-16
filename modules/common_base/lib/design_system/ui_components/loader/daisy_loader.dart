import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Фирменный индикатор загрузки — крутящийся лепесток ромашки.
///
/// Тот же лепесток и та же скорость, что у [PetalRefreshIndicator] во время
/// обновления, поэтому pull-to-refresh и загрузка экрана выглядят как одно и
/// то же. Заменяет системный [CircularProgressIndicator] там, где грузится
/// экран, секция или список: без явного цвета системный спиннер красился в
/// фиолетовый seed Material 3, а с цветом из дизайн-системы — в белый
/// `button.bgSecondary`, невидимый на светлом фоне.
///
/// Для спиннера *внутри* кнопки или поля ввода оставлен тонкий
/// [CircularProgressIndicator] в цвет контрола: лепесток в 16 px на кнопке не
/// читается. Правило: грузится содержимое — ромашка; ждёт контрол — спиннер.
///
/// При системной настройке «уменьшить движение» лепесток не вращается.
class DaisyLoader extends StatefulWidget {
  const DaisyLoader({
    super.key,
    this.size = defaultSize,
    this.semanticsLabel,
  });

  /// Для загрузки страницы и секции.
  static const double defaultSize = 48;

  /// Для догрузки следующей страницы в конце списка.
  static const double compactSize = 24;

  /// Один оборот — общий с [PetalRefreshIndicator].
  static const Duration revolution = Duration(milliseconds: 1800);

  const DaisyLoader.compact({super.key, this.semanticsLabel}) : size = compactSize;

  final double size;

  /// Если задан, загрузка озвучивается скринридером. По умолчанию молчит —
  /// как и обёртки `ExcludeSemantics`, которые уже стоят вокруг лоадеров.
  final String? semanticsLabel;

  @override
  State<DaisyLoader> createState() => _DaisyLoaderState();
}

class _DaisyLoaderState extends State<DaisyLoader> with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: DaisyLoader.revolution,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final petal = RotationTransition(
      turns: _spin,
      child: Assets.images.aiPetal.image(
        width: widget.size,
        height: widget.size,
        fit: BoxFit.contain,
      ),
    );
    final label = widget.semanticsLabel;
    return SizedBox.square(
      dimension: widget.size,
      child: label == null ? petal : Semantics(label: label, liveRegion: true, child: petal),
    );
  }
}
