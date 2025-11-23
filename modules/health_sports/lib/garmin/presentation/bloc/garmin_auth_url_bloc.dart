import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'garmin_auth_url_event.dart';
part 'garmin_auth_url_state.dart';
part 'garmin_auth_url_bloc.freezed.dart';

class GarminAuthUrlBloc
    extends BaseBloc<GarminAuthUrlEvent, GarminAuthUrlState> {
  final GarminAuthUrlUseCase _garminAuthUrlUseCase;

  GarminAuthUrlBloc({required GarminAuthUrlUseCase garminAuthUrlUseCase})
      : _garminAuthUrlUseCase = garminAuthUrlUseCase,
        super(GarminAuthUrlState()) {
    on<SetGarminAuthUrlEvent>(_getUrl);
  }

  Future<void> _getUrl(
      SetGarminAuthUrlEvent event, Emitter<GarminAuthUrlState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _garminAuthUrlUseCase(NoParams());
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error

        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
          url: s
        ),
      ),
    );
  }
}
