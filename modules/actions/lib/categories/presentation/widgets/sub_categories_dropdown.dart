import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SubCategoriesDropdown extends StatefulWidget {
  const SubCategoriesDropdown({
    super.key,
    this.module = const CategoriesDiModule(),
    required this.onChanged,
  });

  final CategoriesDiModule module;
  final ValueChanged<SubCategory?> onChanged;

  @override
  State<SubCategoriesDropdown> createState() => _SubCategoriesDropdownState();
}

class _SubCategoriesDropdownState extends State<SubCategoriesDropdown> {
  SubCategory? _selected;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<GetSubCategoriesBloc>(
        create: (context) => widget.module.get<GetSubCategoriesBloc>(),
        builder: (_, bloc) {
          return BlocProvider<GetSubCategoriesBloc>(
            create: (_) => bloc..add(SetGetSubCategoriesEvent()),
            child: BlocBuilder<GetSubCategoriesBloc, GetSubCategoriesState>(
              builder: (context, state) {
                final subCategories = state.subCategoryList;

                if (state.status.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.status.isError) {
                  return const Text("Failed to load categories");
                }

                if (state.status.isSuccess) {
                  return DropdownButtonFormField<SubCategory>(
                    value: _selected,
                    decoration: const InputDecoration(
                      labelText: "Category",
                    ),
                    items: subCategories
                        ?.map(
                          (subCat) => DropdownMenuItem(
                            value: subCat,
                            child: Text(subCat.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selected = value;
                      });
                      widget.onChanged(value); // передаём наверх
                    },
                  );
                }
                return SizedBox();
              },
            ),
          );
        },
      ),
    );
  }
}
