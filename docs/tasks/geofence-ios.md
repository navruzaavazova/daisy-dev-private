# Задача: iOS-подготовка `geofence_demo` для TestFlight

Ветка `tech/geo-demo`, HEAD `448c08e1`. Репозиторий `/Users/navruza/Documents/DAISY-AI/geofence_demo` не трогаем. Я только читал исходники, ничего не собирал и не запускал: всё, что касается поведения iOS, помечено «по документации Apple» и вынесено в ручной чек-лист.

## 1. Кратко

### 1.1 Главные находки
1. **Уведомления геозон на iOS сейчас не показываются вообще.** FLN на iOS возвращает из `initialize` `false`, если не запрошено ни одно разрешение, а модуль пишет этот результат в `_initialized`, и `show()` молча выходит. Правка в `NotificationService` обязательна.
2. **`UIBackgroundModes: location` не нужен** — прошлая спека (§1.3 п.1) ошибалась. Не добавляем.
3. **Purpose strings нельзя спрятать за флагом.** `geolocator_apple` и `native_geofence` линкуются в любой сборке, значит без строк прод получит ITMS-90683. Строки идут в прод с честной формулировкой.
4. **Делегат `UNUserNotificationCenter` никто не крадёт**, но полный `GeneratedPluginRegistrant` в headless-engine оставляет «зомби»-экземпляры Firebase-плагинов. Регистрируем в headless-engine только два плагина.
5. **Оригинальное демо на iOS никогда не запускалось**: в его `AppDelegate.swift` нет `setPluginRegistrantCallback`, плагин упал бы на старте. iOS-раздел `MANUAL_TESTING.md` теоретический.

### 1.2 Решения

| # | Решение | Обоснование |
|---|---|---|
| R1 | В `Info.plist` статически добавить `NSLocationWhenInUseUsageDescription` и `NSLocationAlwaysAndWhenInUseUsageDescription`. `UIBackgroundModes` не менять | См. находки 2 и 3. В проде запрос не показывается: код недостижим |
| R2 | В `Podfile` включить `PERMISSION_LOCATION=1` и `PERMISSION_NOTIFICATIONS=1` только для таргета `permission_handler_apple` | Без макросов запрос возвращает `permanentlyDenied` без диалога. `PERMISSION_MICROPHONE` не трогаем |
| R3 | В callback `NativeGeofencePlugin.setPluginRegistrantCallback` регистрировать только `FlutterLocalNotificationsPlugin` и `SharedPreferencesPlugin` | Фоновому callback больше ничего не нужно; background API плагин поднимает сам |
| R4 | `FlutterLocalNotificationsPlugin.setPluginRegistrantCallback` не добавлять | Нужен только для action-кнопок FLN, их нет. Прошлая спека (п.3) ошибалась |
| R5 | `UNUserNotificationCenter.delegate` в `AppDelegate` не назначать (пример native_geofence так делает) | Сейчас делегат — firebase_messaging; смена изменит показ и тапы FCM в проде |
| R6 | Исправить `NotificationService.init()` | Находка 1 |
| R7 | Поток разрешений оставить двухшаговым, добавить проверку «Точная геопозиция» и iOS-тексты баннера | Системный запрос «Всегда» одноразовый, результат `request()` на iOS ненадёжен |
| R8 | На iOS отбрасывать ложный `exit` сразу после создания зоны | `initialTrigger: true` на iOS даёт `exit`, если зона создана снаружи; это ломает маршруты |
| R9 | Флаг в TestFlight — только через `workflow_dispatch` input, отдельная версия-train, проверка маркера в бинаре | Push в `release/**` физически не может собрать демо |
| R10 | Остаёмся на CocoaPods | SPM в проекте выключен, у native_geofence 1.2.1 только podspec |

### 1.3 Открытые вопросы (спека написана под дефолт)

| # | Вопрос | Дефолт |
|---|---|---|
| Q1 | Допустимы ли в прод-сборке две строки про геолокацию при выключенной фиче? | Да. Альтернатива — не мержить ветку в `develop`/`main` и собирать демо только с неё |
| Q2 | `com.daisy.ai.dev` — это та же запись App Store Connect, что уходит в App Store? Во всех трёх конфигурациях Xcode стоит этот bundle id | Считаем, что да, поэтому нужны защиты R9 |
| Q3 | Какая версия-train у демо-сборок? | `99.0.0` через `vars.GEOFENCE_DEMO_BUILD_NAME`. Побочный эффект: TestFlight покажет её как «новейшую» всем внутренним группам с автораздачей. Если версия в App Store ещё не одобрялась, можно взять train ниже прод-версии (например `0.99.0`) |
| Q4 | Тестировщики внутренние или внешние? | Внутренние: без Beta App Review |
| Q5 | Тексты purpose strings (продукт/юристы) | Тексты из §3.1 |

### 1.4 Вне скоупа
- BLoC, l10n, `InfoPlist.strings` (локализаций в `ios/Runner` нет, только `Base.lproj`).
- `PERMISSION_MICROPHONE`: сейчас `Permission.microphone.request()` в `mic_access_screen.dart:15` и `voice_assistant_sheet.dart:28` на iOS диалог не показывает. Включение макроса меняет прод-онбординг — отдельная задача.
- Возможный дубль FCM-уведомления в foreground на iOS (`setForegroundNotificationPresentationOptions(alert: true)` плюс `_showLocalNotification`) — существующее поведение.
- Android: манифесты и нативный код не меняются.

## 2. Факты из исходников

Пути плагинов — от `~/.pub-cache/hosted/pub.dev/`.

### 2.1 native_geofence 1.2.1 (`ios/Classes/`)
- `NativeGeofencePlugin.swift:29` — повторный `register` выходит сразу; `:31-34` — `fatalError` без registrant callback.
- `delegates/LocationManagerDelegate.swift:29-71` — реализован только `didDetermineState`. `inside` превращается в `enter`, `outside` в `exit`.
- `api/NativeGeofenceApiImpl.swift:30-33` — `startMonitoring`, затем `requestState` при `initialTrigger`. Отсюда ложный `exit` для зоны, созданной снаружи.
- `NativeGeofenceApiImpl.swift:37` — `createGeofence` всегда возвращает успех. Нет прав, выключена точная геопозиция, превышен лимит — ошибка уходит только в лог (`LocationManagerDelegate.swift:73-75`).
- `LocationManagerDelegate.swift:77-106` — на каждое событие создаётся headless `FlutterEngine`, в том числе при открытом приложении; `:98` зовёт registrant callback; `:101-102` background API ставится напрямую.
- Нигде нет `allowsBackgroundLocationUpdates` и `startUpdatingLocation`. В `example/ios/Runner/Info.plist` нет `UIBackgroundModes`.
- `util/NativeGeofencePersistence.swift:2` — handles лежат в `UserDefaults.standard`.
- В событии нет `location`: координаты в журнале на iOS всегда пустые.
- `native_geofence.podspec`: iOS 14.0, есть `PrivacyInfo.xcprivacy`. `Package.swift` нет.
- README, Known Issues: после перезагрузки первое событие приходит дважды. Модуль это гасит окном 30 с (`geofence_log_storage.dart:19`).

### 2.2 permission_handler_apple 9.4.7 (`ios/Classes/`)
- `strategies/LocationPermissionStrategy.h` и `NotificationPermissionStrategy.h`: без макроса класс наследует `UnknownPermissionStrategy` (`UnknownPermissionStrategy.m:11-21`: статус `denied`, запрос `permanentlyDenied`).
- `LocationPermissionStrategy.m:84-99` — `locationAlways` при `notDetermined` возвращает ошибку `MISSING_WHENINUSE_PERMISSION`. Значит, «provisional Always» в нашем потоке не возникает.
- `:50-55` и `:94` — после первого запроса «Всегда» пишется флаг в `NSUserDefaults`; повторный запрос диалог не показывает. Флаг ставится, даже если iOS запрос проигнорировала.
- `:126-156` (комментарий авторов и код) — при запросе «Всегда» создаётся новый `CLLocationManager`, его первый callback со статусом `WhenInUse` сразу отдаёт `denied`, пока системное окно ещё открыто.
- `:176-189` — для `locationAlways` статус `WhenInUse` отображается как `permanentlyDenied`: отличить «ещё не спрашивали» от «отказал» нельзя.
- `NotificationPermissionStrategy.m:22-28` — если статус уже определён, диалога нет.
- `PermissionManager.m:82-88` — `openAppSettings()` открывает страницу приложения в Настройках.
- Точность геопозиции плагин не отдаёт. Её отдаёт geolocator: `geolocator_apple-2.3.14/.../Handlers/LocationAccuracyHandler.m:30-48`, новых ключей plist не требует.

### 2.3 flutter_local_notifications 20.1.0 (`ios/flutter_local_notifications/Sources/flutter_local_notifications/`)
- `FlutterLocalNotificationsPlugin.m:142-156` — `register` делегат `UNUserNotificationCenter` не назначает, только `addApplicationDelegate`.
- `:357-446` — `initialize` пишет дефолты показа в `NSUserDefaults` (общие для приложения) и вызывает `requestPermissionsImpl`.
- `:494-505` — при всех флагах `false` результат `@NO`. Dart (`lib/src/platform_flutter_local_notifications.dart:713-741`) возвращает его как результат `initialize`.
- `FlutterEngineManager.m:39-76` — registrant callback FLN используется только для action-кнопок.

### 2.4 firebase_messaging 16.0.3 (`ios/firebase_messaging/Sources/firebase_messaging/FLTFirebaseMessagingPlugin.m`)
- `:57-78` — экземпляр подписывается на `UIApplicationDidFinishLaunchingNotification`. Только в обработчике (`:254-296`) он делает `addApplicationDelegate` и назначает себя делегатом.
- Экземпляр из headless-engine создаётся после запуска, уведомление уже отправлено, делегат он не трогает. Для холодного перезапуска по событию региона это вывод по порядку запуска UIKit, не из кода — проверяется в чек-листе.
- `:337-357` — для любого уведомления в foreground, включая локальные геозонные, опции показа берутся из сохранённых настроек FCM. DAISY ставит их в `push_notification_service.dart:116-120`. Флаги `presentBanner` из модуля в foreground ни на что не влияют.
- Тапы по локальным уведомлениям до FLN не доходят (`:363-387`). Тап по геозонному уведомлению просто открывает приложение.
- `firebase_core-4.2.0/.../FLTFirebasePluginRegistry.m:42-50` — реестр держит плагины сильной ссылкой по имени канала. `firebase_auth-6.0.1/.../FLTFirebaseAuthPlugin.m:156` — `addApplicationDelegate` в `register`. С полным registrant экземпляры из headless-engine переживают его и остаются в цепочке делегата приложения. Вред из кода не доказан, но и безвредность тоже — R3 снимает вопрос.

### 2.5 Прочее
- `shared_preferences_foundation-2.5.6/.../SharedPreferencesPlugin.swift:75-99` — Async-бэкенд работает через `UserDefaults.standard`. Legacy-хранилище DAISY читает только ключи с префиксом `flutter.`, пересечения с `geofence_*` нет. `path_provider` callback не нужен.
- `geolocator_apple/.../GeolocationHandler.m:130-131, 207` — фоновые обновления включаются только при `UIBackgroundModes: location`.
- Deployment targets новых pod'ов: 14.0 / 11.0 / 11.0 / 8.0; `Podfile:39-52` поднимает до 15.0, Runner — 15.6. Конфликтов нет.
- Privacy manifests есть у всех четырёх pod'ов. Своего у Runner нет, добавлять не нужно.
- SPM выключен: в `project.pbxproj` нет `FlutterGeneratedPluginSwiftPackage`.
- CI: `ios-testflight.yml:190-194` всегда собирает с `--obfuscate`; секреты идут через `DART_DEFINES_B64` в `secrets.json` (`:163-175`); версия берётся из имени ветки (`:56-64`); input `changelog` нигде не используется.

### 2.6 По документации Apple (исходниками не подтверждается)
- Region monitoring не требует `UIBackgroundModes: location`; приложение перезапускается в фоне примерно на 10 с.
- Лимит — 20 регионов на приложение. Маршруты регионов не добавляют: `createGeofence` вызывается только в `geofence_repository.dart`, а `maxZones = 20` (`:55`).
- Событие приходит после пересечения границы с задержкой от ~20 с до минут; зоны меньше ~100–200 м ненадёжны. В модуле 100–300 м, для iOS-проверок брать от 150 м.
- При «Точная геопозиция: выкл» region monitoring не работает.
- С «При использовании» события приходят, только пока приложение открыто; в фоне и убитом — только с «Всегда».
- С 13.4 системное окно «Всегда» показывается сразу после «При использовании», один раз. После «Однократно» iOS вызов игнорирует.
- Регионы переживают убийство из переключателя приложений, перезагрузку и обновление. При выключенном «Обновлении контента» (в том числе в режиме энергосбережения) перезапуск может не произойти.
- После перезагрузки до первой разблокировки `UserDefaults` может быть недоступен, событие потеряется.

## 3. Изменения по файлам

### 3.1 `ios/Runner/Info.plist`
Добавить два ключа, больше ничего:
```xml
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>Daisy AI uses your location in the background to notify you when you arrive at or leave places you have saved, even when the app is closed.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Daisy AI uses your location to show where you are on the map and to set up places you want to be notified about.</string>
```
Сравнение вариантов:

| Вариант | Цена | Риск | Вердикт |
|---|---|---|---|
| A. Статические строки в проде | 2 строки | Вопрос ревьюера «где фича» — низкий | **Берём** |
| B. Build-phase скрипт правит plist по флагу | Скрипт, порядок фаз, правка `pbxproj` | Прод без строк получает ITMS-90683 | Нет |
| C. Отдельная конфигурация или flavor | Переименование конфигураций, Podfile, CI, Android | Высокая цена поддержки; строки в проде всё равно нужны | Нет |
| D. Не мержить ветку | Долгоживущая ветка | Прод не трогается | Запасной (Q1) |

`pbxproj`, xcconfig и entitlements не меняются.

### 3.2 `ios/Podfile`
Внутри `installer.pods_project.targets.each`:
```ruby
# permission_handler compiles a permission out unless its macro is set.
if target.name == 'permission_handler_apple'
  target.build_configurations.each do |config|
    defs = Array(config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] || '$(inherited)')
    config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] =
      (defs + ['PERMISSION_LOCATION=1', 'PERMISSION_NOTIFICATIONS=1']).uniq
  end
end
```
`Podfile.lock` не меняется. На прод-бинарь это добавляет ссылки на CoreLocation, уже покрытые строками, и на `UNUserNotificationCenter`, который уже используется.

### 3.3 `ios/Runner/AppDelegate.swift`
```swift
import flutter_local_notifications
import shared_preferences_foundation
...
// Headless engine for geofence callbacks: register only what onGeofenceEvent needs.
// Not GeneratedPluginRegistrant: it would re-instantiate Firebase plugins on every event.
NativeGeofencePlugin.setPluginRegistrantCallback { registry in
  if let r = registry.registrar(forPlugin: "FlutterLocalNotificationsPlugin") {
    FlutterLocalNotificationsPlugin.register(with: r)
  }
  if let r = registry.registrar(forPlugin: "SharedPreferencesPlugin") {
    SharedPreferencesPlugin.register(with: r)
  }
}
```
`GeneratedPluginRegistrant.register(with: self)` для основного engine остаётся. Если callback позже понадобится другой плагин, его добавляют сюда; иначе `MissingPluginException` будет только в фоне.

### 3.4 `modules/geofence_demo/lib/core/notifications/notification_service.dart`
```dart
NotificationService._() : _plugin = FlutterLocalNotificationsPlugin();
@visibleForTesting
NotificationService.forTesting(this._plugin);
final FlutterLocalNotificationsPlugin _plugin;

Future<void> init() async {
  if (_initialized) return;
  // iOS returns "permissions granted", which is false when nothing is requested here.
  await _plugin.initialize(settings: /* as now */);
  _initialized = true;
}
```
`DarwinInitializationSettings` оставить с дефолтами `defaultPresent*`: FLN хранит их на всё приложение, они должны совпадать с настройками DAISY.

### 3.5 `modules/geofence_demo/lib/core/permissions/permission_service.dart`
- `PermissionsState`: новое поле `preciseLocation` с дефолтом `true`; `readyForBackground` его учитывает.
- `PermissionService`: тестовые швы с const-дефолтами — `request`, `status`, `accuracy` (по умолчанию `Geolocator.getLocationAccuracy`), `platform`.
- `preciseLocation` считается только на iOS и только при выданном foreground; при исключении — `true`.
- Порядок в `requestAll()` не меняется. Результат `locationAlways.request()` на iOS считается предварительным; истину даёт `current()` на resume (`geofence_screen.dart:82-88`, уже есть).

### 3.6 Баннер
`presentation/widgets/permission_banner.dart` плюс чистая функция `permissionHintText(PermissionsState s, {required bool isIos})`:
- Android: текущий текст без изменений.
- iOS, нет foreground: «Разрешите доступ к геопозиции: «При использовании приложения» (не «Однократно»), затем «Всегда».»
- iOS, нет точности: «Включите «Точная геопозиция»: без неё iOS не отслеживает геозоны.»
- iOS, нет background: «Для событий в фоне нужен доступ «Всегда». Если системный запрос не появился: Настройки → Геопозиция → «Всегда».»
- Нет уведомлений: «Включите уведомления для Daisy AI в Настройках.»

Несколько причин склеиваются через `\n`. Обе кнопки остаются; «Настройки» вызывает существующий `openAppSettings()`. Второго запроса уведомлений не будет: FCM уже спросил в Dashboard (`push_notification_service.dart:75`).

### 3.7 `features/geofence/data/geofence_callback.dart`
В `handleGeofenceEvent` добавить параметр `bool suppressInitialExit = false`; `onGeofenceEvent` передаёт `defaultTargetPlatform == TargetPlatform.iOS`. Правило: `exit` по зоне отбрасывается (без журнала и уведомления), если зона известна, с её `createdAt` прошло меньше 60 с и в журнале по ней нет записей. Если отброшено всё — вернуть `const []`.

### 3.8 `geofence_controller.dart` (желательно)
Параметр `bool? isIos`. В `saveDraft` на iOS без foreground-разрешения вернуть «Нет разрешения на геолокацию», не вызывая репозиторий: на iOS `createGeofence` об отказе не сообщает.

### 3.9 `modules/common_base/lib/constants/feature_flags.dart`
```dart
/// Present in the AOT snapshot only when the flag is on; scripts/build_ipa.sh greps for it.
static const String geofenceDemoMarker = geofenceDemo ? 'DAISY_GEOFENCE_DEMO_BUILD' : '';
```
Использовать в `onGeofenceEvent` после guard'а: `debugPrint('Geofence event [${FeatureFlags.geofenceDemoMarker}]: $params');`.

### 3.10 `scripts/build_ipa.sh`
- Новый аргумент `--geofence-demo`: добавляет `--dart-define=GEOFENCE_DEMO=true`.
- До сборки: если в `$ENV_FILE` есть ключ `GEOFENCE_DEMO` — `fail`. Флаг никогда не приходит из секретов.
- После сборки, до validate/upload:
```bash
APP_BIN="$(ls -d build/ios/archive/*.xcarchive | head -n1)/Products/Applications/Runner.app/Frameworks/App.framework/App"
[[ -f "$APP_BIN" ]] || fail "App.framework не найден — не могу проверить маркер GEOFENCE_DEMO."
HAS=0; LC_ALL=C grep -a -q "DAISY_GEOFENCE_DEMO_BUILD" "$APP_BIN" && HAS=1
[[ $HAS -eq $GEOFENCE_DEMO ]] || fail "Маркер GEOFENCE_DEMO в бинаре ($HAS) не совпадает с режимом сборки ($GEOFENCE_DEMO)."
```
Не писать `strings | grep -q`: при `set -o pipefail` это даёт ложный отказ.
- В summary добавить строку `| Geofence demo | да/нет |`.

### 3.11 `.github/workflows/ios-testflight.yml`
- Input `geofence_demo` (`type: boolean`, `default: false`, описание «DEMO, не для App Store»). На push inputs пустые.
- Шаг «Resolve version»: при демо `NAME="${{ vars.GEOFENCE_DEMO_BUILD_NAME || '99.0.0' }}"`; ошибка, если ref — `release/*`; выставить output `demo`.
- Шаг сборки: добавить `--geofence-demo` при `demo == 'true'`.
- Шаг тега: `if: success() && steps.ver.outputs.demo != 'true'`.
- К имени артефакта — суффикс `-geofence-demo`.
- `ci.yml` не меняется.

Защита трёхслойная: флаг только из ручного запуска; маркер в бинаре проверяется в обе стороны; отдельная train, которую нельзя прикрепить к прод-версии без сознательного создания версии `99.0.0`.

### 3.12 Обфускация
`callbackDispatcher` (`native_geofence/lib/src/callback_dispatcher.dart:6`) и `onGeofenceEvent` (`geofence_callback.dart:29`) помечены `@pragma('vm:entry-point')`. Тот же механизм у `firebaseMessagingBackgroundHandler` в уже обфусцированном пайплайне. Ожидаю, что работает; подтверждается только пунктами 7 и 12 чек-листа.

### 3.13 Документация
`modules/geofence_demo/MANUAL_TESTING.md` — переписать iOS-раздел по §7.2. `README.md` — как запустить демо-сборку.

## 4. Риски

| Риск | Чем закрыт |
|---|---|
| ITMS-90683 при загрузке | Обе строки в plist всегда |
| Review 5.1.1 (запрос без нужды) | В проде запрос недостижим: нет кнопки, маршрута, guard в callback. Строки описывают реальное назначение. В Review Notes при вопросе: «Location is not requested in this version» |
| Review 2.5.4 | `UIBackgroundModes` не меняется |
| Review 2.3.1 (скрытые фичи) | Флаг compile-time, в рантайме включить нельзя |
| App Privacy | Геоданные не покидают устройство (локальное хранилище, тайлы OSM запрашивает устройство). Декларация не меняется. Пересмотреть, если появится отправка на бэкенд |
| Поломка FCM | Делегат не трогаем; в headless-engine нет Firebase-плагинов; чек-лист п.10 сравнивает с билдом 21 |
| Демо-билд уйдёт в App Store | §3.10–3.11 |
| Прод-сборка поверх демо: регионы остаются, iOS будит приложение | Callback выходит по guard. Тестировщик перед переходом жмёт «Удалить все зоны» (в `MANUAL_TESTING.md`) |
| Событие не успевает обработаться за ~10 с при холодном старте | В headless-engine два плагина; п.7 повторить не меньше 5 раз |
| «Однократно» навсегда блокирует системный запрос «Всегда» | Текст баннера и кнопка «Настройки»; чек-лист п.5 |
| Внешние тестировщики → Beta App Review с «Always» | Q4: только внутренние |
| Системное напоминание iOS «приложение использует геопозицию в фоне» | Ожидаемо; описать в `MANUAL_TESTING.md` |

Android: общий Dart меняется (`NotificationService.init`, `PermissionsState`, параметр callback, `saveDraft`). Перепроверить тесты модуля и один debug-прогон сценариев 1–3 из `MANUAL_TESTING.md`.

## 5. Порядок работ
1. `Info.plist` (§3.1).
2. `Podfile` (§3.2), `pod install`; убедиться, что `Podfile.lock` не изменился.
3. `AppDelegate.swift` (§3.3); холодный старт на симуляторе без флага и с флагом.
4. `NotificationService` + тест (§3.4).
5. `PermissionService`, `PermissionsState`, баннер + тесты (§3.5–3.6).
6. Callback + тесты (§3.7); контроллер (§3.8).
7. `FeatureFlags.geofenceDemoMarker` + тест (§3.9).
8. `build_ipa.sh` и workflow (§3.10–3.11).
9. Проверки сборки (§6.3) и симулятора (§6.2).
10. `MANUAL_TESTING.md`, `README.md`.
11. `fvm dart format -l 120 modules/geofence_demo`, тесты ещё раз.

Коммиты маленькие; шаги 1–3 можно одним.

## 6. План тестов

### 6.1 Unit/widget (mocktail)
- `notification_service_test.dart`: `initialize` возвращает `false` → `show()` всё равно вызывает `plugin.show`; `initialize` бросает → `show` не вызывается; повторный `init()` не зовёт `initialize` второй раз.
- `permission_service_test.dart` (новый): foreground отклонён → `locationAlways` не запрашивается; iOS + `reduced` → `preciseLocation == false`; Android → `accuracy` не вызывается; `accuracy` бросает → `true`; порядок запросов when-in-use → always → notification.
- `permission_hint_text_test.dart` (новый): каждая iOS-ветка, комбинация причин, Android-текст прежний.
- `geofence_controller_test.dart`: `requestAll` дал `background=false`, затем `onResumed()` с `current()` = всё выдано → `readyForBackground == true`; iOS без foreground → `saveDraft` возвращает текст, репозиторий не вызван.
- `geofence_screen_test.dart`: с `debugDefaultTargetPlatformOverride = TargetPlatform.iOS` виден iOS-текст; при `preciseLocation: false` баннер виден, хотя остальное выдано.
- `geofence_callback_test.dart`: свежая зона + `exit` + пустой журнал + `suppressInitialExit: true` → пусто, `notify` не вызван; то же с `false` → запись есть; `exit` после `enter` → принят; зона старше 60 с → принят; `enter` не подавляется никогда.
- `feature_flags_test.dart`: `geofenceDemoMarker.isNotEmpty == geofenceDemo`.

Запуск в `modules/geofence_demo`, `modules/common_base`, `modules/account`, `modules/common_base/modules/navigation`: `fvm flutter test` и `fvm flutter test --dart-define=GEOFENCE_DEMO=true`. Существующие 365 тестов модуля зелёные в обоих режимах.

### 6.2 Симулятор (debug, с флагом)
- Холодный старт без краша с флагом и без.
- Без флага: нет кнопки, нет диалогов геолокации.
- С флагом: открыть экран → диалог «При использовании» → диалог «Всегда»; диалога уведомлений нет, если он уже был.
- `xcrun simctl privacy booted grant location-always com.daisy.ai.dev`, `xcrun simctl location booted set <lat>,<lon>` или GPX из Xcode: вход и выход при открытом приложении дают запись в журнале и баннер.
- Создать зону, находясь снаружи: записи `exit` нет.
- `xcrun simctl push booted com.daisy.ai.dev payload.apns` с ключом `gcm.message_id` до и после геособытия: показ одинаковый.
- Убитое состояние и перезагрузка на симуляторе ненадёжны — только реальное устройство.

### 6.3 Сборка
```sh
fvm flutter build ios --release --no-codesign --dart-define-from-file=secrets.json
/usr/libexec/PlistBuddy -c 'Print :NSLocationWhenInUseUsageDescription' build/ios/iphoneos/Runner.app/Info.plist
/usr/libexec/PlistBuddy -c 'Print :NSLocationAlwaysAndWhenInUseUsageDescription' build/ios/iphoneos/Runner.app/Info.plist
/usr/libexec/PlistBuddy -c 'Print :UIBackgroundModes' build/ios/iphoneos/Runner.app/Info.plist   # только remote-notification
LC_ALL=C grep -a -c DAISY_GEOFENCE_DEMO_BUILD build/ios/iphoneos/Runner.app/Frameworks/App.framework/App   # 0
# то же с --dart-define=GEOFENCE_DEMO=true → маркер > 0
# то же с --obfuscate --split-debug-info=build/symbols/tmp → маркер > 0
grep -c 'PERMISSION_LOCATION=1' ios/Pods/Pods.xcodeproj/project.pbxproj   # > 0
```
Если маркер не находится в сборке с флагом — стоп: менять способ проверки, загрузку не делать. Отдельно: `./scripts/build_ipa.sh --env <файл с ключом GEOFENCE_DEMO>` должен упасть до сборки.

## 7. Definition of Done
- [ ] Изменения §3.1–3.13 сделаны, `Podfile.lock` без изменений.
- [ ] Все тесты §6.1 зелёные в обоих режимах; root `fvm flutter test` зелёный; `fvm flutter analyze` без новых замечаний.
- [ ] Проверки §6.2 и §6.3 пройдены, включая отказ `build_ipa.sh`.
- [ ] Push в `release/**` собирает без флага (по коду workflow). Ручной запуск с `geofence_demo=true` даёт версию из `vars.GEOFENCE_DEMO_BUILD_NAME`, без тега `v*`.
- [ ] Android: тесты плюс debug-прогон сценариев 1–3.
- [ ] `geofence_demo` (оригинал) не изменён.

### 7.2 Ручной чек-лист, реальный iPhone, TestFlight
Условия: iOS 15.6+, «Обновление контента» включено, режим энергосбережения выключен, радиус зон от 150 м, точки A и B в 500 м и дальше, после пересечения ждать до 5 минут.

1. **Прод-сборка без флага**: кнопки нет; ни при запуске, ни при навигации нет запросов геолокации; в Настройки → Daisy AI нет строки «Геопозиция».
2. **Демо-сборка**: в TestFlight версия демо-train; в Account есть «Geofence demo».
3. **Разрешения, основной путь**: открыть экран → «При использовании приложения» → «Всегда». Баннер исчезает. Второго запроса уведомлений нет.
4. **Только «При использовании»**: баннер про «Всегда»; «Настройки» открывает страницу приложения; после выбора «Всегда» и возврата баннер исчезает. События при открытом приложении приходят, при свёрнутом — нет (записать фактический результат).
5. **«Однократно»**: баннер остаётся, системного запроса «Всегда» нет; через Настройки чинится.
6. **«Точная геопозиция» выключена**: баннер про точность; после включения исчезает.
7. **Foreground**: зона создана внутри → сразу «Вы вошли»; зона создана снаружи → ничего. A → B: баннер «Вы вышли», журнал обновился сам.
8. **Background и блокировка**: B → A при свёрнутом, затем при заблокированном экране — уведомление; запись в журнале после открытия.
9. **Убито из переключателя**: A → B — уведомление с именем зоны. Повторить 5 раз, записать долю успешных. Это же проверяет обфускацию.
10. **Перезагрузка**: перезагрузить, разблокировать, приложение не открывать, пересечь границу — одно уведомление, не два.
11. **Маршрут** A → B: уведомление о прохождении в foreground и из убитого состояния.
12. **FCM** (сравнить с билдом 21 без модуля): push в foreground, в background, тап из background и из убитого состояния открывает то же, что раньше. Повторить сразу после геособытия в foreground и после холодного перезапуска по геособытию. Количество баннеров совпадает с эталоном.
13. **Тап по геозонному уведомлению** из убитого состояния: приложение открывается без краша.
14. **Обновление демо-сборки** N → N+1 без открытия приложения: событие всё равно приходит.
15. **Удаление**: «Удалить все зоны», пересечь границу — событий нет.
16. **Прод-сборка поверх демо** с оставшимися зонами: уведомлений и записей нет. Затем проверить, что «Удалить все зоны» перед переходом убирает фоновые пробуждения.
17. **21-я зона**: отказ с текстом про лимит.

### Critical Files for Implementation
- /Users/navruza/Documents/DAISY-AI/daisy_ai/ios/Runner/AppDelegate.swift
- /Users/navruza/Documents/DAISY-AI/daisy_ai/ios/Runner/Info.plist (и /Users/navruza/Documents/DAISY-AI/daisy_ai/ios/Podfile)
- /Users/navruza/Documents/DAISY-AI/daisy_ai/modules/geofence_demo/lib/core/notifications/notification_service.dart
- /Users/navruza/Documents/DAISY-AI/daisy_ai/modules/geofence_demo/lib/core/permissions/permission_service.dart (и /Users/navruza/Documents/DAISY-AI/daisy_ai/modules/geofence_demo/lib/features/geofence/data/geofence_callback.dart)
- /Users/navruza/Documents/DAISY-AI/daisy_ai/scripts/build_ipa.sh (и /Users/navruza/Documents/DAISY-AI/daisy_ai/.github/workflows/ios-testflight.yml)