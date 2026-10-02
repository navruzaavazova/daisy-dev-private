import 'package:flow_engine/step_registry.dart';
import 'package:flutter_test/flutter_test.dart';

/// Баги 3 и 6: после распознавания голоса кнопка подтверждения пропадала и
/// возвращалась только после того, как пользователь тапнет в текст и выйдет
/// из редактирования.
///
/// `canSubmit` зависит и от привязки шага, и от того, какой шаг хост считает
/// активным. Отметка активного шага была молчаливой, поэтому любой порядок,
/// при котором шаг привязывается раньше отметки, оставлял кнопку скрытой до
/// следующей посторонней перерисовки — тап по полю и был этой перерисовкой.
void main() {
  // `_notify` спрашивает у SchedulerBinding фазу кадра, чтобы не уведомлять
  // посреди build — без инициализации биндинга этот геттер бросает.
  TestWidgetsFlutterBinding.ensureInitialized();

  late StepSubmitController controller;
  late int notifications;

  setUp(() {
    controller = StepSubmitController();
    notifications = 0;
    controller.addListener(() => notifications++);
  });

  tearDown(() => controller.dispose());

  test('привязка раньше отметки активного шага всё равно показывает кнопку', () {
    final owner = Object();
    controller.bind(owner, 'tasks.title', canSubmit: true, onSubmit: () {});
    expect(controller.canSubmit, isFalse, reason: 'активный шаг ещё не задан');

    controller.setActiveStep('tasks.title');

    expect(controller.canSubmit, isTrue);
    expect(notifications, greaterThan(0),
        reason: 'без уведомления панель не узнает, что кнопку пора показать');
  });

  test('смена активного шага уведомляет подписчиков', () {
    controller.setActiveStep('tasks.title');
    final before = notifications;

    controller.setActiveStep('tasks.time');

    expect(notifications, greaterThan(before));
  });

  test('повторная отметка того же шага не будит подписчиков', () {
    controller.setActiveStep('tasks.title');
    final before = notifications;

    controller.setActiveStep('tasks.title');

    expect(notifications, before, reason: 'хост зовёт это каждый build');
  });

  test('кнопка гаснет, когда хост сообщает, что активного шага нет', () {
    final owner = Object();
    controller.setActiveStep('tasks.title');
    controller.bind(owner, 'tasks.title', canSubmit: true, onSubmit: () {});
    expect(controller.canSubmit, isTrue);

    // Любой кадр не-FlowActive, например отправка на сервер.
    controller.setActiveStep(null);

    expect(controller.canSubmit, isFalse);
  });

  test('привязка чужого шага не наследует разрешение предыдущего', () {
    final owner = Object();
    controller.setActiveStep('tasks.title');
    controller.bind(owner, 'tasks.title', canSubmit: true, onSubmit: () {});

    controller.setActiveStep('tasks.time');

    expect(controller.canSubmit, isFalse,
        reason: 'привязка от покинутого шага не должна подтверждать новый');
  });
}
