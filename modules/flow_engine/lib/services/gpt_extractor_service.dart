import 'package:flow_engine/time_range.dart';
import 'package:flutter/material.dart' show TimeOfDay;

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
