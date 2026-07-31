abstract class FlowStep {
  const FlowStep({required this.id, this.isOptional = false});

  final String id;
  final bool isOptional;

  @override
  bool operator ==(Object other) => other is FlowStep && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

class StepConfig {
  const StepConfig({
    required this.question,
    this.hint,
    this.ctaLabel = 'Continue',
    this.showSkip = false,
    this.showBack = true,
    this.hidesPetal = false,
    this.hidesKeyboardToggle = false,
    this.seedsFromVoiceIntent = false,
    this.extras = const {},
  });

  final String question;
  final String? hint;
  final String ctaLabel;
  final bool showSkip;
  final bool showBack;

  /// When true, the InteractionScreen hides the petal so this step's widget
  /// gets the full pane (e.g. long category-picker lists, in-step confirmation
  /// panes, focused text-entry steps). Default behavior keeps the petal
  /// visible at its natural size.
  final bool hidesPetal;

  /// When true, the bottom bar drops its keyboard toggle and leaves the mic as
  /// the only input affordance. For steps that already own their text field or
  /// pickers, the toggle's separate text mode is redundant.
  final bool hidesKeyboardToggle;

  /// When true, a transcript captured on this step is first run through the
  /// whole-sentence intent extractor: "read a book from 2 to 3pm" can then fill
  /// several fields at once and restart the flow at the first field the
  /// sentence didn't cover. Only worth setting on a flow's opening step, where
  /// nothing collected so far can be lost.
  final bool seedsFromVoiceIntent;

  final Map<String, Object> extras;
}
