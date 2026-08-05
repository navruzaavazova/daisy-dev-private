import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:subscription/revenue_cat/domain/models/models.dart';

/// ID entitlement-а из дашборда RevenueCat (Project settings -> Entitlements),
/// который открывает Pro-доступ. Должен совпадать с идентификатором в дашборде.
const String kProEntitlementId = 'Daisy AI Pro';

abstract interface class RevenueCatService {
  /// Инициализация SDK. Вызывается один раз при старте приложения.
  /// [appUserId] — id пользователя из нашего бэкенда; null = анонимный юзер.
  Future<void> configure({String? appUserId});

  /// true, если SDK сконфигурирован (ключ был передан и configure прошёл).
  bool get isConfigured;

  /// Активен ли Pro (подписка или триал).
  Future<bool> isProActive();

  /// Полный статус: тир, срок, автопродление, признак сгоревшего триала.
  Future<ProStatus> currentProStatus();

  /// То же, но со сбросом кэша CustomerInfo — сразу после покупки SDK ещё
  /// отдаёт старое значение (особенно в sandbox).
  Future<ProStatus> refreshProStatus();

  /// Офферинги (пейволы) из дашборда RevenueCat.
  Future<Offerings> getOfferings();

  /// Покупка пакета с пейвола.
  Future<CustomerInfo> purchase(Package package);

  /// Восстановление покупок (обязательная кнопка для ревью Apple).
  ///
  /// На нативном пейволе и в Customer Center RevenueCat делает restore сам.
  /// Этот метод — для кастомного UI. Возвращает null, если SDK не сконфигурирован.
  Future<CustomerInfo?> restorePurchases();

  /// Нативный RevenueCat Customer Center: управление подпиской, отмена,
  /// восстановление. Показывается уже-подписчику (Pro).
  Future<void> presentCustomerCenter();

  /// Показать пейвол RevenueCat из дашборда.
  /// [mode.ifNeeded] — не показывать, если entitlement уже активен.
  Future<PaywallFlowResult> presentPaywall({
    PaywallPresentationMode mode = PaywallPresentationMode.ifNeeded,
  });

  /// Обновления статуса подписчика (покупка, продление, отмена).
  Stream<ProStatus> get proStatusUpdates;

  /// Привязать RevenueCat-подписчика к id пользователя нашего бэкенда.
  Future<void> logIn(String appUserId);

  /// Отвязать (при выходе из аккаунта) — SDK создаст анонимного юзера.
  Future<void> logOut();
}

class RevenueCatServiceImpl implements RevenueCatService {
  RevenueCatServiceImpl({required String apiKey}) : _apiKey = apiKey;

  final String _apiKey;
  bool _configured = false;

  final StreamController<ProStatus> _proStatusController = StreamController<ProStatus>.broadcast();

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

    Purchases.addCustomerInfoUpdateListener((info) {
      _logEntitlements(info, source: 'listener');
      _proStatusController.add(_mapStatus(info));
    });
    _configured = true;
  }

  @override
  Future<bool> isProActive() async => (await currentProStatus()).isPro;

  @override
  Future<ProStatus> currentProStatus() async {
    if (!_configured) return ProStatus.free;
    final info = await Purchases.getCustomerInfo();
    _logEntitlements(info, source: 'current');
    return _mapStatus(info);
  }

  @override
  Future<ProStatus> refreshProStatus() async {
    if (!_configured) return ProStatus.free;
    // Сразу после покупки закэшированный CustomerInfo ещё старый — в sandbox
    // это и есть причина «оплатил, а статус Free».
    await Purchases.invalidateCustomerInfoCache();
    final info = await Purchases.getCustomerInfo();
    _logEntitlements(info, source: 'refresh');
    return _mapStatus(info);
  }

  ProStatus _mapStatus(CustomerInfo info) {
    final active = info.entitlements.active[kProEntitlementId];
    if (active != null) {
      return ProStatus(
        tier: active.periodType == PeriodType.trial ? PlanTier.trial : PlanTier.pro,
        expiresAt: _parseDate(active.expirationDate),
        willRenew: active.willRenew,
        // Списание не прошло: доступ ещё живой (grace period), но без правки
        // способа оплаты подписка оборвётся.
        billingIssue: active.billingIssueDetectedAt != null,
      );
    }

    // Истёкшие entitlement-ы остаются в `all` — только оттуда и можно узнать,
    // что триал был и сгорел, а не «пользователь никогда не платил».
    final past = info.entitlements.all[kProEntitlementId];
    return ProStatus(
      trialExpired: past != null && past.periodType == PeriodType.trial,
      // Запись в `all` без активности = доступ был и кончился, неважно чем он
      // был — триалом или оплаченной подпиской.
      hadAccess: past != null,
      expiresAt: _parseDate(past?.expirationDate),
    );
  }

  DateTime? _parseDate(String? raw) {
    if (raw == null) return null;
    return DateTime.tryParse(raw)?.toLocal();
  }

  /// Единственный способ сверить [kProEntitlementId] с дашбордом: в репозитории
  /// эта константа больше нигде не встречается. Если подписка активна, а ключ
  /// другой — статус навсегда останется Free, и об этом кричит MISMATCH.
  void _logEntitlements(CustomerInfo info, {required String source}) {
    if (!kDebugMode) return;

    final active = info.entitlements.active;
    final pro = active[kProEntitlementId];
    debugPrint(
      '[RevenueCat/$source] expecting="$kProEntitlementId" '
      'active=${active.keys.toList()} all=${info.entitlements.all.keys.toList()} '
      'periodType=${pro?.periodType} expirationDate=${pro?.expirationDate} '
      'willRenew=${pro?.willRenew} appUserId=${info.originalAppUserId}',
    );

    if (active.isNotEmpty && !active.containsKey(kProEntitlementId)) {
      debugPrint(
        '[RevenueCat] MISMATCH: подписка активна, но id entitlement-а не совпадает '
        'с kProEntitlementId — проверь дашборд (Project settings -> Entitlements).',
      );
    }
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
  Future<CustomerInfo?> restorePurchases() async {
    if (!_configured) return null;
    return Purchases.restorePurchases();
  }

  @override
  Future<void> presentCustomerCenter() async {
    await _ensureConfigured();
    if (!_configured) return;
    await RevenueCatUI.presentCustomerCenter();
  }

  @override
  Future<PaywallFlowResult> presentPaywall({
    PaywallPresentationMode mode = PaywallPresentationMode.ifNeeded,
  }) async {
    await _ensureConfigured();

    if (!_configured) {
      debugPrint(
        '[RevenueCat/paywall] SDK не сконфигурирован, пейвол не показан. '
        'apiKeyEmpty=${_apiKey.isEmpty} — если true, сборка идёт без '
        '--dart-define-from-file=secrets.json.',
      );
      return PaywallFlowResult.notPresented;
    }

    await _logOfferings();

    final PaywallResult result;
    switch (mode) {
      case PaywallPresentationMode.ifNeeded:
        result = await RevenueCatUI.presentPaywallIfNeeded(kProEntitlementId);
      case PaywallPresentationMode.always:
        result = await RevenueCatUI.presentPaywall();
    }

    debugPrint('[RevenueCat/paywall] mode=${mode.name} result=$result');

    return _mapPaywallResult(result);
  }

  /// Поднять SDK, если этого ещё не сделал блок.
  ///
  /// Штатно [configure] вызывается по сигналу сессии — после загрузки профиля.
  /// Но пейвол могут открыть раньше (или профиль не загрузился вовсе), и тогда
  /// без этой страховки экран молча не покажется. Анонимной конфигурации
  /// достаточно: когда id пользователя придёт, блок сделает [logIn].
  Future<void> _ensureConfigured() async {
    if (_configured || _apiKey.isEmpty) return;

    debugPrint('[RevenueCat/paywall] SDK ещё не поднят — конфигурируем на месте.');
    await configure();
  }

  /// Пейвол берётся из current offering: нет офферинга, продуктов в нём или
  /// привязанного к нему пейвола — SDK молча вернёт notPresented.
  Future<void> _logOfferings() async {
    if (!kDebugMode) return;

    try {
      final offerings = await Purchases.getOfferings();
      final current = offerings.current;
      debugPrint(
        '[RevenueCat/paywall] current=${current?.identifier} '
        'packages=${current?.availablePackages.length ?? 0} '
        'allOfferings=${offerings.all.keys.toList()}',
      );
      if (current == null || current.availablePackages.isEmpty) {
        debugPrint(
          '[RevenueCat] Нет current offering или в нём нет доступных продуктов — '
          'пейвол показать нечем. Проверь Offerings в дашборде и статус продуктов '
          'в App Store Connect.',
        );
      }
    } catch (e) {
      debugPrint('[RevenueCat] getOfferings упал: $e');
    }
  }

  PaywallFlowResult _mapPaywallResult(PaywallResult result) => switch (result) {
        PaywallResult.purchased => PaywallFlowResult.purchased,
        PaywallResult.restored => PaywallFlowResult.restored,
        PaywallResult.cancelled => PaywallFlowResult.cancelled,
        PaywallResult.notPresented => PaywallFlowResult.notPresented,
        PaywallResult.error => PaywallFlowResult.error,
      };

  @override
  Stream<ProStatus> get proStatusUpdates => _proStatusController.stream;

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
