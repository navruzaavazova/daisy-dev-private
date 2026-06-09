import 'package:common_base/common_base.dart';
import 'package:family_relationships/localization/localization.dart';
import 'package:flutter/material.dart';

/// Confirmation sheet shown after a member is created successfully.
///
/// Present with `showModalBottomSheet` — see [show].
class AddPersonSuccessSheet extends StatelessWidget {
  const AddPersonSuccessSheet({required this.categoryTitle, super.key});

  /// Category the member was added to (shown in the confirmation message).
  final String categoryTitle;

  static Future<void> show(
    BuildContext context, {
    required String categoryTitle,
  }) {
    final colors = context.themes.colors;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.bgColors.bgWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      builder: (_) => AddPersonSuccessSheet(categoryTitle: categoryTitle),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.familyLocale;

    return Padding(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 32.h,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 32.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: SuccessCheck(size: 75)),
          SizedBox(height: 20.h),
          Text(
            locale.addConnectionSuccess(categoryTitle),
            textAlign: TextAlign.center,
            style: textStyles.heading.cDRHead24.copyWith(
              color: colors.textColors.textGrey900,
            ),
          ),
          SizedBox(height: 24.h),
          PrimarySolidButton(
            label: locale.done,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
