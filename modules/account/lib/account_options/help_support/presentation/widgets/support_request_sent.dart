import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Экранная заглушка после успешной отправки обращения.
class SupportRequestSent extends StatelessWidget {
  const SupportRequestSent({
    super.key,
    required this.email,
    required this.onSendAnother,
  });

  final String? email;
  final VoidCallback onSendAnother;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return CommonContainer(
      width: double.infinity,
      borderRadius: 20.r,
      borderColor: color.button.bgSecondary,
      bgColor: color.button.bgSub300,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 24.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.mark_email_read_outlined,
              size: 40.r,
              color: color.textColors.textGreen300,
            ),
            SizedBox(height: 12.h),
            Text(
              'Request sent',
              style: textStyle.body.cDSBBody20,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              email == null
                  ? 'We usually reply within one business day.'
                  : 'We usually reply within one business day to $email.',
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textGray600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.h),
            PrimarySolidButton(
              label: 'Send another request',
              height: 56.h,
              onPressed: onSendAnother,
            ),
          ],
        ),
      ),
    );
  }
}
