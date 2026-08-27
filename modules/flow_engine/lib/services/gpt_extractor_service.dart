import 'dart:async';

import 'package:flow_engine/time_range.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:network/network.dart';

export 'package:flow_engine/time_range.dart';

abstract class GptExtractorService {
  Future<String?> subcategory(String transcript);
  Future<String?> contact(String transcript);
  Future<DateTime?> date(String transcript);
  Future<TimeOfDay?> time(String transcript);
  Future<TimeRange?> timeRange(String transcript);
  Future<String?> location(String transcript);
  Future<double?> amount(String transcript);
  Future<String?> priority(String transcript);
  Future<String?> habitName(String transcript);
}

class GptExtractors {
  GptExtractors._();

  // Defaults to a null stub: there is no real per-step voice parser yet, so
  // structured steps (date/time/amount/…) return null and the user picks them.
  // A future real implementation is installed via [use]; a fabricating mock is
  // deliberately NOT provided — canned values silently mis-set spoken fields.
  static GptExtractorService _instance = const _StubGptExtractorService();

  static void use(GptExtractorService service) => _instance = service;

  // Broadcast, статический и никогда не закрывается — как и [_instance]:
  // фасад живёт всё приложение, а слушатели (шаги, экран) приходят и уходят.
  static final StreamController<RateLimitFailure> _rateLimits = StreamController<RateLimitFailure>.broadcast();

  /// Бэк отказал по лимиту во время разбора шага.
  ///
  /// Экстракторы по контракту не бросают: любая неудача — это null, и шаг
  /// остаётся на ручном вводе. Для исчерпанной квоты такого мало — молчаливый
  /// null неотличим от «не разобрала», и пользователь будет жать микрофон в
  /// пустоту. Поэтому отказ уходит отдельным сигналом, а хост-экран решает,
  /// что показать.
  static Stream<RateLimitFailure> get rateLimits => _rateLimits.stream;

  /// Вызывается реализацией [GptExtractorService], поймавшей 429.
  static void reportRateLimit(RateLimitFailure failure) => _rateLimits.add(failure);

  static Future<String?> subcategory(String t) => _instance.subcategory(t);
  static Future<String?> contact(String t) => _instance.contact(t);
  static Future<DateTime?> date(String t) => _instance.date(t);
  static Future<TimeOfDay?> time(String t) => _instance.time(t);
  static Future<TimeRange?> timeRange(String t) => _instance.timeRange(t);
  static Future<String?> location(String t) => _instance.location(t);
  static Future<double?> amount(String t) => _instance.amount(t);
  static Future<String?> priority(String t) => _instance.priority(t);
  static Future<String?> habitName(String t) => _instance.habitName(t);
}

class _StubGptExtractorService implements GptExtractorService {
  const _StubGptExtractorService();

  @override
  Future<String?> subcategory(String t) async => null;
  @override
  Future<String?> contact(String t) async => null;
  @override
  Future<DateTime?> date(String t) async => null;
  @override
  Future<TimeOfDay?> time(String t) async => null;
  @override
  Future<TimeRange?> timeRange(String t) async => null;
  @override
  Future<String?> location(String t) async => null;
  @override
  Future<double?> amount(String t) async => null;
  @override
  Future<String?> priority(String t) async => null;
  @override
  Future<String?> habitName(String t) async => null;
}
