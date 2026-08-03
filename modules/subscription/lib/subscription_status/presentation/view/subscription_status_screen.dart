import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

/// Промо-карусель между «Say hello to Daisy Pro» и пейволом: по слайду на
/// каждую платную область. Стрелка справа листает, а с последнего слайда
/// уводит на оплату.
class SubscriptionStatusScreen extends StatefulWidget {
  const SubscriptionStatusScreen({
    super.key,
    required this.router,
  });

  final SubscriptionStatusRouter router;

  @override
  State<SubscriptionStatusScreen> createState() => _SubscriptionStatusScreenState();
}

class _SubscriptionStatusScreenState extends State<SubscriptionStatusScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) => _controller.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );

  /// Последний слайд — точка выхода на пейвол, до него стрелка просто листает.
  void _onNextPressed(int lastIndex) {
    if (_index >= lastIndex) {
      widget.router.navigateToUpgradePlan(context);
      return;
    }
    _goTo(_index + 1);
  }

  List<_PlanSlide> _slides(BuildContext context) {
    final locale = context.appLocale;
    final image = Assets.images;

    return [
      _PlanSlide(
        image: image.manPhone,
        title: locale.planSlideTasksTitle,
        subtitle: locale.planSlideTasksSubtitle,
      ),
      _PlanSlide(
        image: image.subscriptionPlansImage,
        title: locale.fitnessReports,
        subtitle: locale.planSlideFitnessSubtitle,
      ),
      _PlanSlide(
        image: image.calendarPlan,
        title: locale.planSlideCalendarTitle,
        subtitle: locale.planSlideCalendarSubtitle,
      ),
      _PlanSlide(
        image: image.paymentCheck,
        title: locale.planSlideFinanceTitle,
        subtitle: locale.planSlideFinanceSubtitle,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final icon = Assets.icons;

    final slides = _slides(context);
    final lastIndex = slides.length - 1;
    final isLast = _index == lastIndex;

    return Scaffold(
      backgroundColor: color.bgColors.bgSub,
      appBar: MainTopBar(
        title: locale.plans,
        icon: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 14.5,
            vertical: 14.5,
          ),
          child: icon.icShare.svg(
            height: 24.h,
            width: 24.w,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: slides.length,
                onPageChanged: (index) => setState(() => _index = index),
                itemBuilder: (context, index) => slides[index],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 24.w,
                right: 24.w,
                top: 8.h,
                bottom: 16.h,
              ),
              child: Row(
                children: [
                  DotsIndicator(
                    count: slides.length,
                    activeIndex: _index,
                    onDotTap: _goTo,
                  ),
                  const Spacer(),
                  // На последнем слайде стрелка меняется на явный переход к
                  // оплате — иначе непонятно, что карусель кончилась.
                  RoundButton(
                    onTap: () => _onNextPressed(lastIndex),
                    idleColor: isLast ? color.button.bgPrimary : color.bgColors.bgWhite,
                    // В самом arrow_right.svg стоит fill="none", он наследуется
                    // путями — без colorFilter иконка не рисуется вовсе.
                    child: icon.arrowRight.svg(
                      width: 18.w,
                      height: 18.h,
                      colorFilter: ColorFilter.mode(
                        isLast ? color.textColors.textWhite : color.textColors.textStaticBlack,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanSlide extends StatelessWidget {
  const _PlanSlide({
    required this.image,
    required this.title,
    required this.subtitle,
  });

  final AssetGenImage image;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 18.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: image.image(
              height: 412.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            title,
            style: textStyle.heading.cDMHead24.copyWith(
              fontSize: 32.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            subtitle,
            style: textStyle.body.sfRBody16.copyWith(
              color: color.textColors.textSub600,
            ),
          ),
        ],
      ),
    );
  }
}
