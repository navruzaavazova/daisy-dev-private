part of 'help_support_bloc.dart';

@freezed
abstract class HelpSupportState with _$HelpSupportState {
  const factory HelpSupportState({
    @Default(<FaqItemModel>[]) List<FaqItemModel> faq,
    @Default(Statuses.initial) Statuses loadFaqStatus,
    @Default(Statuses.initial) Statuses sendRequestStatus,
    String? contactEmail,
    Failure? error,
    String? errorMessage,
  }) = _HelpSupportState;

  const HelpSupportState._();
}
