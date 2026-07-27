import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// A single label/value line inside a [FlowReviewCard]. When [onEdit] is
/// non-null the row becomes tappable and shows an edit affordance, so the user
/// can fix that field straight from the confirm screen.
class FlowReviewRow {
  const FlowReviewRow({
    required this.label,
    required this.value,
    this.onEdit,
  });

  final String label;
  final String value;
  final VoidCallback? onEdit;
}

/// Shared review card used by the flow confirm sheets (task, meet-up, …). Lists
/// the collected fields as tappable label → value rows in the app's card style,
/// so every category's confirmation looks and behaves consistently.
class FlowReviewCard extends StatelessWidget {
  const FlowReviewCard({required this.rows, super.key});

  final List<FlowReviewRow> rows;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return CommonContainer(
      width: double.infinity,
      borderRadius: 20.r,
      borderColor: colors.button.bgSecondary,
      bgColor: colors.button.bgSub300,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 1,
                indent: 16.w,
                endIndent: 16.w,
                color: colors.button.bgSecondary,
              ),
            _ReviewRowTile(row: rows[i]),
          ],
        ],
      ),
    );
  }
}

class _ReviewRowTile extends StatelessWidget {
  const _ReviewRowTile({required this.row});

  final FlowReviewRow row;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final editable = row.onEdit != null;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: row.onEdit,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              row.label,
              style: textStyles.body.sfRBody14.copyWith(
                color: colors.textColors.textGrey700,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                row.value,
                textAlign: TextAlign.right,
                style: textStyles.body.cDMBody16.copyWith(
                  color: colors.textColors.textGrey900,
                ),
              ),
            ),
            if (editable) ...[
              SizedBox(width: 10.w),
              Container(
                width: 28.r,
                height: 28.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.button.bgSecondary,
                ),
                child: Icon(
                  Icons.edit_outlined,
                  size: 15.r,
                  color: colors.textColors.textGrey700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
