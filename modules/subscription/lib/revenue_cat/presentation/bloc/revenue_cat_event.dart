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
  const _ProStatusChanged({required this.isPro});

  final bool isPro;
}
