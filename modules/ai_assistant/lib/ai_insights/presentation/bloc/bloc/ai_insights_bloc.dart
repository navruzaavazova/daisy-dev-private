import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'ai_insights_event.dart';
part 'ai_insights_state.dart';
part 'ai_insights_bloc.freezed.dart';

class AiInsightsBloc extends BaseBloc<AiInsightsEvent, AiInsightsState> {
  AiInsightsBloc({
    required FetchAiInsightsUseCase fetchAiInsightsUseCase,
  })  : _fetchAiInsightsUseCase = fetchAiInsightsUseCase,
        super(AiInsightsState()) {
    on<FetchAiInsightsEvent>(_getInsights);
  }

  final FetchAiInsightsUseCase _fetchAiInsightsUseCase;

  Future<void> _getInsights(
    FetchAiInsightsEvent event,
    Emitter<AiInsightsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _fetchAiInsightsUseCase(
      AiInsightsQueryUseCaseParams(
        category: event.category,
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
        emit(
          state.copyWith(
            data: s,
            status: Statuses.success,
          ),
        );
      },
    );
  }
}
