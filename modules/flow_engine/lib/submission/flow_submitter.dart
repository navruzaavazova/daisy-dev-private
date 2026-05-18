import 'package:flow_engine/flow_data.dart';

/// Final side-effect of a flow: ship the collected data somewhere.
///
/// Implementations live in feature modules (e.g. `TaskFlowSubmitter` in
/// `actions/tasks`) and are registered against a [FlowDefinition] via
/// `CategoryRegistration.submitterFactory`. The [FlowBloc] looks one up
/// automatically when the flow's terminal state would otherwise be reached.
///
/// Contract:
/// - On success, return a copy of the data updated with anything the backend
///   contributes (commonly a server-assigned `id`). The returned value is
///   what eventually rides on [FlowComplete].
/// - On failure, throw. The bloc converts the thrown error into a
///   [FlowFailed] state and exposes the original `data` on it as
///   `partialData` so the user can retry without re-collecting fields.
abstract interface class FlowSubmitter<D extends FlowData> {
  const FlowSubmitter();

  Future<D> submit(D data);
}
