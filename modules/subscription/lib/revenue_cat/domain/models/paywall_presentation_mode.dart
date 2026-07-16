/// Как показывать пейвол RevenueCat.
enum PaywallPresentationMode {
  /// [RevenueCatUI.presentPaywallIfNeeded] — не показывать, если Pro уже активен.
  ifNeeded,

  /// [RevenueCatUI.presentPaywall] — показать всегда (например, экран «Тарифы»).
  always,
}
