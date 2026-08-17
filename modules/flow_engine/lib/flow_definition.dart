import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_step.dart';

abstract class FlowDefinition<D extends FlowData> {
  const FlowDefinition();

  CategoryId get categoryId;

  List<FlowStep> get steps;

  D get initialData;

  /// Applies the flow's defaults to data collected elsewhere.
  ///
  /// [initialData] only covers the `start()` path. Data arriving from voice or
  /// text intent extraction goes through `startWithData`/`seedData` instead, and
  /// used to replace the initial state outright — silently dropping every
  /// default the definition declares. A flow whose submitter relies on a default
  /// then failed only on the preseeded path, and only at the very end.
  ///
  /// Override for any field that is required downstream but is *not* collected
  /// by a step, and express [initialData] in terms of this so the default lives
  /// in exactly one place. Must leave values the caller supplied untouched.
  D withDefaults(D preseeded) => preseeded;

  D onStepCompleted(FlowStep step, D current, Object payload);

  D onStepSkipped(FlowStep step, D current) => current;

  FlowStep? nextStep(FlowStep current, D data);

  bool canEnter(FlowStep step, D data) => true;

  FlowStep? recoveryFor(FlowStep failedStep, D data);

  StepConfig configFor(FlowStep step, D data);

  String? validate(FlowStep step, D current, Object payload) => null;

  /// When false, the flow short-circuits past [FlowReadyToConfirm] and emits
  /// [FlowComplete] as soon as all required steps are filled. Useful for
  /// flows whose final step is itself the user's commit action (e.g. the
  /// tasks flow, where pressing "Add Task" *is* the confirmation).
  bool get requiresConfirmation => true;

  /// When true, the engine keeps visiting a trailing *optional* step (e.g. the
  /// social notes step) after the last required field is filled, instead of
  /// terminating the moment [FlowData.isComplete] flips. Off by default so
  /// flows that intentionally skip their trailing optional step keep doing so.
  bool get collectsTrailingOptionalSteps => false;
}
