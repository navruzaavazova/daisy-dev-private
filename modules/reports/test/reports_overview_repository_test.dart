import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

/// Датасорс, отдающий заранее заданный сырой JSON — так тест проходит через
/// настоящий разбор DTO, а не через руками собранные объекты.
class _StubDataSource implements ReportsOverviewRemoteDataSource {
  const _StubDataSource(this._json);

  final Map<String, dynamic> _json;

  @override
  Future<ReportsOverviewResponse> getOverview(
    ReportsOverviewRequestDto query,
  ) async {
    return ReportsOverviewResponse.fromJson(_json);
  }
}

Map<String, dynamic> _envelope(Map<String, dynamic>? data) => {
      'success': true,
      'message': 'ok',
      'data': data,
    };

Future<ReportsOverviewModel> _load(Map<String, dynamic> json) {
  return ReportsOverviewRepositoryImpl(
    remoteDataSource: _StubDataSource(json),
  ).getOverview(
    const ReportsOverviewParams(period: ReportPeriod.weekly),
  );
}

void main() {
  group('пустой ответ', () {
    test('200 без data — это Failure, а не голый Exception', () {
      // Важно именно семейство Failure: `UseCase.convertError` конвертирует
      // только его, а прочие исключения перебрасывает наружу — блок тогда не
      // дойдёт до состояния ошибки и экран зависнет в шиммере.
      expect(
        () => _load(_envelope(null)),
        throwsA(isA<Failure>()),
      );
    });

    test('пустой объект data разбирается в дефолты', () async {
      final report = await _load(_envelope(const {}));

      expect(report.work.plannedCount, 0);
      expect(report.health.history, isEmpty);
      expect(report.family.groups, isEmpty);
      expect(report.relaxation.savedHours, isNull);
    });
  });

  group('пропущенные поля переживаются', () {
    test('нет drink_water — соседние метрики не страдают', () async {
      final report = await _load(
        _envelope(const {
          'period': 'weekly',
          'health': {'calories_today': 1450},
        }),
      );

      expect(report.health.drinkWater, isNull);
      expect(report.health.caloriesToday, 1450.0);
    });

    test('нет целой секции — остальные разбираются', () async {
      final report = await _load(
        _envelope(const {
          'period': 'weekly',
          'work': {'planned_count': 3, 'completed_count': 2},
        }),
      );

      expect(report.work.plannedCount, 3);
      expect(report.health.history, isEmpty);
      expect(report.family.recentInteraction, isNull);
    });
  });

  group('неверные типы', () {
    // Разбор строгий: строка вместо числа — это сломанный контракт, а не
    // «немного другие данные». В бою такой TypeError заворачивается
    // `ObjectParser` в `ParseError`, сетевым слоем — в `ParseFailure`, и экран
    // показывает ошибку с ретраем вместо выдуманных цифр.
    test('число пришло строкой', () {
      expect(
        () => _load(
          _envelope(const {
            'period': 'weekly',
            'health': {'calories_today': '1450'},
          }),
        ),
        throwsA(isA<TypeError>()),
      );
    });

    test('список пришёл объектом', () {
      expect(
        () => _load(
          _envelope(const {
            'period': 'weekly',
            'family_relationships': {'groups': 'нет'},
          }),
        ),
        throwsA(isA<TypeError>()),
      );
    });
  });
}
