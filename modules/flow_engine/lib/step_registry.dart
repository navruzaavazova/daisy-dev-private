import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

typedef StepWidgetBuilder = Widget Function(FlowStepContext ctx);

/// Bridges a step's "ready to submit" state to the host's single shared confirm
/// button (the round checkmark in the interaction screen's bottom bar), so
/// steps don't each draw their own CTA.
///
/// A step [bind]s itself (passing `this` as the owner) whenever its input
/// changes, and [release]s on dispose. The host shows the confirm while
/// [canSubmit] is true and calls [submit] on tap. Owner-checking makes the
/// brief overlap while one step replaces another safe: a late [release] from
/// the outgoing step won't wipe the incoming step's binding.
class StepSubmitController extends ChangeNotifier {
  Object? _activeStep;
  Object? _boundStep;
  Object? _owner;
  bool _canSubmit = false;
  VoidCallback? _onSubmit;
  bool _disposed = false;

  /// Confirm only when the bound step is the one the host says is on screen.
  /// This filters out a binding that lingers from the previous step while it
  /// animates away — so an auto-advancing step (e.g. the date chips, which
  /// don't bind at all) never inherits a stale confirm.
  bool get canSubmit => _canSubmit && _boundStep != null && _boundStep == _activeStep;

  /// Host stamps the on-screen step id each build.
  ///
  /// This used to be silent, on the assumption that the confirm bar always
  /// rebuilds together with the host. It doesn't: the bar listens to this
  /// controller, so a step that binds while [_activeStep] still holds the
  /// previous id (or null, which happens on any non-[FlowActive] frame such as
  /// a submit round-trip) stays hidden until something unrelated rebuilds the
  /// host. That is the "confirm tick only comes back after you tap into the
  /// text and out again" report — tapping the field is the unrelated rebuild.
  ///
  /// Notifying on an actual change costs one rebuild of the bar and makes the
  /// state self-correcting. [_notify] already defers when called mid-build.
  void setActiveStep(Object? stepId) {
    if (_activeStep == stepId) return;
    _activeStep = stepId;
    _notify();
  }

  void bind(
    Object owner,
    Object stepId, {
    required bool canSubmit,
    required VoidCallback onSubmit,
  }) {
    _owner = owner;
    _boundStep = stepId;
    // Tear-offs of the same instance method compare equal, so this only
    // notifies when the submittable state actually flips.
    if (_canSubmit == canSubmit && _onSubmit == onSubmit) return;
    _canSubmit = canSubmit;
    _onSubmit = onSubmit;
    _notify();
  }

  void submit() {
    if (canSubmit) _onSubmit?.call();
  }

  void release(Object owner) {
    if (_owner != owner) return;
    _owner = null;
    _boundStep = null;
    _onSubmit = null;
    if (!_canSubmit) return;
    _canSubmit = false;
    _notify();
  }

  /// [release] runs from a step's `dispose()`, which the framework calls while
  /// it is rebuilding the tree — notifying synchronously there would
  /// markNeedsBuild the host's ListenableBuilder mid-build ("widget tree was
  /// locked"). Defer to the end of the frame in that case.
  void _notify() {
    if (_disposed) return;
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (!_disposed) notifyListeners();
      });
      return;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Drop-in lifecycle for a step that wants the shared confirm button. Implement
/// [stepContext]/[canStepSubmit]/[submitStep], call [initStepSubmit] in
/// initState, [disposeStepSubmit] in dispose, and [syncStepSubmit] from every
/// change handler (text listener, setState, …).
mixin StepSubmitBinding<T extends StatefulWidget> on State<T> {
  FlowStepContext get stepContext;
  bool get canStepSubmit;
  void submitStep();

  void syncStepSubmit() {
    if (!mounted) return;
    stepContext.submitController.bind(
      this,
      stepContext.step.id,
      canSubmit: canStepSubmit,
      onSubmit: submitStep,
    );
  }

  /// Bind after the first frame so the initial notify never lands mid-build.
  void initStepSubmit() {
    WidgetsBinding.instance.addPostFrameCallback((_) => syncStepSubmit());
  }

  void disposeStepSubmit() {
    stepContext.submitController.release(this);
  }
}

class FlowStepContext {
  const FlowStepContext({
    required this.step,
    required this.data,
    required this.config,
    required this.onSubmit,
    required this.onBack,
    required this.submitController,
    this.onSkip,
    this.voiceTranscripts,
  });

  final FlowStep step;
  final FlowData data;
  final StepConfig config;
  final void Function(Object payload, {InputSource source}) onSubmit;
  final VoidCallback onBack;
  final VoidCallback? onSkip;

  /// Host's shared confirm button for this step (see [StepSubmitController]).
  final StepSubmitController submitController;

  // Broadcast of completed Whisper transcripts coming from the listening
  // shell. Plumbed from the screen so step widgets can react (e.g. fill a
  // TextField live) without having to import the `ai_assistant` cubit and
  // creating a flow_engine → ai_assistant cycle. Null when no voice source
  // is wired (tests, isolated harnesses).
  final Stream<String>? voiceTranscripts;
}

class StepRegistry {
  StepRegistry._();

  static final Map<String, StepWidgetBuilder> _map = {};

  static void register(String stepId, StepWidgetBuilder builder) {
    _map[stepId] = builder;
  }

  static Widget resolve(FlowStepContext ctx) {
    final builder = _map[ctx.step.id];
    assert(
      builder != null,
      '[StepRegistry] No widget registered for step: "${ctx.step.id}". '
      'Call StepRegistry.register("${ctx.step.id}", ...) in main().',
    );
    return builder!(ctx);
  }
}
