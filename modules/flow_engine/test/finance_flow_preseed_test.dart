import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/features/finance/finance_flow_definition.dart';
import 'package:flow_engine/flow_bloc.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/flow_event.dart';
import 'package:flow_engine/flow_state.dart';
import 'package:flutter_test/flutter_test.dart';

/// The reported bug: launching the AI flow and saying the whole thing at once
/// ("I want to save money to buy a used car for 11000") reached the confirm
/// sheet with the date reading "Not set", and `FinanceGoalFlowSubmitter` then
/// threw `StateError: ... targetDate=null`.
///
/// Cause: `targetDate` is not collected by a step — it rides on the goal step's
/// date chip and is otherwise defaulted in `initialData`. But `startWithData`
/// replaced the collected state outright and never consulted `initialData`, so
/// preseeding the goal skipped the only thing that set the date.
void main() {
  FlowBloc<FinanceData> build() =>
      FlowBloc<FinanceData>(definition: const FinanceFlowDefinition());

  /// Mirrors `FinanceFlowDefinition._oneMonthFrom`: same day next month,
  /// clamped to that month's length.
  DateTime defaultDate() {
    final now = DateTime.now();
    final year = now.month == 12 ? now.year + 1 : now.year;
    final month = now.month == 12 ? 1 : now.month + 1;
    final lastDay = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, now.day.clamp(1, lastDay));
  }

  /// What `FinanceIntent.toFlowData()` produces: no target date at all.
  FinanceData fromVoice({String? goal, double? budget}) => FinanceData(
        goal: goal,
        budget: budget,
        source: InputSource.voice,
      );

  group('everything said at once', () {
    test('reaches confirmation with the date defaulted, not null', () async {
      final bloc = build()
        ..startWithData(fromVoice(goal: 'buy a used car', budget: 11000));
      await Future<void>.delayed(Duration.zero);

      final state = bloc.state;
      expect(state, isA<FlowReadyToConfirm<FinanceData>>());

      final data = (state as FlowReadyToConfirm<FinanceData>).finalData;
      expect(data.goal, 'buy a used car');
      expect(data.budget, 11000);
      // The assertion that was failing in production.
      expect(data.targetDate, defaultDate());

      await bloc.close();
    });
  });

  group('only the goal said', () {
    test('stops on the budget step with the date already defaulted', () async {
      final bloc = build()..startWithData(fromVoice(goal: 'buy a used car'));
      await Future<void>.delayed(Duration.zero);

      final state = bloc.state as FlowActive<FinanceData>;
      expect(state.currentStep, const BudgetStep());
      // Would also have been null before the fix — this path crashed too, just
      // one step later, which is why the bug looked like it needed the amount.
      expect(state.collectedData.targetDate, defaultDate());

      await bloc.close();
    });

    test('completing the budget still carries the date to confirmation',
        () async {
      final bloc = build()..startWithData(fromVoice(goal: 'buy a used car'));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const StepCompleted(11000.0));
      await Future<void>.delayed(Duration.zero);

      final data =
          (bloc.state as FlowReadyToConfirm<FinanceData>).finalData;
      expect(data.budget, 11000);
      expect(data.targetDate, defaultDate());

      await bloc.close();
    });
  });

  group('defaults never overwrite what the caller supplied', () {
    test('a preseeded target date survives', () async {
      final chosen = DateTime(2027, 3, 12);
      final bloc = build()
        ..startWithData(FinanceData(
          goal: 'buy a used car',
          budget: 11000,
          targetDate: chosen,
        ));
      await Future<void>.delayed(Duration.zero);

      final data =
          (bloc.state as FlowReadyToConfirm<FinanceData>).finalData;
      expect(data.targetDate, chosen);

      await bloc.close();
    });

    test('seedData mid-flow also gets the default', () async {
      final bloc = build()..start();
      await Future<void>.delayed(Duration.zero);

      // A seed that carries no date must not strip the one already collected.
      bloc.seedData(fromVoice(goal: 'buy a used car'));
      await Future<void>.delayed(Duration.zero);

      final state = bloc.state as FlowActive<FinanceData>;
      expect(state.collectedData.targetDate, defaultDate());

      await bloc.close();
    });
  });

  group('one month out, against fixed dates', () {
    DateTime from(int y, int m, int d) =>
        FinanceFlowDefinition.oneMonthFrom(DateTime(y, m, d));

    test('an ordinary day keeps its day-of-month', () {
      expect(from(2026, 8, 17), DateTime(2026, 9, 17));
    });

    test('December rolls into the next year', () {
      expect(from(2026, 12, 15), DateTime(2027, 1, 15));
    });

    test('a day the next month does not have is clamped, not rolled over', () {
      // The whole point of clamping: plain DateTime arithmetic turns this into
      // 3 March, which does not read as "a month later".
      expect(from(2026, 1, 31), DateTime(2026, 2, 28));
      expect(from(2028, 1, 31), DateTime(2028, 2, 29)); // leap year
      expect(from(2026, 3, 31), DateTime(2026, 4, 30));
      expect(from(2026, 5, 31), DateTime(2026, 6, 30));
    });

    test('the last day of a long month lands on the last day of a short one', () {
      expect(from(2026, 10, 31), DateTime(2026, 11, 30));
    });

    test('29 February maps into March intact', () {
      expect(from(2028, 2, 29), DateTime(2028, 3, 29));
    });

    test('the result is date-only — no time rides along', () {
      final result = FinanceFlowDefinition.oneMonthFrom(
        DateTime(2026, 8, 17, 15, 42, 9),
      );
      expect(result, DateTime(2026, 9, 17));
    });
  });

  group('the keyboard path is unchanged', () {
    test('start() still lands on the goal step with the date defaulted', () async {
      final bloc = build()..start();
      await Future<void>.delayed(Duration.zero);

      final state = bloc.state as FlowActive<FinanceData>;
      expect(state.currentStep, const GoalStep());
      expect(state.collectedData.targetDate, defaultDate());

      await bloc.close();
    });
  });
}
