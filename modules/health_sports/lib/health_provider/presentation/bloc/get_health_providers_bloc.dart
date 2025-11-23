import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'get_health_providers_event.dart';
part 'get_health_providers_state.dart';
part 'get_health_providers_bloc.freezed.dart';

class GetHealthProvidersBloc
    extends BaseBloc<GetHealthProvidersEvent, GetHealthProvidersState> {
  GetHealthProvidersBloc({required GetHealthProvidersUseCase providersUseCase})
      : _providersUseCase = providersUseCase,
        super(GetHealthProvidersState()) {
    on<SetGetHealthProvidersEvent>(_getProviders);
  }

  final GetHealthProvidersUseCase _providersUseCase;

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
}
