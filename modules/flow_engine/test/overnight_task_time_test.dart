import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flow_engine/time_range.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';

/// Ночная задача (22:50 → 07:20) отклонялась валидацией шага времени.
/// Проверка была `end > start` и не отличала переход через полночь от
/// ошибочного ввода.
TimeOfDay t(int h, int m) => TimeOfDay(hour: h, minute: m);

void main() {
  group('шаг времени в задачах', () {
    const def = TaskFlowDefinition();
    const step = TaskTimeStep();
    final data = TaskData(dueDate: DateTime(2026, 9, 8));

    test('ночная задача принимается', () {
      final error = def.validate(step, data, TimeRange(from: t(22, 50), to: t(7, 20)));
      expect(error, isNull);
    });

    test('обычная дневная задача принимается', () {
      final error = def.validate(step, data, TimeRange(from: t(9, 0), to: t(18, 0)));
      expect(error, isNull);
    });

    test('нулевая длительность по-прежнему отклоняется', () {
      final error = def.validate(step, data, TimeRange(from: t(9, 0), to: t(9, 0)));
      expect(error, isNotNull);
    });
  });

  group('шаг времени в отдыхе', () {
    const def = RelaxFlowDefinition();
    const step = TimeRangeStep();
    const data = RelaxData();

    test('ночная сессия принимается — сабмиттер это умел и раньше', () {
      final error = def.validate(step, data, TimeRange(from: t(23, 30), to: t(6, 0)));
      expect(error, isNull);
    });

    test('нулевая длительность отклоняется', () {
      final error = def.validate(step, data, TimeRange(from: t(23, 30), to: t(23, 30)));
      expect(error, isNotNull);
    });
  });
}
