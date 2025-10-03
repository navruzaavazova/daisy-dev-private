import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_sub_categories_event.dart';
part 'get_sub_categories_state.dart';
part 'get_sub_categories_bloc.freezed.dart';

class GetSubCategoriesBloc
    extends BaseBloc<GetSubCategoriesEvent, GetSubCategoriesState> {
  GetSubCategoriesBloc({required SubCategoryUseCase subCategoryUseCase})
      : _subCategoryUseCase = subCategoryUseCase,
        super(GetSubCategoriesState()) {
    on<SetGetSubCategoriesEvent>(_getSubCategories);
  }
  final SubCategoryUseCase _subCategoryUseCase;

  Future<void> _getSubCategories(SetGetSubCategoriesEvent event,
      Emitter<GetSubCategoriesState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _subCategoryUseCase(NoParams());

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          subCategoryList: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
