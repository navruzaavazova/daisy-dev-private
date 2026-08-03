part of 'revenue_cat_bloc.dart';

@immutable
abstract class RevenueCatEvent {
  const RevenueCatEvent();
}

/// Внутренний: сменился текущий пользователь (id после логина, null — логаут).
class _UserSessionChanged extends RevenueCatEvent {
  const _UserSessionChanged({required this.userId});

  final int? userId;
}

/// Внутренний: пришло обновление статуса подписчика от SDK.
class _ProStatusChanged extends RevenueCatEvent {
  const _ProStatusChanged({required this.plan});

  final ProStatus plan;
}

/// Публичный: перепроверить статус. Дёргается после нативных экранов
/// RevenueCat (пейвол, Customer Center) — они меняют подписку, а пуш
/// CustomerInfo в sandbox приходит с задержкой либо не приходит вовсе.
class RevenueCatRefreshRequested extends RevenueCatEvent {
  const RevenueCatRefreshRequested();
}
