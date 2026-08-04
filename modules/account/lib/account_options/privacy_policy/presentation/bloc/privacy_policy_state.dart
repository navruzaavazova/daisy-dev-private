part of 'privacy_policy_bloc.dart';

@freezed
abstract class PrivacyPolicyState with _$PrivacyPolicyState {
  const factory PrivacyPolicyState({
    PrivacyDocumentModel? document,
    @Default(Statuses.initial) Statuses loadDocumentStatus,
    Failure? error,
    String? errorMessage,
  }) = _PrivacyPolicyState;
  const PrivacyPolicyState._();
}
