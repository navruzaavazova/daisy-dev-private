# Контекст проекта DAISY AI (общий для всех ролей)

Общая часть промптов: что за продукт, стек, где что лежит, принципы. Роли ссылаются
сюда; в чат с другим ИИ вставляй этот файл вместе с промптом роли. Продуктовых docs
в репо нет, источники истины перечислены ниже. Здесь только то, без чего роль
работает «как в прошлом проекте».

## Что за продукт
DAISY AI — мобильное приложение (iOS + Android) для баланса жизни по сферам: Work, Family,
Health, Finance, Rest/Relax и т. д. Пользователь планирует задачи, активности и события по
сферам, ставит недельные цели, видит прогресс и динамику на дашборде. ИИ-ассистент (голос
и инсайты) помогает быстрее заводить и закрывать действия. Есть интеграции: календари
(Google / системный через `device_calendar`), Apple Health / Google Fit (`health`),
уведомления, отчёты и экспорт в PDF, подписка через RevenueCat.

- Бэкенд **не наш**: отдельная команда, REST `/api/v1/...` (`Endpoints` в
  `modules/common_base/lib/endpoints.dart`, prod `backend.aidaisy.ai`, test — свой URL).
  Контракт API задаёт бэкенд. Нет эндпоинта или поле расходится с ответом — это вопрос
  бэкенду, фронт не додумывает формат.
- UI сейчас только на английском (`app_en.arb` в каждом модуле).
- Задачи живут в Jira с ID `DA-N`. Дизайн в Figma.
- Сборки: iOS идёт в TestFlight через GitHub Actions (`ios-testflight.yml`,
  `scripts/build_ipa.sh`). Android-тестерам раздаётся **локальный release-APK**
  (`fvm flutter build apk --release --dart-define-from-file=secrets.json`), он подписан
  debug-ключом.

## Стек и правила кода
Каноническое описание архитектуры — `.cursor/skills/flutter-melos-clean-architecture/SKILL.md`
плюс скиллы Claude `flutter-*` и `project-conventions`. Кратко:
- Flutter **3.35.0 через FVM** (`.fvmrc`). Только `fvm flutter` / `fvm dart`: глобальный
  `flutter` на машине другой версии, голый `flutter pub get` ломает `pubspec.lock` и запуск.
- Монорепо Melos (глобальный **melos 6.3.2**, конфиг `melos.yaml`). Приложение в корне —
  тонкий shell: `lib/main.dart` → `bootstrap.dart` → `app.dart`, composition root —
  `lib/core_di_module.dart`. Бизнес-логики в корневом `lib/` нет.
- `modules/common_base` — база: `BaseBloc`, `Statuses`, `UseCase` / `Result`, `BaseDiModule`,
  дизайн-система, `FeatureFlags`. Вложенные пакеты `common_base/modules/`: `navigation`
  (auto_route, `AppRouter` + `*RouterImpl`), `network` (Dio, `Failure`, интерцепторы,
  сигналы `UserSessionSignal` / `MutationSignal`), `tokens`.
- Фичи — пакеты `modules/<pkg>` (`auth`, `account`, `main`, `actions`, `calendars`,
  `ai_assistant`, `flow_engine`, `reports`, `subscription`, `notification`, сферы
  `work_study` / `family_relationships` / `finance` / `health_sports` / `leisure_relaxation`,
  `geofence_demo`), внутри — вертикальные слайсы `data / domain / presentation / di`.
- Зависимости строго вниз: фича → `common_base` / `network` / `navigation` / `tokens`.
  **Фича не импортирует фичу.** Межмодульные реакции идут через сигналы в `network`, а не
  через `BlocListener` в shell и не через `GetIt` чужого блока.
- Состояние — только BLoC (`BaseBloc`), Cubit не применяем. State — freezed + `Statuses` +
  опциональный `Failure`; события — sealed. Асинхронщина — `result.fold(onFailure:, onSuccess:)`.
- Ошибки маппятся в `Failure` (sealed, `network/errors/failure.dart`) в data-слое. Блок Dio
  не ловит.
- DI — get_it + `BaseDiModule`. Регистрация по интерфейсу, в `XxxDiModule`, который
  подключается в `CoreDiModule`. Резолв только на краю (`app.dart`, route wrapper,
  `create` экрана), в блоки и сервисы зависимости приходят через конструктор.
  Блок на всё приложение — `lazySingleton` + `BlocProvider(lazy: false)`, блок экрана — `factory`.
- Навигация — auto_route, роуты только в `navigation`. Фича знает абстрактный `*Router`,
  реализация — `*RouterImpl` в `navigation`.
- DTO — `json_serializable`, модели и стейты — freezed. Сгенерённое (`*.g.dart`,
  `*.freezed.dart`, `*.gr.dart`) руками не правится: `melos run gen --no-select`
  (без TTY), при гонке — `-c 1`.
- Строки UI — только ARB модуля (`lib/localization/app_en.arb`, класс `L10n`), хардкод — баг.
  Цвета и шрифты — из темы (`context.themes`, `AppThemeColors` / `AppThemeTextStyles`)
  и `design_system/ui_components`. Есть готовый компонент — берём его, а не верстаем свой.
- Нативный плагин с platform channel — **прямая** зависимость корневого `pubspec.yaml`
  (транзитивной из модуля мало) плюс `pod install` / Gradle sync. Зависимости — точный пин.
  `pub upgrade` и поднятие версий «заодно» запрещены.
- Скрытые фичи — compile-time флаги `FeatureFlags` (`--dart-define`, по умолчанию выключены).
- Секреты (`REVENUECAT_IOS_API_KEY` и т. п.) — `secrets.json` → `--dart-define-from-file`.
  Файл в gitignore, в код, логи, чат и файлы задачи не попадает. Сюда же ключи ASC
  и сертификаты подписи.
- Тесты: unit, bloc (`bloc_test`), widget; моки — mocktail. Тест зеркалит путь файла в `test/`
  своего пакета.
- Git: ветка от `staging` — `feature/DA-N` или `bugFix/DA-N`, коммиты `[DA-N] <что сделано>`
  (по-русски), PR на GitHub (`plusfuture/daisyai-frontend`) в `staging`, merge commit.

## Команды и CI
- Формат — **только** `fvm dart format lib test` (как в CI). `modules/` целиком не
  форматировать: утопит дифф. Затронутые файлы модуля можно форматировать точечно.
- Analyze — `fvm flutter analyze --fatal-infos`. В репо уже есть ~15 warnings и ~110 infos,
  поэтому критерий такой: **новых замечаний в затронутых файлах нет**, а не «всё зелёное».
- Тесты — `fvm flutter test` в корне и `melos run test --no-select` (тесты всех модулей,
  где есть `test/`); точечно — `fvm flutter test` из папки `modules/<pkg>`.
- Актуальность codegen — `./tool/check_codegen.sh` (на чистом по сгенерённому дереве):
  `melos run gen` + сравнение без учёта ширины строк (build_runner пишет в 80,
  `melos run format` — в 120).
- CI (`.github/workflows/ci.yml`) **слабее, чем кажется**: срабатывает на PR в
  `main` / `develop` / `release/**`, а не в `staging`. `analyze` в нём не блокирует.
  Джобы: `static-and-tests` (format `lib test`, analyze, корневые тесты), `codegen`,
  `module-tests`, `ios-compile` (только PR в `release/**`). Зелёный CI не доказывает,
  что всё хорошо, поэтому прогон руками обязателен.

## Источники истины
1. Задача в Jira и макет в Figma. Чего нет в постановке — вопрос пользователю, а не догадка.
2. Ответы бэкенда и его контракт — для всего, что касается API.
3. Архитектурный скилл `.cursor/skills/...` и скиллы Claude — для конвенций кода.
   Код расходится с ними — замечание. Конвенция поменялась осознанно — скилл
   обновляется в той же задаче.
4. README и `MANUAL_TESTING.md` модулей, где они есть (например, `modules/geofence_demo`).
5. Текущее поведение в `staging` — эталон для проверки регрессий.

## Принципы (нарушать нельзя)
Нарушение — стоп и вопрос, а не «сделаю пока так».
- **Release ≠ debug.** На Android release-сборку с R8 ловят keep-правила
  (`android/app/proguard-rules.pro`): плагины с Gson и рефлексией (`device_calendar` и т. п.)
  в release ломаются молча. Баг воспроизводится «на части телефонов» — сначала сравни debug
  и release, а не бренд устройства. На iOS проверь entitlements и `Info.plist` (usage
  descriptions, background modes).
- **Разрешения** (календарь, Health, уведомления, геолокация, микрофон) — у каждого есть
  сценарий отказа и «отказал навсегда» с переходом в настройки. Приложение без разрешения
  не падает и не зависает.
- **Подписка.** Платный функционал гейтится статусом RevenueCat, лимиты ИИ — `ai_usage`.
  Обход гейта и показ платного без подписки — блокер.
- **Демо и скрытые фичи** (`GEOFENCE_DEMO` и т. п.) в App Store-сборку не попадают:
  флаг по умолчанию выключен, маркер сверяет `build_ipa.sh`.
- **Данные пользователя** (здоровье, календари, финансы, голос) не логируются сырыми
  и не уходят в Crashlytics / Talker целиком. Токены и ключи не логируются никогда.
- **Офлайн и ошибки сети** — у каждого экрана есть loading / error / empty. Ошибка показывается
  через `Failure`, а не через белый экран или красный `ErrorWidget`.
- **Scope задачи закрыт.** Попутные улучшения и рефакторинг — отдельной задачей.
