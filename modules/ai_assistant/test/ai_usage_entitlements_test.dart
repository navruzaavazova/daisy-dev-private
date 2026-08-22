import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter_test/flutter_test.dart';

/// Ответ ручки в том виде, в каком её отдаёт бэк.
Map<String, dynamic> _body({Object? aiQuota, bool proActive = false}) => {
      'pro': {'active': proActive},
      'ai_quota': aiQuota,
    };

void main() {
  group('entitlements → AiUsageModel', () {
    test('free user: остаток считается, вход разрешён', () {
      final model = AiUsageDto.fromJson(
        _body(
          aiQuota: {
            'limit': 10,
            'used': 3,
            'resets_at': '2026-08-22T00:00:00Z',
          },
        ),
      ).toEntity();

      expect(model.isPro, isFalse);
      expect(model.quota?.limit, 10);
      expect(model.quota?.used, 3);
      expect(model.quota?.remaining, 7);
      expect(model.quota?.resetsAt, DateTime.utc(2026, 8, 22));
      expect(model.allowed, isTrue);
    });

    test('квота выбрана — вход закрыт', () {
      final model = AiUsageDto.fromJson(
        _body(aiQuota: {'limit': 10, 'used': 10}),
      ).toEntity();

      expect(model.quota?.isExhausted, isTrue);
      expect(model.allowed, isFalse);
    });

    test('used больше limit не даёт отрицательный остаток', () {
      final model = AiUsageDto.fromJson(
        _body(aiQuota: {'limit': 10, 'used': 13}),
      ).toEntity();

      expect(model.quota?.remaining, 0);
      expect(model.allowed, isFalse);
    });

    test('ai_quota: null у подписчика — это безлимит, а не пустые данные', () {
      final model = AiUsageDto.fromJson(_body(proActive: true)).toEntity();

      expect(model.isPro, isTrue);
      expect(model.quota, isNull);
      expect(model.allowed, isTrue);
    });

    test('лимит не пришёл — пускаем, а не запираем на кривом ответе', () {
      final model = AiUsageDto.fromJson(
        _body(aiQuota: {'used': 3}),
      ).toEntity();

      expect(model.quota, isNull);
      expect(model.allowed, isTrue);
    });
  });
}
