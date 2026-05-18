import 'task_detail_status.dart';

class TaskDetailState {
  final TaskDetailStatus status;
  final String text;

  TaskDetailState({
    required this.status,
    required this.text,
  });

  TaskDetailState copyWith({
    TaskDetailStatus? status,
    String? text,
  }) {
    return TaskDetailState(
      status: status ?? this.status,
      text: text ?? this.text,
    );
  }
}
