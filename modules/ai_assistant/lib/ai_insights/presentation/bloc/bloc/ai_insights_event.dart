part of 'ai_insights_bloc.dart';

@immutable
abstract class AiInsightsEvent {
  const AiInsightsEvent();
}

class FetchAiInsightsEvent extends AiInsightsEvent {
  const FetchAiInsightsEvent({
    required this.category,
  });
  final int category;
}
