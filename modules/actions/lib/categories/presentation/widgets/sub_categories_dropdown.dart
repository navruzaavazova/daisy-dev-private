import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SubCategoriesDropdown extends StatefulWidget {
  const SubCategoriesDropdown({
    super.key,
    required this.onChanged,
    required this.categoryId,
    this.value,
  });

  final ValueChanged<int?> onChanged;
  final int categoryId;
  final int? value;

  @override
  State<SubCategoriesDropdown> createState() => _SubCategoriesDropdownState();
}

class _SubCategoriesDropdownState extends State<SubCategoriesDropdown> {
  int? _selected;

  @override
  void initState() {
    super.initState();
    context.read<GetSubCategoriesBloc>().add(
          SetGetSubCategoriesEvent(),
        );
    _selected = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return BlocBuilder<GetSubCategoriesBloc, GetSubCategoriesState>(
      builder: (context, state) {
        final subCategories = state.subCategoryList
                ?.where((sub) => sub.category == widget.categoryId)
                .toList() ??
            [];

        if (state.status.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: color.button.bgSecondary,
            ),
          );
        }

        if (state.status.isError) {
          return const Text("Failed to load categories");
        }

        if (state.status.isSuccess) {
          if (_selected == null && subCategories.isNotEmpty) {
            int baseOffset;
            if (widget.categoryId == 1) {
              baseOffset = 1;
            } else if (widget.categoryId == 2) {
              baseOffset = 7;
            } else if (widget.categoryId == 3) {
              baseOffset = 8;
            } else {
              baseOffset = 11;
            }

            _selected = baseOffset;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              widget.onChanged(_selected);
            });
          }
          return DropdownButtonFormField<int>(
            value: _selected,
            style: textStyle.body.rBody14,
            dropdownColor: color.button.bgPrimary,
            iconEnabledColor: color.button.bgSecondary,
            decoration: InputDecoration(
              fillColor: color.button.bgPrimary,
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: color.textColors.textWhite.withValues(
                    alpha: 0.7,
                  ),
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: color.textColors.textWhite.withValues(
                    alpha: 0.5,
                  ),
                  width: 2,
                ),
              ),
            ),
            items: subCategories.asMap().entries.map((entry) {
              final index = entry.key;
              final subCat = entry.value;

              int baseOffset;
              if (widget.categoryId == 1) {
                baseOffset = 1;
              } else if (widget.categoryId == 2) {
                baseOffset = 7;
              } else if (widget.categoryId == 3) {
                baseOffset = 8;
              } else {
                baseOffset = 11;
              }

              final subCategoryId = baseOffset + index;

              return DropdownMenuItem<int>(
                value: subCategoryId,
                child: Text(
                  subCat.name,
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selected = value;
              });
              widget.onChanged(
                value,
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}
