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
    this.extras = const {},
  });

  final String question;
  final String? hint;
  final String ctaLabel;
  final bool showSkip;
  final bool showBack;
  final Map<String, Object> extras;
}
