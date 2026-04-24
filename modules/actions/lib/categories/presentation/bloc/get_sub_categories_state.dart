part of 'get_sub_categories_bloc.dart';

@freezed
abstract class GetSubCategoriesState with _$GetSubCategoriesState {
  const factory GetSubCategoriesState({
    @Default(Statuses.initial) Statuses status,
    List<SubCategory>? subCategoryList,
    Failure? error,
  }) = _GetSubCategoriesState;
  const GetSubCategoriesState._();
}
