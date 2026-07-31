part of 'relax_subcategories_cubit.dart';

/// Immutable state for the sub-category chips. Hand-rolled (no freezed in
/// flow_engine), mirroring [GroupsState].
class RelaxSubcategoriesState {
  const RelaxSubcategoriesState({
    this.status = Statuses.initial,
    this.subcategories = const [],
    this.error,
  });

  final Statuses status;
  final List<RelaxSubcategory> subcategories;
  final Failure? error;

  bool get isLoading => status == Statuses.loading || status == Statuses.initial;
  bool get isEmpty => status == Statuses.success && subcategories.isEmpty;
  bool get hasError => status == Statuses.error;

  RelaxSubcategoriesState copyWith({
    Statuses? status,
    List<RelaxSubcategory>? subcategories,
    Failure? error,
  }) =>
      RelaxSubcategoriesState(
        status: status ?? this.status,
        subcategories: subcategories ?? this.subcategories,
        error: error,
      );
}
