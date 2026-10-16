import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

part 'export_report_event.dart';
part 'export_report_state.dart';
part 'export_report_bloc.freezed.dart';

/// Экспорт отчёта в PDF: сборка файла и передача его в системный диалог.
///
/// Отдельно от [ReportsOverviewBloc]: у экспорта свой цикл загрузки, и ошибка
/// экспорта не должна превращать экран с цифрами в экран ошибки.
class ExportReportBloc extends BaseBloc<ExportReportEvent, ExportReportState> {
  ExportReportBloc({
    required ExportReportUseCase exportReportUseCase,
  })  : _exportReportUseCase = exportReportUseCase,
        super(const ExportReportState()) {
    on<ExportReportRequestedEvent>(_export);
  }

  final ExportReportUseCase _exportReportUseCase;

  FutureOr<void> _export(
    ExportReportRequestedEvent event,
    Emitter<ExportReportState> emit,
  ) async {
    // Второй тап, пока собирается PDF или открыт системный диалог, — мимо:
    // иначе поверх одного диалога полез бы второй.
    if (state.status.isLoading) return;

    emit(
      state.copyWith(
        status: Statuses.loading,
        outcome: null,
        error: null,
      ),
    );

    final result = await _exportReportUseCase(event.params);

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          status: Statuses.error,
          error: f,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
          outcome: s,
        ),
      ),
    );
  }
}
