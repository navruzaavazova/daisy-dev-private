import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:subscription/revenue_cat/domain/models/models.dart';

/// ID entitlement-а из дашборда RevenueCat (Project settings -> Entitlements),
/// который открывает Pro-доступ. Должен совпадать с идентификатором в дашборде.
const String kProEntitlementId = 'daisy_subscription_ios';

abstract interface class RevenueCatService {
  /// Инициализация SDK. Вызывается один раз при старте приложения.
  /// [appUserId] — id пользователя из нашего бэкенда; null = анонимный юзер.
  Future<void> configure({String? appUserId});

  /// true, если SDK сконфигурирован (ключ был передан и configure прошёл).
  bool get isConfigured;

  /// Активен ли Pro (подписка или триал).
  Future<bool> isProActive();

  /// Офферинги (пейволы) из дашборда RevenueCat.
  Future<Offerings> getOfferings();

  /// Покупка пакета с пейвола.
  Future<CustomerInfo> purchase(Package package);

  /// Восстановление покупок (обязательная кнопка для ревью Apple).
  Future<CustomerInfo> restorePurchases();

  /// Нативный RevenueCat Customer Center: управление подпиской, отмена,
  /// восстановление. Показывается уже-подписчику (Pro).
  Future<void> presentCustomerCenter();

  /// Показать пейвол RevenueCat из дашборда.
  /// [mode.ifNeeded] — не показывать, если entitlement уже активен.
  Future<PaywallFlowResult> presentPaywall({
    PaywallPresentationMode mode = PaywallPresentationMode.ifNeeded,
  });

  /// Обновления статуса подписчика (покупка, продление, отмена).
  Stream<CustomerInfo> get customerInfoUpdates;

  /// Привязать RevenueCat-подписчика к id пользователя нашего бэкенда.
  Future<void> logIn(String appUserId);

  /// Отвязать (при выходе из аккаунта) — SDK создаст анонимного юзера.
  Future<void> logOut();
}

class RevenueCatServiceImpl implements RevenueCatService {
  RevenueCatServiceImpl({required String apiKey}) : _apiKey = apiKey;

  final String _apiKey;
  bool _configured = false;

  final StreamController<CustomerInfo> _customerInfoController = StreamController<CustomerInfo>.broadcast();

  @override
  bool get isConfigured => _configured;

  @override
  Future<void> configure({String? appUserId}) async {
    if (_configured) return;
    if (_apiKey.isEmpty) {
      // Без ключа приложение должно запускаться (например, у разработчика
      // без secrets.json) — просто оставляем сервис в выключенном состоянии.
      debugPrint(
        '[RevenueCat] API key is empty, SDK not configured. '
        'Pass REVENUECAT_IOS_API_KEY via --dart-define-from-file=secrets.json.',
      );
      return;
    }

    await Purchases.setLogLevel(kDebugMode ? LogLevel.debug : LogLevel.info);

    final configuration = PurchasesConfiguration(_apiKey)..appUserID = appUserId;
    await Purchases.configure(configuration);

    Purchases.addCustomerInfoUpdateListener(_customerInfoController.add);
    _configured = true;
  }

  @override
  Future<bool> isProActive() async {
    if (!_configured) return false;
    final info = await Purchases.getCustomerInfo();
    return info.entitlements.active.containsKey(kProEntitlementId);
  }

  @override
  Future<Offerings> getOfferings() => Purchases.getOfferings();

  @override
  Future<CustomerInfo> purchase(Package package) async {
    final result = await Purchases.purchase(
      PurchaseParams.package(package),
    );
    return result.customerInfo;
  }

  @override
  Future<CustomerInfo> restorePurchases() => Purchases.restorePurchases();

  @override
  Future<void> presentCustomerCenter() async {
    if (!_configured) return;
    await RevenueCatUI.presentCustomerCenter();
  }

  @override
  Future<PaywallFlowResult> presentPaywall({
    PaywallPresentationMode mode = PaywallPresentationMode.ifNeeded,
  }) async {
    if (!_configured) return PaywallFlowResult.notPresented;

    final PaywallResult result;
    switch (mode) {
      case PaywallPresentationMode.ifNeeded:
        result = await RevenueCatUI.presentPaywallIfNeeded(kProEntitlementId);
      case PaywallPresentationMode.always:
        result = await RevenueCatUI.presentPaywall();
    }

    return _mapPaywallResult(result);
  }

  PaywallFlowResult _mapPaywallResult(PaywallResult result) => switch (result) {
        PaywallResult.purchased => PaywallFlowResult.purchased,
        PaywallResult.restored => PaywallFlowResult.restored,
        PaywallResult.cancelled => PaywallFlowResult.cancelled,
        PaywallResult.notPresented => PaywallFlowResult.notPresented,
        PaywallResult.error => PaywallFlowResult.error,
      };

  @override
  Stream<CustomerInfo> get customerInfoUpdates => _customerInfoController.stream;

  @override
  Future<void> logIn(String appUserId) async {
    if (!_configured) return;
    await Purchases.logIn(appUserId);
  }

  @override
  Future<void> logOut() async {
    if (!_configured) return;
    await Purchases.logOut();
  }
}
