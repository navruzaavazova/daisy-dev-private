import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/subcategories/domain/models/relax_subcategory.dart';
import 'package:flow_engine/features/relax/subcategories/domain/use_case/get_relax_subcategories_use_case.dart';
import 'package:network/network.dart';

part 'relax_subcategories_state.dart';

/// Loads the leisure sub-categories shown as chips on the relax summary step.
/// The list is short, so there's no pagination — a single [load].
class RelaxSubcategoriesCubit extends Cubit<RelaxSubcategoriesState> {
  RelaxSubcategoriesCubit({
    required GetRelaxSubcategoriesUseCase getSubcategories,
  })  : _getSubcategories = getSubcategories,
        super(const RelaxSubcategoriesState());

  final GetRelaxSubcategoriesUseCase _getSubcategories;

  Future<void> load() async {
    emit(state.copyWith(status: Statuses.loading, error: null));
    final result = await _getSubcategories(NoParams());
    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (all) => emit(
        state.copyWith(
          status: Statuses.success,
          subcategories: _leisureOnly(all),
        ),
      ),
    );
  }

  /// The endpoint returns every category's sub-categories, so keep the leisure
  /// ones. If the filter matches nothing (backend renumbering), fall back to
  /// the full list rather than rendering an empty chip row.
  List<RelaxSubcategory> _leisureOnly(List<RelaxSubcategory> all) {
    final leisure = all.where((s) => s.category == kRelaxCategoryId).toList();
    return leisure.isEmpty ? all : leisure;
  }
}
