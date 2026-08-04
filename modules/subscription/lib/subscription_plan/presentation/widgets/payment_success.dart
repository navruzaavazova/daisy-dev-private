import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:subscription/subscription.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({
    super.key,
    required this.resultFunc,
  });

  final VoidCallback resultFunc;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final image = Assets.images;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          children: [
            const Spacer(),
            image.newAiPetal.image(
              width: 240.w,
              height: 240.h,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 32.h),
            Text(
              locale.active,
              style: textStyle.heading.cDSBHead36,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            // Дата приходит из RevenueCat и появляется чуть позже самого экрана
            // (после refresh по закрытию пейвола), поэтому строка живая.
            BlocBuilder<RevenueCatBloc, RevenueCatState>(
              buildWhen: (previous, current) => previous.plan != current.plan,
              builder: (context, state) {
                final subtitle = _expiryLine(state.plan, context);
                if (subtitle == null) return const SizedBox.shrink();

                return Text(
                  subtitle,
                  style: textStyle.body.sfRBody16.copyWith(
                    color: color.textColors.textSub600,
                  ),
                  textAlign: TextAlign.center,
                );
              },
            ),
            const Spacer(),
            CustomButton(
              onPressed: resultFunc,
              borderRadius: 40.r,
              buttonColor: color.bgColors.bgWhite,
              height: 71.h,
              width: double.infinity,
              child: Center(
                child: Text(
                  locale.home,
                  style: textStyle.body.sfMBody20,
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  /// «Expiring on …» для отменённой подписки и триала, «Renewing on …» — для
  /// той, что продлится сама. Без даты (бессрочный доступ) строки нет вовсе.
  String? _expiryLine(ProStatus plan, BuildContext context) {
    final locale = context.appLocale;
    final expiresAt = plan.expiresAt;
    if (expiresAt == null) return null;

    final date = DateFormat('MMMM d, y').format(expiresAt);
    return plan.willRenew ? locale.renewingOn(date) : locale.expiringOn(date);
  }
}
