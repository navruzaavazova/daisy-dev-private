import 'package:actions/activities/domain/models/activity_use_case_params.dart';
import 'package:actions/activities/domain/use_case/create_activity_use_case.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:flutter/material.dart' show TimeOfDay;

/// Bridges the engine's collected [RelaxData] to `POST /api/v1/activities/`
/// and returns the same data enriched with the server-assigned id.
///
/// Lives in `actions` (like [TaskFlowSubmitter]) so flow_engine stays free of
/// the activities data layer.
class RelaxFlowSubmitter implements FlowSubmitter<RelaxData> {
  const RelaxFlowSubmitter({required CreateActivityUseCase createActivity}) : _createActivity = createActivity;

  final CreateActivityUseCase _createActivity;

  @override
  Future<RelaxData> submit(RelaxData data) async {
    final result = await _createActivity(_buildParams(data));
    // UseCase folds Failures into the Result instead of throwing, but
    // FlowSubmitter's contract is "throw on failure" — and FlowBloc keeps the
    // typed Failure for FailureView when it sees one. So rethrow as-is.
    return result.fold(
      onFailure: (failure) => throw failure,
      onSuccess: (created) => data.copyWith(id: created.id),
    );
  }

  ActivityUseCaseParams _buildParams(RelaxData data) {
    final title = data.title;
    final subCategoryId = data.subCategoryId;
    final from = data.timeFrom;
    final to = data.timeTo;
    if (title == null || subCategoryId == null || from == null || to == null) {
      // The engine guarantees all four before the terminal state. Hitting this
      // means somebody bypassed the flow — fail loudly rather than POST junk.
      throw StateError(
        'RelaxFlowSubmitter received incomplete data: title=$title, '
        'subCategoryId=$subCategoryId, from=$from, to=$to',
      );
    }

    // There is no date step: only a voice intent can supply one, otherwise the
    // activity lands on today.
    final day = data.date ?? DateTime.now();
    final start = _at(day, from);
    // Local wall-clock times, no `.toUtc()` — ActivityRequestDto serializes
    // them as-is and the existing create UI sends local too.
    var end = _at(day, to);
    if (!end.isAfter(start)) end = end.add(const Duration(days: 1));

    return ActivityUseCaseParams(
      customActivityId: 'custom_activity_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      subCategory: subCategoryId,
      startTime: start,
      endTime: end,
      status: 'not_completed',
      // TODO(navruza): ActivityRequestDto.isVoiceAdded is a hardcoded `false`
      // and isn't settable, so voice provenance can only ride on `source`.
      source: data.source == InputSource.voice ? 'voice' : 'manual',
    );
  }

  DateTime _at(DateTime day, TimeOfDay time) => DateTime(day.year, day.month, day.day, time.hour, time.minute);
}
