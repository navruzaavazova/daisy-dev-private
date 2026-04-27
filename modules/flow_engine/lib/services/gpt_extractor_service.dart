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

class MockGptExtractorService implements GptExtractorService {
  const MockGptExtractorService();

  @override
  Future<String?> subcategory(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return 'family';
  }

  @override
  Future<String?> contact(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return 'Amanda';
  }

  @override
  Future<DateTime?> date(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return DateTime.now().add(const Duration(days: 1));
  }

  @override
  Future<TimeOfDay?> time(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const TimeOfDay(hour: 18, minute: 0);
  }

  @override
  Future<TimeRange?> timeRange(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const TimeRange(
      from: TimeOfDay(hour: 18, minute: 0),
      to: TimeOfDay(hour: 19, minute: 0),
    );
  }

  @override
  Future<String?> location(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return 'coffeeshop Dubai';
  }

  @override
  Future<double?> amount(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return 100.0;
  }

  @override
  Future<String?> priority(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return 'medium';
  }

  @override
  Future<String?> habitName(String t) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return 'Yoga';
  }
}
