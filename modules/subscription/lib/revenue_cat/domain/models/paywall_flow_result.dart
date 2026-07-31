/// Результат показа RevenueCat Paywall в терминах домена приложения.
enum PaywallFlowResult {
  /// Пользователь успешно оформил подписку или триал.
  purchased,

  /// Пользователь восстановил покупку.
  restored,

  /// Пользователь закрыл пейвол без покупки.
  cancelled,

  /// Пейвол не показан: entitlement уже активен или SDK не сконфигурирован.
  notPresented,

  /// Ошибка при покупке или восстановлении.
  error,
}

extension PaywallFlowResultX on PaywallFlowResult {
  bool get isSuccessfulPurchase =>
      this == PaywallFlowResult.purchased ||
      this == PaywallFlowResult.restored;
}
