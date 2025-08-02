import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'log_out_event.dart';
part 'log_out_state.dart';
part 'log_out_bloc.freezed.dart';

class LogOutBloc extends BaseBloc<LogOutEvent, LogOutState> {
  LogOutBloc({required LogOutUseCase logOutUseCase})
      : _logOutUseCase = logOutUseCase,
        super(LogOutState()) {
    on<SetLogOutEvent>(_logOut);
  }

  final LogOutUseCase _logOutUseCase;

  Future<void> _logOut(SetLogOutEvent event, Emitter<LogOutState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _logOutUseCase(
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
          status: Statuses.success,
        ),
      ),
    );
  }
}
