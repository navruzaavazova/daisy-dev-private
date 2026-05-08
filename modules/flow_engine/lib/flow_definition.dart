import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_step.dart';

abstract class FlowDefinition<D extends FlowData> {
  const FlowDefinition();

  CategoryId get categoryId;

  List<FlowStep> get steps;

  D get initialData;

  D onStepCompleted(FlowStep step, D current, Object payload);

  D onStepSkipped(FlowStep step, D current) => current;

  FlowStep? nextStep(FlowStep current, D data);

  bool canEnter(FlowStep step, D data) => true;

  FlowStep? recoveryFor(FlowStep failedStep, D data);

  StepConfig configFor(FlowStep step, D data);

  String? validate(FlowStep step, D current, Object payload) => null;
}
