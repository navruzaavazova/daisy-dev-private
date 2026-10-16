# Задача: модуль `geofence_demo` в DAISY (скрытое демо геозон)

Ветка в `daisy_ai`: `tech/geo-demo` (HEAD `c4b0d667`, рабочее дерево чистое). Источник: `/Users/navruza/Documents/DAISY-AI/geofence_demo` (HEAD `85b231a`), он заморожен и не меняется.

> Важно про сам файл спеки. В `daisy_ai/.gitignore:60` игнорируется весь `docs/`. Файл `docs/tasks/geofence-module.md` останется только локально и в git не попадёт. Если спека должна быть в репозитории, нужен `git add -f` или другой путь.

---

## 1. Кратко, решения, out-of-scope

### 1.1 Что делаем
1. Переносим демо (зоны, маршруты, журнал, фоновые уведомления) в отдельный melos-пакет `modules/geofence_demo`. Внутри остаются ChangeNotifier-контроллеры.
2. В Account options добавляем кнопку «Geofence demo». Она ведёт на экран `GeofenceScreen` через auto_route.
3. Кнопка, маршрут и фоновый callback закрыты compile-time флагом `--dart-define=GEOFENCE_DEMO=true`. Без флага кнопки нет, маршрут не зарегистрирован, разрешения не запрашиваются. Геофенсы не создаются, а callback сразу выходит.
4. Android собирается и работает в debug-сборке с флагом. Сборка iOS не ломается.

### 1.2 Решения

| Решение | Обоснование |
|---|---|
| Пакет называется `geofence_demo`, папка `modules/geofence_demo` | Импорты в 31 тестовом файле (`package:geofence_demo/...`) остаются без изменений. Имя в snake_case, как `work_study`. Суффикс `_demo` прямо говорит, что это скрытая фича |
| Внутренняя структура `lib/core/**` и `lib/features/geofence/**` копируется 1:1, без перекладки в `lib/<feature>/{data,domain,presentation,di}` | Перенос механический: относительные импорты и тесты не трогаем, риск регрессий минимальный. Для изолированного демо это отступление от конвенций допустимо |
| Модуль объявляет `sdk: ">=3.9.0 <4.0.0"`, а не `">=3.6.0"`, как остальные модули | В источнике есть wildcard-параметры `(_, _)` (Dart 3.7+). На языке 3.6 они дают ошибку дубликата имени. Dart в Flutter 3.35 — это 3.9.0, его и берём нижней границей |
| `native_geofence: 1.2.1` вместо 1.3.1 | С 1.2.2 у пакета `meta: ^1.17.0`, а Flutter 3.35 жёстко пинит `meta: 1.16.0` (`packages/flutter/pubspec.yaml`, `flutter_test/pubspec.yaml`). `pub get` модуля не решится: root-override `meta: 1.16.0` на пакеты под melos не действует (см. комментарий в `tool/melos_pre_bootstrap.sh`). В 1.2.1 ограничения на meta нет. По changelog в 1.2.2–1.3.1 только апгрейд зависимостей, SPM и AGP 9, Dart API не менялся |
| ChangeNotifier и конструкторы с дефолтами (`GeofenceRepository()`, `SharedPreferencesAsync()` и т.д.) оставляем. DI-модуль в get_it **не** заводим | Если регистрировать в `CoreDiModule`, код выполнится при старте прода, а это запрещено. Скоуп `DiScopeWidget` в обёртке ничего не даёт: контроллеры сами собирают свои зависимости. Тестовые швы (фабрики в `GeofenceScreen`) уже есть |
| Строки демо остаются хардкодом на русском. Подпись кнопки в account тоже хардкод, на английском | Скрытое демо. Тесты (362) проверяют русские тексты. Перевод на l10n — это arb, генерация и регистрация в `app_localizations.dart` ради debug-фичи. Прецедент уже есть: хардкод `'Soon'` в `AccountButton` и snackbar в `AccountOptionsScreen` |
| Флаг лежит в `common_base`: `FeatureFlags.geofenceDemo` | Один источник правды для account (кнопка), navigation (маршрут) и geofence_demo (guard в callback). Фичи не импортируют друг друга, как требует `.cursor/skills/flutter-melos-clean-architecture` |
| Маршрут регистрируется только под флагом: `if (FeatureFlags.geofenceDemo)` в `AppRouter.routes` | В проде путь `/geofenceDemo` не откроется даже через deeplink. Ветка с `const false` вырезается AOT, и `GeofenceScreen` с зависимостями может уйти tree-shaking'ом. Сгенерированный класс маршрута существует всегда, это безвредно |
| Инициализация ленивая: только в `GeofenceScreen.initState` (`_zones.init()` запрашивает разрешения) | При старте приложения geofence-код не выполняется ничем |
| Свой `NotificationService` модуля сохраняем, `PushNotificationService` из DAISY **не** переиспользуем | Уведомления показываются только из фонового isolate native_geofence. Там нет DI, Firebase и `PushNotificationService` (он завязан на `FirebaseMessaging.instance`, remote data source, `LocalStorage`). Обоснование и правки в §4.1 |
| Android: всё «опасное» (background location, receivers, boot) кладём в manifest source set'ов `debug` и `profile`, а не в `main` | В release-манифесте нет `ACCESS_BACKGROUND_LOCATION`, значит, Play Console не потребует декларацию фоновой геолокации (§4.3) |
| Тайлы OSM: `userAgentPackageName: 'aidaisy.ai'` | Это applicationId DAISY (`android/app/build.gradle.kts`) |

### 1.3 Out of scope
- Переписывание на BLoC/freezed, перевод на l10n, приведение к слоям DAISY.
- Прогон тестов модулей в CI: `ci.yml` гоняет только root `flutter test`. Отдельный melos-скрипт `test` не добавляем.
- Публикация в Play Console, product flavors.
- Атрибуция OSM на карте (в демо её нет, переносим как есть).
- **Подготовка iOS (следующая задача).** Сюда уходит всё ниже:
  1. `Info.plist`: `NSLocationWhenInUseUsageDescription`, `NSLocationAlwaysAndWhenInUseUsageDescription`, `UIBackgroundModes += location`.
  2. `Podfile` `post_install`: `GCC_PREPROCESSOR_DEFINITIONS` для permission_handler (`PERMISSION_LOCATION=1`, `PERMISSION_NOTIFICATIONS=1`). Сейчас макросов нет совсем. До этой правки `Permission.locationWhenInUse` на iOS вернёт denied: баннер покажется, краша не будет.
  3. `AppDelegate.swift`: `NativeGeofencePlugin.setPluginRegistrantCallback`, `FlutterLocalNotificationsPlugin.setPluginRegistrantCallback`.
  4. Делегат `UNUserNotificationCenter`. Нужно проверить, не перехватит ли FLN из headless-engine делегат у firebase_messaging (swizzling): иначе сломается foreground-презентация FCM.
  5. Двухшаговый поток «When in use → Always».
  6. **Блокер для TestFlight.** geolocator_apple и native_geofence ссылаются на CoreLocation. Без purpose strings App Store Connect отклонит загрузку (ITMS-90683). Нельзя создавать ветку `release/**` из `tech/geo-demo` (это запускает `ios-testflight.yml`), пока iOS-задача не сделана.
  7. Как прокинуть флаг в TestFlight (`secrets.json`/`DART_DEFINES_B64` или аргумент `scripts/build_ipa.sh`). Такой билд нельзя продвигать в App Store.
  8. Проверить callback handles при `--obfuscate`, а также SPM и CocoaPods: у native_geofence 1.2.1 есть только podspec.

---

## 2. Матрица совместимости (по grep источника и pubspec в `~/.pub-cache`)

| Фича / зависимость | Проблема на Flutter 3.35 / Dart 3.9 | Решение |
|---|---|---|
| **Private named parameters** `this._x` в именованных параметрах. 5 мест: `data/route_repository.dart:15` (`this._now`), `data/geofence_repository.dart:44` (`this._now`), `presentation/route_controller.dart:24-27` (`required this._zones`, `required this._logEntries`, `this._inputs`, `this._now`), `presentation/event_log_controller.dart:19` (`this._registerPort`) | Фича новее 3.9, не компилируется | Обычный именованный параметр плюс инициализатор. Внешние имена (`zones`, `logEntries`, `inputs`, `now`, `registerPort`) не меняются, вызовы в коде и тестах остаются как есть. Пример ниже |
| Wildcard-переменные `(_, _)`, `(_, _, _)`: `widgets/event_log_view.dart:51`, `test/.../route_create_dialog_test.dart:111,155` | Dart 3.7+. На языке 3.6 это ошибка | `environment.sdk: ">=3.9.0 <4.0.0"` в pubspec модуля. Код не трогаем |
| Dot shorthands (`.center`) | grep не нашёл ни одного (однострочный и многострочный поиск) | — |
| Null-aware elements (`[?x]`) | Не найдено (это Dart 3.8, всё равно поддерживается) | — |
| `sealed`/`final class`, switch expressions, if-case в коллекциях, records | Dart 3.0+ | OK |
| Tall-стиль форматтера | Косметика | В конце `fvm dart format -l 120 modules/geofence_demo` (как скрипт `melos format`) |
| `flutter_local_notifications` ^22.3.1 → **20.1.0** (melos pin) | Код использует `initialize(settings:)`, `show(id:, title:, body:, notificationDetails:)`. Именованными они стали в 20.0.0, сигнатуры в 20.1.0 и 22.3.1 совпадают (сверено в pub-cache). `InterruptionLevel.active`, `presentBanner`, `request*Permission` есть в 20.1.0. API из 21–22 (`openAppNotificationSettings`, `dismissIsolate`, web) не используются | Пин `20.1.0`. `timezone ^0.10` добавит pre-bootstrap hook (он проходит по всем `modules/*/`) |
| `native_geofence` 1.3.1 → **1.2.1** | 1.3.1 тянет `meta ^1.17.0`, а Flutter 3.35 пинит `meta 1.16.0`: конфликт | Пин `1.2.1`. Проверка: после bootstrap `diff -r ~/.pub-cache/hosted/pub.dev/native_geofence-{1.2.1,1.3.1}/lib` и компиляция `geofence_repository_test`/`geofence_callback_test` (они используют `ActiveGeofence`, `GeofenceCallbackParams`, `Location`, `NativeGeofenceException`, `NativeGeofenceErrorCode`, `AndroidGeofenceSettings`, `IosGeofenceSettings`). Запасной вариант, только если 1.2.1 не соберётся под AGP 8.9.1 / Kotlin 2.3.21 из `android/settings.gradle.kts`: 1.3.1 плюс инъекция `meta: 1.16.0` в `tool/melos_pre_bootstrap.sh` по образцу `timezone` |
| `flutter_map` 8.3.2 | sdk >=3.6, flutter >=3.27. Транзитивные http ^1.5 (в DAISY 1.6.0), uuid ^4.5.1 (4.5.3), path_provider ^2.1.5 (2.1.5), collection ^1.18 (1.19.1), dart_polylabel2 (sdk >=3.6), proj4dart 3.0.0 | OK, пин `8.3.2` |
| `geolocator` 14.1.1 | sdk ^3.5, geolocator_android ^5.1.0 (sdk ^3.5). Плагин вмерживает в манифест `GeolocatorLocationService` с `foregroundServiceType="location"`, это будет и в проде (без permission FOREGROUND_SERVICE_LOCATION) | OK, пин `14.1.1`. Факт фиксируем, в коде ничего не делаем |
| `latlong2` 0.10.1 | sdk >=3.0, intl any | OK |
| `intl` ^0.20.3 → 0.20.2 | Используется только `DateFormat('dd.MM HH:mm:ss')` | Пин `0.20.2` |
| `shared_preferences` ^2.5.6 → 2.5.3 | `SharedPreferencesAsync` есть с 2.3.0 (в 2.5.3 есть `lib/src/shared_preferences_async.dart`). На Android Async-бэкенд — DataStore, отдельный от legacy `SharedPreferences`, который использует DAISY `LocalStorageImpl`. Ключи `geofence_*` не пересекаются | Пин `2.5.3` |
| `shared_preferences_platform_interface` (dev) | `in_memory_shared_preferences_async.dart` есть в 2.4.1. В lock DAISY стоит 2.4.2 | `^2.4.1` |
| `permission_handler` 12.0.1 | Та же версия | Пин `12.0.1` |
| `mocktail` ^1.0.5 (dev) | Как в `auth`/`health_sports` | `^1.0.5` |
| `flutter_lints` 6.0.0 → 5.0.0 | melos синхронизирует dev-dep. В 5.0 правил меньше | `5.0.0` |
| Flutter widgets API | `DropdownButtonFormField(initialValue:)` в 3.35 есть (проверено в `material/dropdown.dart:1763`). `Color.withValues`, `Badge`, `OverflowBar`, `FilledButton.tonalIcon` тоже есть | OK. Риск: в widget-тестах (`narrow_layout_test` и др.) могут отличаться метрики Material между 3.47 и 3.35. Если падает из-за layout, а не логики, правим тест с комментарием |

Шаблон правки private named params:
```dart
RouteController({
  RouteRepository? repository,
  required List<GeofenceZone> Function() zones,
  required List<GeofenceLogEntry> Function() logEntries,
  Listenable? inputs,
  DateTime Function() now = DateTime.now,
}) : _repository = repository ?? RouteRepository(),
     _zones = zones,
     _logEntries = logEntries,
     _inputs = inputs,
     _now = now {
  _zoneIds = _currentZoneIds();
  _inputs?.addListener(_onInputsChanged);
}
```
Так же делаем `RouteRepository({..., DateTime Function() now = DateTime.now, ...}) : _now = now, ...`, `GeofenceRepository` и `EventLogController({..., ReceivePort Function() registerPort = registerGeofenceEventsPort}) : _registerPort = registerPort, ...`.

---

## 3. Файлы, структура, публичный API, wiring

### 3.1 Создать: `modules/geofence_demo/`
```
modules/geofence_demo/
├── .gitignore            # копия modules/reports/.gitignore
├── .metadata             # копия modules/reports/.metadata (опционально)
├── README.md             # 5–10 строк: что это, флаг, ссылка на ручной чек-лист
├── analysis_options.yaml # копия modules/reports/analysis_options.yaml + analyzer.exclude: build/**
├── pubspec.yaml
├── lib/
│   ├── geofence_demo.dart              # barrel
│   ├── core/notifications/notification_service.dart
│   ├── core/permissions/permission_service.dart
│   └── features/geofence/{data,domain,presentation}/**   # 1:1 из источника
└── test/
    ├── features/geofence/**            # 31 файл 1:1 из источника
    └── core/notifications/notification_service_test.dart   # новый
```
Копируем `geofence_demo/lib/core`, `geofence_demo/lib/features`, `geofence_demo/test`. **`lib/main.dart` не переносим.** `docs/manual_geofence_testing.md` можно скопировать в `modules/geofence_demo/MANUAL_TESTING.md`, указав, что сборка теперь DAISY (`--dart-define=GEOFENCE_DEMO=true`, debug).

`pubspec.yaml`:
```yaml
name: geofence_demo
description: "Hidden geofence demo (zones, routes, background notifications). Enabled by --dart-define=GEOFENCE_DEMO=true."
version: 0.0.1
publish_to: none

environment:
  sdk: ">=3.9.0 <4.0.0"
  flutter: ">=3.35.0"

dependencies:
  flutter:
    sdk: flutter
  common_base:
    path: ../common_base/
  flutter_local_notifications: 20.1.0
  flutter_map: 8.3.2
  geolocator: 14.1.1
  intl: 0.20.2
  latlong2: 0.10.1
  native_geofence: 1.2.1
  permission_handler: 12.0.1
  shared_preferences: 2.5.3

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: 5.0.0
  mocktail: ^1.0.5
  shared_preferences_platform_interface: ^2.4.1
  notification:
    path: ../notification/   # только для теста уникальности channel id

flutter:
  uses-material-design: true
```

Barrel `lib/geofence_demo.dart`. Наружу отдаём только экран:
```dart
library geofence_demo;

export 'features/geofence/presentation/geofence_screen.dart' show GeofenceScreen;
```

### 3.2 Правки внутри перенесённого кода (кроме §2)
1. `lib/features/geofence/data/geofence_callback.dart`, добавить guard в `onGeofenceEvent`. Функция остаётся top-level, публичной, с `@pragma('vm:entry-point')`. Имя и сигнатуру не меняем: `PluginUtilities.getCallbackHandle` требует top-level/static функцию.
   ```dart
   import 'package:common_base/common_base.dart' show FeatureFlags;
   ...
   @pragma('vm:entry-point')
   Future<void> onGeofenceEvent(GeofenceCallbackParams params) async {
     // Prod build installed over a demo build: zones stay registered in the OS
     // until removed/reboot. Never log or notify without the flag.
     if (!FeatureFlags.geofenceDemo) return;
     ...
   ```
   `handleGeofenceEvent` guard не получает, поэтому тесты не затронуты.
2. `lib/core/notifications/notification_service.dart`:
   - `@visibleForTesting static const channelId = 'geofence_events';` подставить в `AndroidNotificationDetails`.
   - `@visibleForTesting static const androidIcon = 'ic_notification';` подставить в `AndroidInitializationSettings(androidIcon)` и в `AndroidNotificationDetails(icon: androidIcon)`. Ресурс `android/app/src/main/res/drawable*/ic_notification` в DAISY есть. Почему это важно, см. §4.1.
   - Остальное без изменений (init/show и id-логика).
3. `lib/features/geofence/presentation/widgets/geofence_zones_map.dart:86`: `userAgentPackageName: 'aidaisy.ai'`.
4. Относительные импорты внутри `lib/` оставляем: `avoid_relative_lib_imports` их не ловит.

### 3.3 `modules/common_base`
- Создать `lib/constants/feature_flags.dart`:
  ```dart
  /// Compile-time feature flags (`--dart-define`). Default: off (prod).
  abstract final class FeatureFlags {
    /// Hidden geofence demo: Account option, route, background callback.
    /// Debug/internal builds only: `--dart-define=GEOFENCE_DEMO=true`.
    static const bool geofenceDemo = bool.fromEnvironment('GEOFENCE_DEMO');
  }
  ```
- `lib/constants/constants.dart`: `export 'feature_flags.dart';`
- Новый тест `test/constants/feature_flags_test.dart` (§6).

### 3.4 `modules/common_base/modules/navigation`
- `pubspec.yaml`: `geofence_demo: path: ../../../geofence_demo/`.
- `lib/routes_path.dart`: `static const String geofenceDemo = '/geofenceDemo';`.
- Новый `lib/wrappers/geofence_demo_screen_wrapper.dart`:
  ```dart
  import 'package:auto_route/auto_route.dart';
  import 'package:flutter/material.dart';
  import 'package:geofence_demo/geofence_demo.dart';

  /// Hidden demo (FeatureFlags.geofenceDemo). No DI: controllers build their own deps.
  @RoutePage()
  class GeofenceDemoScreenWrapper extends StatelessWidget {
    const GeofenceDemoScreenWrapper({super.key});

    @override
    Widget build(BuildContext context) => const GeofenceScreen();
  }
  ```
  Добавить `export 'geofence_demo_screen_wrapper.dart';` в `lib/wrappers/wrappers.dart`.
- `lib/app_router.dart`: добавить `import 'package:common_base/common_base.dart';`, в конец `routes`:
  ```dart
    // Hidden demo: registered only with --dart-define=GEOFENCE_DEMO=true.
    // CustomRoute: no cupertino edge-swipe fighting the map pan gesture.
    if (FeatureFlags.geofenceDemo)
      CustomRoute(
        page: GeofenceDemoScreenRoute.page,
        path: RoutesPath.geofenceDemo,
      ),
  ```
- `lib/routes/account_options_router_impl.dart`:
  ```dart
  @override
  void navigateToGeofenceDemo(BuildContext context) => context.router.push(const GeofenceDemoScreenRoute());
  ```
- Генерация: `cd modules/common_base/modules/navigation && fvm dart run build_runner build --delete-conflicting-outputs`. В `app_router.gr.dart` должен появиться только `GeofenceDemoScreenRoute`, плюс ожидаемая перенумерация `_iNN`-импортов. Посторонний diff означает расхождение версий генератора: стоп, разбираться.
- Новый тест `test/app_router_test.dart` (§6), в dev_dependencies уже есть `flutter_test`.

### 3.5 `modules/account`
- `lib/account_options/presentation/router/account_options_router.dart`:
  ```dart
  /// Hidden geofence demo (FeatureFlags.geofenceDemo).
  void navigateToGeofenceDemo(BuildContext context);
  ```
  Единственная реализация — `AccountOptionsRouterImpl` (проверено grep).
- Новый `lib/account_options/presentation/widgets/geofence_demo_account_button.dart`, экспорт в `widgets/widgets.dart`:
  ```dart
  class GeofenceDemoAccountButton extends StatelessWidget {
    const GeofenceDemoAccountButton({super.key, required this.onTap});

    final VoidCallback onTap;

    @override
    Widget build(BuildContext context) {
      final color = context.themes.colors;
      // Hidden debug entry (GEOFENCE_DEMO): intentionally not localized.
      return AccountButton(
        onTap: onTap,
        title: 'Geofence demo',
        subtitle: 'Debug: zones, routes, notifications',
        icon: Icon(Icons.my_location, size: 24.w, color: color.bgColors.bgBlack),
      );
    }
  }
  ```
- `lib/account_options/presentation/view/account_options_screen.dart`:
  - конструктор: `this.showGeofenceDemo = FeatureFlags.geofenceDemo`, поле `final bool showGeofenceDemo;` (тестовый шов, дефолт = const-флаг);
  - в `Column.children` между `BlocBuilder<RevenueCatBloc…>` (Subscription) и Log out:
    ```dart
    if (widget.showGeofenceDemo)
      GeofenceDemoAccountButton(
        onTap: () => widget.router.navigateToGeofenceDemo(context),
      ),
    ```
    Именно `if`, а не виджет, который возвращает `SizedBox.shrink`: у `Column` есть `spacing: 10.h`, и пустой элемент добавит лишний отступ в проде.
- `pubspec.yaml` → `dev_dependencies`: `bloc_test: ^10.0.0`, `mocktail: ^1.0.5` (как в `auth`).
- Новый тест `test/account_options/geofence_demo_option_test.dart` (§6).

### 3.6 `modules/notification`
- `lib/push_notifications/data/service/push_notification_service.dart`: вынести литерал `'daisy_push'` (используется дважды) в `static const channelId = 'daisy_push';` у `PushNotificationService`. Больше ничего не меняем.

### 3.7 Корень `daisy_ai`
- `pubspec.yaml` → `dependencies`:
  ```yaml
  geofence_demo:
    path: modules/geofence_demo/
  # Native plugins must be direct deps of the app (see .cursor skill §8).
  native_geofence: 1.2.1
  geolocator: 14.1.1
  ```
- `melos.yaml` → `command.bootstrap.dependencies` (синхронизирует версии в пакетах, где зависимость уже есть):
  ```yaml
  native_geofence: 1.2.1
  geolocator: 14.1.1
  flutter_map: 8.3.2
  latlong2: 0.10.1
  ```
  Корень в `packages` у melos не входит: версии в root pubspec держим вручную, такими же.
- `lib/` корня не трогаем: DI, bootstrap и app.dart без изменений.

---

## 4. Уведомления, разрешения, Android manifest

### 4.1 Сосуществование с модулем `notification`
Факты из кода:
- `PushNotificationService._setupLocalNotifications` вызывается из `DashboardScreen` (UI isolate). Он делает `initialize(settings: AndroidInitializationSettings('ic_notification'), onDidReceiveNotificationResponse: onReceiveBackgroundNotification, onDidReceiveBackgroundNotificationResponse: …)`. Канал `daisy_push`. id = `int.parse(data['id'])` или `Random.secure().nextInt(10)`.
- FLN 20.1.0, Android native `initialize` (`FlutterLocalNotificationsPlugin.java:1702-1721`):
  - пишет `defaultIcon` в **общие для процесса** SharedPreferences;
  - callback-ключи сохраняет **только если** передан background handler.
- Dart-сторона: `_onDidReceiveNotificationResponse` и `setMethodCallHandler` живут в экземпляре плагина **своего engine**.

Решения:

| Риск | Решение |
|---|---|
| Повторный `initialize()` в UI isolate затрёт обработчик тапа DAISY (`onDidReceiveNotificationResponse = null`) | Из UI isolate `NotificationService.init()` **не вызываем** (`main.dart` не переносим). `init()`/`show()` вызываются только в фоновом isolate native_geofence. Это отдельный FlutterEngine со своим экземпляром плагина, в UI engine ничего не перезаписывается. Background-handler не передаём, поэтому `IsolatePreferences` DAISY не трогаются |
| Глобальный `defaultIcon` переписывается на `@mipmap/ic_launcher`: push DAISY без явной иконки сменит small icon | Geofence инициализирует с той же `'ic_notification'` и явно задаёт `icon:` в деталях |
| Конфликт каналов | `geofence_events` ≠ `daisy_push`, это закрепляет тест. В системных настройках будут видны два канала: «Default» и «Геозоны» |
| Коллизия id | Geofence использует 31-битный FNV-1a, DAISY — 0..9 или id с сервера. Вероятность ~10/2³¹, принимаем. Диапазоны не меняем: детерминированные id нужны демо для дедупа |
| Тап по geofence-уведомлению | payload = null. Откроется MainActivity, обработчик DAISY `onReceiveBackgroundNotification` при null payload ничего не делает. Падать не должно (проверка вручную) |
| Фоновый engine регистрирует **все** плагины DAISY (firebase, purchases, health…) | Firebase в фоне не нужен: callback его не использует. Ручная проверка: в logcat нет исключений при срабатывании в убитом состоянии |
| iOS: делегат `UNUserNotificationCenter` и регистрация плагинов в headless engine | Отложено (§1.3, iOS) |

### 4.2 Разрешения
- Запросы только в `PermissionService.requestAll()`. Его вызывает `GeofenceController.init()` из `GeofenceScreen.initState`. Без флага экран недостижим (нет кнопки, нет маршрута), поэтому разрешения в проде не запрашиваются.
- Существующие запросы DAISY (mic в `auth`, voice в `ai_assistant`, FCM permission) не меняются.

### 4.3 Android manifest
Что уже есть в `main` (через `src/main/AndroidManifest.xml` и merge плагинов): `ACCESS_FINE_LOCATION`, `POST_NOTIFICATIONS`, `WAKE_LOCK`, `INTERNET` (из firebase_messaging и FLN). Ресивер native_geofence в манифест плагина **не** вмерживается: его `AndroidManifest.xml` пустой, его объявляет приложение.

**Решение: debug+profile source set.** Тот же блок добавить в `android/app/src/debug/AndroidManifest.xml` (оставив `INTERNET`) и в `android/app/src/profile/AndroidManifest.xml`:
```xml
<!-- GEOFENCE_DEMO (debug/profile only). NOT in src/main: ACCESS_BACKGROUND_LOCATION
     in a release manifest triggers the Play Console background-location declaration. -->
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
<application>
    <receiver
        android:name="com.chunkytofustudios.native_geofence.receivers.NativeGeofenceBroadcastReceiver"
        android:exported="true" />
    <receiver
        android:name="com.chunkytofustudios.native_geofence.receivers.NativeGeofenceRebootBroadcastReceiver"
        android:exported="true">
        <intent-filter>
            <action android:name="android.intent.action.BOOT_COMPLETED" />
        </intent-filter>
    </receiver>
    <service
        android:name="com.chunkytofustudios.native_geofence.NativeGeofenceForegroundService"
        android:exported="true"
        android:permission="android.permission.BIND_JOB_SERVICE" />
</application>
```
Имена классов сверить с README native_geofence **1.2.1** в pub-cache после bootstrap. В 1.3.1 они именно такие.

Обоснование и сравнение вариантов:
- `src/main` с декларацией в Play: декларация нужна для любого трека, включая internal testing. Это лишние ревью ради debug-фичи.
- Product flavor: инвазивно для всего приложения и iOS-схем.
- `tools:node="remove"` в `src/release`: даёт тот же эффект, но запутаннее.

Следствие: release APK с флагом геофенсы не получает (нет ресиверов и background location). Android-демо тестируем в debug или profile. В проде нет ни boot-ресивера, ни background location. Старые зоны после установки прод-сборки поверх демо отваливаются при перезагрузке, а до неё срабатывания глушит guard флага.

**`android/app/proguard-rules.pro` (main, применяется Flutter Gradle plugin к release).** Добавить блок из источника:
```
# native_geofence (+ WorkManager it pulls in). WorkManager's InitializationProvider is merged
# into EVERY build (incl. prod) once the plugin is a dependency; R8 stripping WorkDatabase_Impl
# crashes the app on startup.
-keep class com.chunkytofustudios.native_geofence.** { *; }
-keep class * extends androidx.room.RoomDatabase { <init>(); }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
-keep class androidx.work.** { *; }
# flutter_local_notifications serializes details with Gson.
-keep class com.dexterous.** { *; }
-keepattributes Signature
-keepattributes *Annotation*
```
Эти правила **обязательны и для прода без флага**: в демо release падал на старте именно из-за этого.

Остаточный риск: `geolocator_android` добавляет `GeolocatorLocationService` (foregroundServiceType=location) во все сборки. Permission `FOREGROUND_SERVICE_LOCATION` не объявлен, сервис не стартует. Фиксируем, не правим.

---

## 5. Порядок работ для программиста
Коммиты маленькие, после каждого шага тесты должны запускаться.

1. `git -C daisy_ai status`: ветка `tech/geo-demo`, дерево чистое. Источник не трогать.
2. **Скелет модуля.** Создать `modules/geofence_demo` (pubspec из §3.1, analysis_options, .gitignore, README, barrel). Скопировать `lib/core`, `lib/features`, `test/` без `main.dart`.
3. **Флаг.** `common_base`: `FeatureFlags` и export. Без этого не скомпилируется guard из шага 5.
4. **Совместимость.** Правки private named params (§2, 5 мест).
5. **Правки модуля** из §3.2: guard, `channelId`/`androidIcon`, userAgent.
6. `melos bootstrap` (или `fvm dart run melos bootstrap`). Проверить, что hook дописал `timezone` в `modules/geofence_demo/pubspec_overrides.yaml` и что native_geofence разрешился в 1.2.1.
7. `cd modules/geofence_demo && fvm flutter test`: все 362 зелёные. Затем `fvm flutter analyze` чисто. Падения по layout в widget-тестах разбирать по §2. **Коммит:** «Add geofence_demo module (port from geofence_demo@85b231a)».
8. **notification.** `PushNotificationService.channelId`. Новый тест `notification_service_test.dart` в geofence_demo (+ dev-dep `notification`). Прогнать.
9. **navigation.** pubspec dep, `RoutesPath`, wrapper и export, условный маршрут, `navigateToGeofenceDemo` в impl. Затем build_runner и diff `app_router.gr.dart`. Шаги 9 и 10 идут одним коммитом: интерфейс и impl меняются вместе.
10. **account.** Метод в интерфейсе роутера, `GeofenceDemoAccountButton`, условие в экране, dev-deps, тест.
11. **Корень.** Root pubspec (`geofence_demo`, `native_geofence`, `geolocator`), `melos.yaml` pins. `melos bootstrap`, `fvm flutter pub get` в корне.
12. **Android.** Блоки в debug и profile manifest, proguard-rules.
13. Проверки DoD (§7): тесты, analyze, сборки, merged manifest, ручной прогон.
14. Финальный `fvm dart format -l 120 modules/geofence_demo` отдельным коммитом. После него тесты прогнать ещё раз.

---

## 6. План тестов

**Перенесённые (обязательно все зелёные).** `modules/geofence_demo/test/features/geofence/**`, 31 файл, 362 теста. Без правок, кроме вынужденных layout-фиксов по §2, каждый с комментарием.

**Новые:**
1. `modules/geofence_demo/test/core/notifications/notification_service_test.dart`:
   - `NotificationService.channelId` ≠ `PushNotificationService.channelId` (импорт `package:notification/notification.dart`);
   - `NotificationService.androidIcon == 'ic_notification'` (тот же default icon, что у DAISY).
2. `modules/geofence_demo/test/features/geofence/data/geofence_callback_flag_test.dart`:
   - `SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty()`, затем `await onGeofenceEvent(params(enter, ['home']))` без define;
   - `GeofenceLogStorage().load()` пуст (guard сработал, хранилище не тронуто). Хелперы params как в `geofence_callback_test.dart`.
3. `modules/common_base/test/constants/feature_flags_test.dart`: без define `FeatureFlags.geofenceDemo == false` (прод-дефолт).
4. `modules/common_base/modules/navigation/test/app_router_test.dart`:
   ```dart
   final names = AppRouter().routes.map((r) => r.name);
   expect(names.contains(GeofenceDemoScreenRoute.name), FeatureFlags.geofenceDemo);
   ```
   Гонять дважды: без флага и с `--dart-define=GEOFENCE_DEMO=true`. Если `AppRouter()` не создаётся без binding, добавить `TestWidgetsFlutterBinding.ensureInitialized()`.
5. `modules/account/test/account_options/geofence_demo_option_test.dart`, стиль `reports/test/overview_cards_test.dart`:
   - хост: `ScreenUtilInit(designSize: Size(375, 812))` → `MaterialApp(theme: ThemeData(extensions: [greenThemeExtension]), localizationsDelegates: L10n.localizationsDelegates, supportedLocales: L10n.supportedLocales)` → `MultiBlocProvider` с `MockBloc` для `GetProfileInfoBloc` (state `GetProfileInfoState()`) и `RevenueCatBloc` (state `RevenueCatState()`), плюс `class _MockRouter extends Mock implements AccountOptionsRouter`;
   - кейсы:
     - `showGeofenceDemo: false` → `find.text('Geofence demo')` findsNothing;
     - `true` → findsOneWidget, `scrollUntilVisible` + tap → `verify(() => router.navigateToGeofenceDemo(any())).called(1)` (`registerFallbackValue` для `BuildContext` через `_FakeContext extends Fake implements BuildContext`);
     - без параметра виджет показывается тогда и только тогда, когда `FeatureFlags.geofenceDemo` (гонять в обоих режимах).
   - Fallback, **только если** экран нельзя запампить без DI/роутера: протестировать `GeofenceDemoAccountButton` отдельно (текст + onTap). В тесте явно записать, почему screen-level тест невозможен.

**Как запускать:**
```sh
cd modules/geofence_demo && fvm flutter test && fvm flutter analyze
cd modules/account && fvm flutter test && fvm flutter test --dart-define=GEOFENCE_DEMO=true
cd modules/common_base/modules/navigation && fvm flutter test && fvm flutter test --dart-define=GEOFENCE_DEMO=true
cd modules/common_base && fvm flutter test test/constants
# analyze по всем затронутым пакетам:
for d in modules/geofence_demo modules/account modules/notification modules/common_base modules/common_base/modules/navigation .; do (cd $d && fvm flutter analyze); done
fvm flutter test   # root, как в CI
```
Melos-скрипта `test` нет и не добавляем. CI тесты модулей не гоняет.

---

## 7. Definition of Done
- [ ] `melos bootstrap` проходит без ошибок, `fvm flutter pub get` в корне проходит. native_geofence = 1.2.1, FLN = 20.1.0, meta = 1.16.0 в `pubspec.lock` корня.
- [ ] Тесты geofence_demo: 362 перенесённых и новые, все зелёные. Новые тесты account, navigation (оба режима флага), common_base и notification-uniqueness зелёные. Root `fvm flutter test` зелёный.
- [ ] `fvm flutter analyze` без новых issues во всех затронутых пакетах. Ориентир: в `geofence_demo` 0 issues, в остальных diff issues = 0.
- [ ] `app_router.gr.dart` перегенерирован. Diff содержит только `GeofenceDemoScreenRoute` и перенумерацию импортов.
- [ ] Сборки:
  - `fvm flutter build apk --debug --dart-define-from-file=secrets.json` ✔
  - `fvm flutter build apk --debug --dart-define-from-file=secrets.json --dart-define=GEOFENCE_DEMO=true` ✔
  - `fvm flutter build apk --release --dart-define-from-file=secrets.json` ✔, **устанавливается и стартует** (R8/WorkManager smoke)
  - `fvm flutter build ios --release --no-codesign` ✔ (как `ci.yml` ios-compile; pods ставятся)
- [ ] Merged manifest:
  - `grep ACCESS_BACKGROUND_LOCATION build/app/intermediates/merged_manifests/release/processReleaseManifest/AndroidManifest.xml` ничего не находит;
  - для `debug/processDebugManifest` находит, плюс там есть `NativeGeofenceBroadcastReceiver`.
- [ ] Ручной чек-лист, Android-устройство, debug:
  1. Без флага: в Profile нет кнопки «Geofence demo». При запуске и навигации не появляются диалоги геолокации.
  2. С флагом: кнопка между Subscription и Log out. Тап открывает экран, только тогда появляются запросы разрешений. Назад работает, карта панорамируется, тайлы грузятся.
  3. Сценарии 1–7 из `geofence_demo/docs/manual_geofence_testing.md`: открыто, свёрнуто, экран заблокирован, процесс убит, перезагрузка, удаление зоны. Плюс один маршрут A→B с уведомлением о прохождении.
  4. Системные настройки уведомлений DAISY: два канала, «Default» и «Геозоны». Иконка geofence-уведомления — `ic_notification`.
  5. FCM-push в foreground после срабатывания геозоны: иконка и тап как раньше.
  6. Тап по geofence-уведомлению из убитого состояния: DAISY открывается без краша.
  7. logcat при срабатывании в убитом состоянии: нет исключений от плагинов в фоновом engine.
  8. Поставить debug-сборку **без** флага поверх сборки с зонами и пересечь границу: уведомлений нет, guard сработал.
- [ ] Отложенный iOS-список (§1.3) лежит в следующей задаче. Ветку `release/**` из этой ветки не создаём.
- [ ] Репозиторий `geofence_demo` не изменён.

### Critical Files for Implementation
- /Users/navruza/Documents/DAISY-AI/geofence_demo/lib/features/geofence/data/geofence_callback.dart
- /Users/navruza/Documents/DAISY-AI/geofence_demo/lib/core/notifications/notification_service.dart
- /Users/navruza/Documents/DAISY-AI/daisy_ai/modules/common_base/modules/navigation/lib/app_router.dart
- /Users/navruza/Documents/DAISY-AI/daisy_ai/modules/account/lib/account_options/presentation/view/account_options_screen.dart
- /Users/navruza/Documents/DAISY-AI/daisy_ai/android/app/src/debug/AndroidManifest.xml (+ /Users/navruza/Documents/DAISY-AI/daisy_ai/android/app/proguard-rules.pro, /Users/navruza/Documents/DAISY-AI/daisy_ai/melos.yaml)