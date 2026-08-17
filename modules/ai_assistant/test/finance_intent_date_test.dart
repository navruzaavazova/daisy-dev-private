import 'dart:convert';

import 'package:ai_assistant/voice_assistant/data/services/ai_bridge_service.dart';
import 'package:ai_assistant/voice_assistant/data/services/backend_intent_extractor.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

/// "I want to save money for an RTX 5070 **by 31st of December**" reached the
/// flow with no date, so the target date fell back to the default and the date
/// the user actually said was lost.
///
/// Two separate defects produced that. The backend prompt not returning a date
/// is one and cannot be fixed here. This covers the other: `FinanceIntent` had
/// no date field and the finance branch never read one, so even a prompt that
/// *did* return a date would have had it dropped on the client.
class _StubBridge extends AiBridgeService {
  _StubBridge(this.payload) : super(apiService: _unusedApi);

  final Map<String, dynamic> payload;

  @override
  Future<String> complete({
    required String operation,
    required String input,
    Map<String, dynamic>? context,
  }) async =>
      jsonEncode(payload);

  /// The stub never reaches the network, so the transport is never touched.
  static final ApiService _unusedApi = _NeverCalledApi();
}

class _NeverCalledApi implements ApiService {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('the stub bridge must not touch the network');
}

Future<FinanceIntent> extractFinance(Map<String, dynamic> finance) async {
  final extractor = BackendIntentExtractor(
    _StubBridge({'category': 'finance', 'finance': finance}),
  );
  final result = await extractor.extract('irrelevant — the stub replies');
  return result as FinanceIntent;
}

void main() {
  group('a date the user stated survives extraction', () {
    test('reads the canonical targetDate key', () async {
      final intent = await extractFinance({
        'goal': 'RTX 5070',
        'budget': 700,
        'targetDate': '2026-12-31',
      });

      expect(intent.goal, 'RTX 5070');
      expect(intent.budget, 700);
      expect(intent.targetDate, DateTime(2026, 12, 31));
    });

    test('also accepts `date`, since the prompt ships separately', () async {
      final intent = await extractFinance({
        'goal': 'RTX 5070',
        'budget': 700,
        'date': '2026-12-31',
      });

      expect(intent.targetDate, DateTime(2026, 12, 31));
    });

    test('targetDate wins when both keys are present', () async {
      final intent = await extractFinance({
        'goal': 'RTX 5070',
        'targetDate': '2026-12-31',
        'date': '2026-01-01',
      });

      expect(intent.targetDate, DateTime(2026, 12, 31));
    });

    test('reaches the flow data, not just the intent', () async {
      final intent = await extractFinance({
        'goal': 'RTX 5070',
        'budget': 700,
        'targetDate': '2026-12-31',
      });

      // The step that was missing: toFlowData() dropped the date even once the
      // intent carried it.
      expect(intent.toFlowData().targetDate, DateTime(2026, 12, 31));
    });

    test('a stated date is not replaced by the one-month default', () async {
      final intent = await extractFinance({
        'goal': 'RTX 5070',
        'budget': 700,
        'targetDate': '2026-12-31',
      });

      const definition = FinanceFlowDefinition();
      final withDefaults = definition.withDefaults(intent.toFlowData());

      expect(withDefaults.targetDate, DateTime(2026, 12, 31));
    });
  });

  group('nothing is invented when the user said no date', () {
    test('an absent date stays null on the intent', () async {
      final intent = await extractFinance({'goal': 'RTX 5070', 'budget': 700});

      // Null here is the honest answer — the fallback belongs to the flow
      // definition, which is the only place that can be overridden by a real
      // one. See `no_fabricated_voice_data_test`.
      expect(intent.targetDate, isNull);
    });

    test('an unparseable date stays null rather than guessing', () async {
      final intent = await extractFinance({
        'goal': 'RTX 5070',
        'targetDate': 'next Christmas',
      });

      expect(intent.targetDate, isNull);
    });

    test('an empty string stays null', () async {
      final intent = await extractFinance({
        'goal': 'RTX 5070',
        'targetDate': '',
      });

      expect(intent.targetDate, isNull);
    });
  });
}
