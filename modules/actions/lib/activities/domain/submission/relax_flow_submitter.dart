import 'package:actions/activities/domain/models/activity_use_case_params.dart';
import 'package:actions/activities/domain/use_case/create_activity_use_case.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/subcategories/subcategories.dart';
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:flutter/material.dart' show TimeOfDay;

/// Bridges the engine's collected [RelaxData] to `POST /api/v1/activities/`.
///
/// Lives in `actions` (like [TaskFlowSubmitter]) so flow_engine stays free of
/// the activities data layer.
///
/// The flow collects no sub-category, but the endpoint requires one, so it is
/// resolved here: the leisure sub-categories are fetched and the first one is
/// used. Replace this with the user's pick if a sub-category step ever lands
/// in the flow again.
class RelaxFlowSubmitter implements FlowSubmitter<RelaxData> {
  const RelaxFlowSubmitter({
    required CreateActivityUseCase createActivity,
    required GetRelaxSubcategoriesUseCase getSubcategories,
  })  : _createActivity = createActivity,
        _getSubcategories = getSubcategories;

  final CreateActivityUseCase _createActivity;
  final GetRelaxSubcategoriesUseCase _getSubcategories;

  @override
  Future<RelaxData> submit(RelaxData data) async {
    final subCategoryId = await _resolveSubCategoryId();
    final result = await _createActivity(_buildParams(data, subCategoryId));
    // UseCase folds Failures into the Result instead of throwing, but
    // FlowSubmitter's contract is "throw on failure" — and FlowBloc keeps the
    // typed Failure for FailureView when it sees one. So rethrow as-is.
    return result.fold(
      onFailure: (failure) => throw failure,
      // Nothing on RelaxData carries a server id, so the data rides through
      // unchanged; FlowComplete just needs something of type RelaxData.
      onSuccess: (_) => data,
    );
  }

  Future<int> _resolveSubCategoryId() async {
    final result = await _getSubcategories(NoParams());
    return result.fold(
      onFailure: (failure) => throw failure,
      onSuccess: (all) {
        final leisure = all.where((s) => s.category == kRelaxCategoryId).toList();
        final pick = leisure.isNotEmpty ? leisure.first : null;
        if (pick == null) {
          throw StateError(
            'RelaxFlowSubmitter found no sub-category under category '
            '$kRelaxCategoryId — cannot POST an activity without one.',
          );
        }
        return pick.id;
      },
    );
  }

  ActivityUseCaseParams _buildParams(RelaxData data, int subCategoryId) {
    final habitName = data.habitName;
    final from = data.timeFrom;
    final to = data.timeTo;
    if (habitName == null || from == null || to == null) {
      // The engine guarantees these before the terminal state. Hitting this
      // means somebody bypassed the flow — fail loudly rather than POST junk.
      throw StateError(
        'RelaxFlowSubmitter received incomplete data: habitName=$habitName, '
        'from=$from, to=$to',
      );
    }

    final day = data.date ?? DateTime.now();
    final start = _at(day, from);
    // Local wall-clock times, no `.toUtc()` — ActivityRequestDto serializes
    // them as-is and the existing create UI sends local too.
    var end = _at(day, to);
    if (!end.isAfter(start)) end = end.add(const Duration(days: 1));

    return ActivityUseCaseParams(
      customActivityId: 'custom_activity_${DateTime.now().millisecondsSinceEpoch}',
      title: habitName,
      subCategory: subCategoryId,
      startTime: start,
      endTime: end,
      status: 'not_completed',
      // Always 'manual': the backend rejects "voice" as a choice for this
      // field, and ActivityRequestDto.isVoiceAdded is a hardcoded `false` with
      // no setter — so voice provenance simply isn't representable today.
      source: 'manual',
    );
  }

  DateTime _at(DateTime day, TimeOfDay time) => DateTime(day.year, day.month, day.day, time.hour, time.minute);
}
