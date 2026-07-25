import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Horizontally scrollable row of [ActivityFilter] chips.
class ActivitiesFilterBar extends StatelessWidget {
  const ActivitiesFilterBar({
    super.key,
    required this.selected,
    required this.onChanged,
    this.padding,
  });

  final ActivityFilter selected;
  final ValueChanged<ActivityFilter> onChanged;
  final EdgeInsetsGeometry? padding;

  // L10n type is intentionally omitted: the name is exported by both
  // common_base and leisure_relaxation, so spelling it out is ambiguous
  String _labelOf(BuildContext context, ActivityFilter filter) {
    final locale = context.appLocale;
    return switch (filter) {
      ActivityFilter.all => locale.all,
      ActivityFilter.reading => locale.reading,
      ActivityFilter.entertainment => locale.entertainment,
      ActivityFilter.hobbies => locale.hobbies,
      ActivityFilter.gaming => locale.gaming,
      ActivityFilter.travel => locale.travel,
    };
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        spacing: 10.w,
        children: ActivityFilter.values
            .map(
              (filter) => ActivitiesButton(
                label: _labelOf(context, filter),
                isSelected: selected == filter,
                onTap: () => onChanged(filter),
              ),
            )
            .toList(),
      ),
    );
  }
}
