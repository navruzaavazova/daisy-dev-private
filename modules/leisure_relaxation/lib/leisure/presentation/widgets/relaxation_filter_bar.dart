import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Horizontally scrollable row of [RelaxationFilter] chips.
class RelaxationFilterBar extends StatelessWidget {
  const RelaxationFilterBar({
    super.key,
    required this.selected,
    required this.onChanged,
    this.padding,
  });

  final RelaxationFilter selected;
  final ValueChanged<RelaxationFilter> onChanged;
  final EdgeInsetsGeometry? padding;

  // L10n type is intentionally omitted: the name is exported by both
  // common_base and leisure_relaxation, so spelling it out is ambiguous
  String _labelOf(BuildContext context, RelaxationFilter filter) {
    final locale = context.appLocale;
    return switch (filter) {
      RelaxationFilter.all => locale.all,
      RelaxationFilter.active => locale.active,
      RelaxationFilter.passive => locale.passive,
      RelaxationFilter.hobby => locale.hobby,
    };
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        spacing: 10.w,
        children: RelaxationFilter.values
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
