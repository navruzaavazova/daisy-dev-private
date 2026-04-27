import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'whoop_url_event.dart';
part 'whoop_url_state.dart';
part 'whoop_url_bloc.freezed.dart';

class WhoopUrlBloc extends BaseBloc<WhoopUrlEvent, WhoopUrlState> {
  WhoopUrlBloc({required WhoopAuthUrlUseCase authUrlUseCase})
      : _authUrlUseCase = authUrlUseCase,
        super(WhoopUrlState()) {
    on<SetWhoopUrlEvent>(_getUrl);
  }
  final WhoopAuthUrlUseCase _authUrlUseCase;

  Future<void> _getUrl(
      SetWhoopUrlEvent event, Emitter<WhoopUrlState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _authUrlUseCase(NoParams());
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(error: f, status: Statuses.error),
      ),
      onSuccess: (s) => emit(
        state.copyWith(status: Statuses.success, url: s),
      ),
    );
  }
}
