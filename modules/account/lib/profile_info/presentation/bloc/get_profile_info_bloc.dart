import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_profile_info_event.dart';
part 'get_profile_info_state.dart';
part 'get_profile_info_bloc.freezed.dart';

class GetProfileInfoBloc
    extends BaseBloc<GetProfileInfoEvent, GetProfileInfoState> {
  GetProfileInfoBloc({
    required GetProfileInfoUseCase getProfileInfoUseCase,
    required GetCachedProfileUseCase getCachedProfileUseCase,
  })  : _getProfileInfoUseCase = getProfileInfoUseCase,
        _getCachedProfileUseCase = getCachedProfileUseCase,
        super(GetProfileInfoState()) {
    on<SetGetProfileInfoEvent>(_getProfileInfo);
  }

  final GetProfileInfoUseCase _getProfileInfoUseCase;
  final GetCachedProfileUseCase _getCachedProfileUseCase;

  Future<void> _getProfileInfo(
      SetGetProfileInfoEvent event, Emitter<GetProfileInfoState> emit) async {
    // Cache-first: show the locally persisted profile (name + photo)
    // immediately, then refresh from the network in the background.
    final cachedResult = await _getCachedProfileUseCase(NoParams());
    final cached = cachedResult.fold(
      onFailure: (_) => null,
      onSuccess: (s) => s,
    );
    final hasCache = cached != null;

    emit(
      state.copyWith(
        profile: cached ?? state.profile,
        status: hasCache ? Statuses.success : Statuses.loading,
      ),
    );

    final result = await _getProfileInfoUseCase(
      NoParams(),
    );
    result.fold(
      // Keep showing the cache on failure; only surface an error if we had
      // nothing to show.
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: hasCache ? Statuses.success : Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          profile: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
