import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'get_health_providers_event.dart';
part 'get_health_providers_state.dart';
part 'get_health_providers_bloc.freezed.dart';

class GetHealthProvidersBloc
    extends BaseBloc<GetHealthProvidersEvent, GetHealthProvidersState> {
  GetHealthProvidersBloc({
    required GetHealthProvidersUseCase providersUseCase,
    required PatchHealthProviderUseCase patchUseCase,
  })  : _providersUseCase = providersUseCase,
        _patchUseCase = patchUseCase,
        super(GetHealthProvidersState()) {
    on<SetGetHealthProvidersEvent>(_getProviders);
    on<PatchHealthProviderEvent>(_patchProvider);
  }

  final GetHealthProvidersUseCase _providersUseCase;
  final PatchHealthProviderUseCase _patchUseCase;

  Future<void> _getProviders(
    SetGetHealthProvidersEvent event,
    Emitter<GetHealthProvidersState> emit,
  ) async {
    final result = await _providersUseCase(
      NoParams(),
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
            providers: s,
            status: Statuses.success,
          ),
        );
      },
    );
  }

  Future<void> _patchProvider(
    PatchHealthProviderEvent event,
    Emitter<GetHealthProvidersState> emit,
  ) async {
    emit(state.copyWith(patchStatus: Statuses.loading));

    final result = await _patchUseCase(
      PatchHealthProviderParams(
        id: event.id,
        isMain: event.isMain,
        provider: event.provider,
      ),
    );

    result.fold(
      onFailure: (f) => emit(state.copyWith(patchStatus: Statuses.error, error: f)),
      onSuccess: (_) => emit(
        state.copyWith(
          patchStatus: Statuses.success,
          patchedProvider: event.provider,
        ),
      ),
    );
  }
}
