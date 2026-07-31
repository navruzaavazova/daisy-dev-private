import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Промо-карусель типов отдыха для пустого экрана Relaxation.
///
/// Карточки — цельные картинки (заголовок и подпись запечены в PNG), поэтому
/// виджету не нужны ни модель, ни локализация: он только листает и рисует
/// индикатор.
///
/// Скролл бесконечный: у [PageView.builder] не задан `itemCount`, слайд берётся
/// по `index % length`, так что карусель едет вперёд всегда в одну сторону и
/// никогда не отматывает назад «через всю ленту» на последней карточке. Назад
/// свайпом тоже можно — в Dart остаток от деления отрицательного числа
/// неотрицательный, поэтому индексы вида -1 честно отображаются в последний
/// слайд.
class RelaxationIntroCarousel extends StatefulWidget {
  const RelaxationIntroCarousel({super.key});

  @override
  State<RelaxationIntroCarousel> createState() =>
      _RelaxationIntroCarouselState();
}

class _RelaxationIntroCarouselState extends State<RelaxationIntroCarousel> {
  /// Пауза между автопереходами — считается от конца предыдущего перелистывания.
  static const Duration _autoScrollInterval = Duration(seconds: 4);

  /// Длинная и мягкая анимация: на коротком перелистывании соседние карточки
  /// читаются как «удар» друг о друга.
  static const Duration _slideDuration = Duration(milliseconds: 900);
  static const Curve _slideCurve = Curves.easeInOutCubic;

  /// Зазор между соседними карточками — виден в момент перелистывания.
  static const double _slideGap = 16;

  /// Пропорции самой «широкой» карточки из набора (active rest — 5820×3248).
  ///
  /// Высоту карусели считаем от неё, а не задаём константой: при [BoxFit.contain]
  /// высота картинки выводится из ширины, поэтому если бокс выше — более
  /// «квадратные» карточки (passive rest, 1.67) торчат выше остальных. Когда
  /// бокс ровно под самую широкую, по высоте упираются все три, а разница
  /// уходит в ширину и просто центрируется. Резать при этом ничего не нужно.
  static const double _widestSlideAspect = 5820 / 3248;

  late final PageController _controller;
  Timer? _timer;

  /// «Сырая» страница контроллера — она растёт бесконечно, для точек берём
  /// остаток от деления.
  int _page = 0;

  /// Пока крутится автопереход, [_onPageChanged] не должен трогать таймер:
  /// иначе интервал перезапускается в середине собственной же анимации.
  bool _autoScrolling = false;

  final List<AssetGenImage> _slides = [
    Assets.images.passiveRest,
    Assets.images.activeRest,
    Assets.images.hobbies,
  ];

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer?.cancel();
    if (_slides.length <= 1) return;
    _timer = Timer(_autoScrollInterval, _advance);
  }

  Future<void> _advance() async {
    if (!mounted || !_controller.hasClients) return;
    _autoScrolling = true;
    await _controller.nextPage(
      duration: _slideDuration,
      curve: _slideCurve,
    );
    _autoScrolling = false;
    if (!mounted) return;
    // Таймер одноразовый: следующий заводим только после того, как анимация
    // доехала. Так пауза между карточками всегда одинаковая.
    _startAutoScroll();
  }

  void _onPageChanged(int page) {
    setState(() => _page = page);
    // Свайп руками отодвигает следующий автопереход на полный интервал.
    if (!_autoScrolling) _startAutoScroll();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: [
        LayoutBuilder(
          builder: (context, constraints) => SizedBox(
            // Ширина одной карточки — вся доступная минус зазор.
            height: (constraints.maxWidth - _slideGap.w) / _widestSlideAspect,
            child: PageView.builder(
              controller: _controller,
              onPageChanged: _onPageChanged,
              // Без itemCount лента бесконечна в обе стороны.
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.symmetric(horizontal: _slideGap.w / 2),
                child: _slides[index % _slides.length].image(
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                ),
              ),
            ),
          ),
        ),
        _Dots(
          count: _slides.length,
          current: _page % _slides.length,
        ),
      ],
    );
  }
}

/// Индикатор страниц: активная — «таблетка», остальные — точки.
class _Dots extends StatelessWidget {
  const _Dots({
    required this.count,
    required this.current,
  });

  final int count;
  final int current;

  static const double _size = 8;
  static const double _activeWidth = 30;
  static const double _gap = 6;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: _gap.w,
      children: List.generate(count, (index) {
        final isActive = index == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOut,
          width: (isActive ? _activeWidth : _size).w,
          height: _size.h,
          decoration: BoxDecoration(
            color: isActive
                ? colors.textColors.textDark200
                : colors.button.bgGrey200,
            borderRadius: BorderRadius.circular(_size.h / 2),
          ),
        );
      }),
    );
  }
}
