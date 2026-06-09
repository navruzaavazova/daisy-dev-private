part of 'get_health_providers_bloc.dart';

@freezed
abstract class GetHealthProvidersState with _$GetHealthProvidersState {
  const factory GetHealthProvidersState({
    @Default(Statuses.initial) Statuses status,
    @Default(Statuses.initial) Statuses patchStatus,
    List<HealthProviderModel>? providers,
    String? patchedProvider,
    Failure? error,
  }) = _GetHealthProvidersState;
  const GetHealthProvidersState._();
}
