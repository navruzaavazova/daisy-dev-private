import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

part 'reports_overview_event.dart';
part 'reports_overview_state.dart';
part 'reports_overview_bloc.freezed.dart';

/// Данные экрана Reports: один запрос отдаёт все четыре секции сразу, поэтому и
/// блок один на весь экран, а не по блоку на категорию.
class ReportsOverviewBloc
    extends BaseBloc<ReportsOverviewEvent, ReportsOverviewState> {
  ReportsOverviewBloc({
    required GetReportsOverviewUseCase getReportsOverviewUseCase,
  })  : _getReportsOverviewUseCase = getReportsOverviewUseCase,
        super(const ReportsOverviewState()) {
    on<FetchReportsOverviewEvent>(_fetch);
  }

  final GetReportsOverviewUseCase _getReportsOverviewUseCase;

  FutureOr<void> _fetch(
    FetchReportsOverviewEvent event,
    Emitter<ReportsOverviewState> emit,
  ) async {
    // Период выставляем сразу: переключатель уже перекрасился, и экран должен
    // знать, за что грузится, ещё до ответа.
    //
    // Ошибку здесь же снимаем: иначе ретрай не давал бы обратной связи —
    // экран так и стоял бы на сообщении об ошибке вместо загрузки.
    emit(
      state.copyWith(
        status: Statuses.loading,
        period: event.period,
        error: null,
      ),
    );

    final result = await _getReportsOverviewUseCase(
      ReportsOverviewParams(period: event.period),
    );

    result.fold(
      // Прошлый отчёт намеренно не затираем: на ошибке экран показывает
      // последние известные цифры с баннером ретрая вместо пустой простыни.
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          report: s,
          error: null,
          status: Statuses.success,
        ),
      ),
    );
  }
}
