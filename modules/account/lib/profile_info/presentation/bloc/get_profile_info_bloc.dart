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
  })  : _getProfileInfoUseCase = getProfileInfoUseCase,
        super(GetProfileInfoState()) {
    on<SetGetProfileInfoEvent>(_getProfileInfo);
  }

  final GetProfileInfoUseCase _getProfileInfoUseCase;

  Future<void> _getProfileInfo(
      SetGetProfileInfoEvent event, Emitter<GetProfileInfoState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _getProfileInfoUseCase(
      NoParams(),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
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
