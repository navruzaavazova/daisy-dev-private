import 'package:flow_engine/flow_event.dart' show InputSource;

export 'package:flow_engine/flow_event.dart' show InputSource;

abstract class FlowData {
  const FlowData();

  Map<String, dynamic> toJson();

  bool get isComplete;

  List<String> get missingRequiredStepIds;

  InputSource get source;
}
