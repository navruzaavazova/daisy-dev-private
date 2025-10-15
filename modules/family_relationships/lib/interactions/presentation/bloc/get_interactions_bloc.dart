import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_interactions_event.dart';
part 'get_interactions_state.dart';
part 'get_interactions_bloc.freezed.dart';

class GetInteractionsBloc
    extends BaseBloc<GetInteractionsEvent, GetInteractionsState> {
  GetInteractionsBloc({
    required GetInteractionUseCase getInteractionUseCase,
  })  : _getInteractionUseCase = getInteractionUseCase,
        super(GetInteractionsState()){
          on<FetchInteractionsEvent>(_getInteractions);
        }

  final GetInteractionUseCase _getInteractionUseCase;

  Future<void> _getInteractions(
    FetchInteractionsEvent event,
    Emitter<GetInteractionsState> emit,
  ) async {
    if (event.page == 1 || event.page == null) {
      emit(
        state.copyWith(
          status: Statuses.loading,
        ),
      );
    }

    final result = await _getInteractionUseCase(
      InteractionsQueryUseCaseParams(
        createdAtFrom: event.createdAtFrom,
        createdAtTo: event.createdAtTo,
        interactionType: event.interactionType,
        status: event.status,
        pageSize: event.pageSize,
        page: event.page,
        ordering: event.ordering,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) {
        if (event.page == 1 || state.model == null) {
          emit(
            state.copyWith(
              model: s,
              status: Statuses.success,
            ),
          );
        } else {
          final previousResults = state.model?.results ?? [];
          final newResults = s.results;

          final mergedResults = [
            ...previousResults,
            ...newResults,
          ];

          final mergedModel = s.copyWith(results: mergedResults);

          emit(
            state.copyWith(
              model: mergedModel,
              status: Statuses.success,
            ),
          );
        }
      },
    );
  }
}
