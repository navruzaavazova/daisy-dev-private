import 'package:flow_engine/flow_data.dart';

class FinanceData extends FlowData {
  const FinanceData({
    this.goal,
    this.budget,
    this.notes,
    this.source = InputSource.keyboard,
  });

  final String? goal;
  final double? budget;
  final String? notes;

  @override
  final InputSource source;

  FinanceData copyWith({
    String? goal,
    double? budget,
    String? notes,
    InputSource? source,
  }) =>
      FinanceData(
        goal: goal ?? this.goal,
        budget: budget ?? this.budget,
        notes: notes ?? this.notes,
        source: source ?? this.source,
      );

  @override
  bool get isComplete => goal != null && budget != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (goal == null) 'finance.goal',
        if (budget == null) 'finance.budget',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'finance',
        'goal': goal,
        'budget': budget,
        'notes': notes,
        'source': source.name,
      };
}
