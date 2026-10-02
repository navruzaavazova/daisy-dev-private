import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/repository/tasks_repository.dart';
import 'package:actions/tasks/domain/use_case/delete_task_use_case.dart';
import 'package:actions/tasks/domain/use_case/get_tasks_use_case.dart';
import 'package:actions/tasks/domain/use_case/update_task_use_case.dart';
import 'package:actions/tasks/presentation/bloc/get_tasks_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// Баги 2 и 4: при добавлении задачи список показывал одну и ту же задачу
/// дважды, а отметка «выполнено» убирала только одну копию.
///
/// Причина — склейка страниц без проверки id. Пагинация идёт по смещению:
/// новая задача сдвигает все последующие на позицию, и вторая страница
/// возвращает элемент, уже пришедший в первой.
TaskModel task(int id, {bool completed = false}) => TaskModel(
      id: id,
      title: 'Task $id',
      status: completed ? 'completed' : 'not_completed',
      isVoiceAdded: false,
      createdAt: DateTime(2026, 10, 2),
    );

/// Отдаёт заранее заданные страницы по номеру запрошенной.
class _FakeRepo implements TasksRepository {
  _FakeRepo(this.pages);

  final Map<int, List<TaskModel>> pages;

  @override
  Future<TasksListModel> getTasks(TasksQueryModel query) async {
    final page = int.tryParse(query.page?.toString() ?? '1') ?? 1;
    final results = pages[page] ?? const <TaskModel>[];
    return TasksListModel(count: results.length, results: results);
  }

  @override
  Future<TaskModel> updateTask(PatchTaskParams params) async =>
      task(params.id, completed: params.status == 'completed');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  GetTasksBloc build(Map<int, List<TaskModel>> pages) {
    final repo = _FakeRepo(pages);
    return GetTasksBloc(
      getTasksUseCase: GetTasksUseCase(repository: repo),
      updateTaskUseCase: UpdateTaskUseCase(repository: repo),
      deleteTaskUseCase: DeleteTaskUseCase(repository: repo),
    );
  }

  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 20));

  group('склейка страниц', () {
    test('элемент, пришедший дважды, попадает в список один раз', () async {
      // Вставка новой задачи сдвинула страницу: 3 приезжает повторно.
      final bloc = build({
        1: [task(1), task(2), task(3)],
        2: [task(3), task(4)],
      });

      bloc.add(const FetchTasksEvent(page: 1));
      await settle();
      bloc.add(const FetchTasksEvent(page: 2));
      await settle();

      expect(bloc.state.tasks!.results.map((t) => t.id), [1, 2, 3, 4]);
      await bloc.close();
    });

    test('страница без пересечений добавляется целиком', () async {
      final bloc = build({
        1: [task(1)],
        2: [task(2), task(3)],
      });

      bloc.add(const FetchTasksEvent(page: 1));
      await settle();
      bloc.add(const FetchTasksEvent(page: 2));
      await settle();

      expect(bloc.state.tasks!.results.map((t) => t.id), [1, 2, 3]);
      await bloc.close();
    });

    test('повтор той же страницы ничего не добавляет', () async {
      final bloc = build({
        1: [task(1), task(2)],
        2: [task(1), task(2)],
      });

      bloc.add(const FetchTasksEvent(page: 1));
      await settle();
      bloc.add(const FetchTasksEvent(page: 2));
      await settle();

      expect(bloc.state.tasks!.results.map((t) => t.id), [1, 2]);
      await bloc.close();
    });

    test('первая страница заменяет список, а не дописывается к нему', () async {
      final bloc = build({
        1: [task(1), task(2)],
      });

      bloc.add(const FetchTasksEvent(page: 1));
      await settle();
      bloc.add(const FetchTasksEvent(page: 1));
      await settle();

      expect(bloc.state.tasks!.results.map((t) => t.id), [1, 2]);
      await bloc.close();
    });
  });

  group('отметка «выполнено»', () {
    test('задача помечается выполненной и остаётся в единственном экземпляре',
        () async {
      final bloc = build({
        1: [task(1), task(2)],
        2: [task(2), task(3)],
      });

      bloc.add(const FetchTasksEvent(page: 1));
      await settle();
      bloc.add(const FetchTasksEvent(page: 2));
      await settle();
      bloc.add(const CompleteTaskEvent(2));
      await settle();

      final matches = bloc.state.tasks!.results.where((t) => t.id == 2);
      expect(matches.length, 1, reason: 'дубликат не должен был попасть в список');
      expect(matches.single.isCompleted, isTrue);
      await bloc.close();
    });
  });
}
