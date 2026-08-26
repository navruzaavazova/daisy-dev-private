import 'package:actions/tasks/data/dto/response/task_dto.dart';
import 'package:actions/tasks/data/mappers/task_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

/// The seam that lets the domain read a real `dueDate` while the backend still
/// has no such column. Everything downstream is written against the entity;
/// only these two lines know the fallback exists.
TaskDto _dto({DateTime? start, DateTime? end}) => TaskDto(
      id: 1,
      title: 'Thing',
      status: 'not_completed',
      isVoiceAdded: false,
      createdAt: DateTime(2026, 8, 13),
      startTime: start,
      endTime: end,
    );

void main() {
  group('dueDate is derived from endTime, in the mapper', () {
    test('a timed task is due when it ends', () {
      final task = _dto(
        start: DateTime(2026, 8, 13, 9),
        end: DateTime(2026, 8, 13, 10),
      ).toEntity();

      expect(task.dueDate, DateTime(2026, 8, 13, 10));
    });

    test('a task with no end has no due date, rather than a fabricated one',
        () {
      expect(_dto(start: DateTime(2026, 8, 13, 9)).toEntity().dueDate, isNull);
    });
  });

  group('all-day detection', () {
    test('the whole-day span the task flow writes is flagged', () {
      // TaskFlowSubmitter stores an undated task as UTC midnight → 23:59:59.
      final task = _dto(
        start: DateTime.utc(2026, 8, 13),
        end: DateTime.utc(2026, 8, 13, 23, 59, 59),
      ).toEntity();

      expect(task.isAllDay, isTrue);
    });

    test('an ordinary appointment is not all-day', () {
      final task = _dto(
        start: DateTime(2026, 8, 13, 9),
        end: DateTime(2026, 8, 13, 17),
      ).toEntity();

      expect(task.isAllDay, isFalse);
    });

    test('detection survives a timezone shift, because it reads the span', () {
      // The same row read in a non-UTC zone: the endpoints move, the span
      // does not. Checking the hour of either endpoint would break here.
      final task = _dto(
        start: DateTime.utc(2026, 8, 13).toLocal(),
        end: DateTime.utc(2026, 8, 13, 23, 59, 59).toLocal(),
      ).toEntity();

      expect(task.isAllDay, isTrue);
    });

    test('a task missing either end is not all-day', () {
      expect(_dto(end: DateTime(2026, 8, 13, 17)).toEntity().isAllDay, isFalse);
      expect(_dto().toEntity().isAllDay, isFalse);
    });
  });
}
