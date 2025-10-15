part of 'ai_insights_bloc.dart';


@freezed
abstract class AiInsightsState with _$AiInsightsState {
  const factory AiInsightsState({
    @Default(Statuses.initial) Statuses status,
    AiInsightsModel? data ,

    Failure? error,
  }) = _AiInsightsState;
  const AiInsightsState._();
}
