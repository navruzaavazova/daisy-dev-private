import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

part 'create_report_event.dart';
part 'create_report_state.dart';
part 'create_report_bloc.freezed.dart';

class CreateReportBloc extends BaseBloc<CreateReportEvent, CreateReportState> {
  CreateReportBloc({required CreateReportUseCase createReportUseCase})
      : _createReportUseCase = createReportUseCase,
        super(const CreateReportState()) {
    on<SetCreateReportEvent>(_setCreateReport);
  }

  final CreateReportUseCase _createReportUseCase;

  FutureOr<void> _setCreateReport(
    SetCreateReportEvent event,
    Emitter<CreateReportState> emit,
  ) async {
    emit(
      state.copyWith(status: Statuses.loading),
    );

    final result = await _createReportUseCase(
      CreateReportUseCaseParams(
        period: event.period,
      ),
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
          reports: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
