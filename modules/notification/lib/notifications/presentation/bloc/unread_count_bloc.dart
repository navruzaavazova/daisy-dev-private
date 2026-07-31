import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

part 'unread_count_event.dart';
part 'unread_count_state.dart';
part 'unread_count_bloc.freezed.dart';

/// Отдельный лёгкий блок только под счётчик непрочитанных:
/// живёт в скоупе виджета [UnreadCountBadge], а не на весь экран.
class UnreadCountBloc extends BaseBloc<UnreadCountEvent, UnreadCountState> {
  UnreadCountBloc({
    required GetUnreadCountUseCase getUnreadCountUseCase,
  })  : _getUnreadCountUseCase = getUnreadCountUseCase,
        super(const UnreadCountState()) {
    on<FetchUnreadCountEvent>(_fetch);
  }

  final GetUnreadCountUseCase _getUnreadCountUseCase;

  Future<void> _fetch(
    FetchUnreadCountEvent event,
    Emitter<UnreadCountState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading));

    final result = await _getUnreadCountUseCase(NoParams());

    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          status: Statuses.error,
          error: failure,
        ),
      ),
      onSuccess: (count) => emit(
        state.copyWith(
          status: Statuses.success,
          count: count,
          error: null,
        ),
      ),
    );
  }
}
