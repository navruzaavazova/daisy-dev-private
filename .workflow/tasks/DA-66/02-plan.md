# План реализации — DA-66

## Подход
Ветка `bugFix/DA-66` от `release/1.0.0`, в неё мержится `staging`. CI чиним так, чтобы он
пользовался теми же melos-скриптами, что и разработчики локально.

- **melos в CI — через shim.** Скрипт `gen` зовёт `fvm flutter ...`, а в `sdkPath` прописан
  `.fvm/flutter_sdk`. На раннере ставим melos 6.3.2 с точным пином, кладём в PATH shim `fvm`
  (`exec "$@"`) и делаем симлинк `.fvm/flutter_sdk` → SDK, который поставил `subosito/flutter-action`.
  `melos.yaml` под CI не меняется, а локально всё работает как раньше.
  Альтернативы отклонены. Настоящий fvm в CI — это вторая загрузка SDK и дубль `subosito`.
  Отдельные `gen:ci` / `test:ci` — задублированные фильтры пакетов, которые со временем разъедутся.
- **`ci.yml` разбит на параллельные ubuntu-джобы:** `static`, `codegen`, `module-tests` и прежний
  `ios-compile`. Каждый джоб краснеет по своей причине, timeout раздувать не нужно. Лишний
  bootstrap на ubuntu (×1) почти ничего не стоит.
- **Проверка codegen.** После `melos run gen` смотрим `git status` только по сгенерённым
  расширениям. Lock-и и overrides, которые меняет bootstrap, в проверку не попадают.
- **Тесты модулей** запускает новый melos-скрипт `test`. Он пропускает пакеты без `*_test.dart`,
  и им же можно пользоваться локально.
- **9 закоммиченных `pubspec_overrides.yaml` убираем из индекса** (`git rm --cached`). Они
  противоречат `.gitignore` и шумят после каждого bootstrap.
- Шаги общей установки (melos, shim, bootstrap) выносим в composite action, чтобы не повторять
  их в двух джобах.

## Шаги
1. **Ветка и мерж.** `git switch -c bugFix/DA-66 origin/release/1.0.0`, затем `git merge origin/staging`.
   - Три `.g.dart` в `ai_assistant` (`insights_response`, `operations_by_type_response`,
     `voice_stats_response`): `git rm`. В `staging` они удалены вместе с исходниками
     («Remove dead code»), регенерировать их не нужно.
   - `ios/Runner.xcodeproj/project.pbxproj`: за основу берём `staging`, но **сохраняем** правки
     релизных коммитов `c8cf21d7 changes in flutter fire`, `289c88d0 fixed font` и правки подписи.
     Сверяться с `git show <sha> -- ios/Runner.xcodeproj/project.pbxproj`.
   - После мержа: `ci.yml` и `ios-testflight.yml` совпадают со `staging` (сейчас они и так одинаковые),
     `melos.yaml` взят из `staging`.
   - Проверка: `fvm flutter pub get`, `melos bootstrap`, `fvm flutter build ios --release --no-codesign`
     собирается локально.
   - Коммит мержа: `[DA-66] Подтянут staging в release/1.0.0`.
2. **Убрать overrides из индекса.**
   `git rm --cached $(git ls-files '*pubspec_overrides.yaml')` (9 файлов, сами файлы остаются на диске).
   После этого `melos bootstrap` не даёт изменений в `git status`.
   Коммит: `[DA-66] Убраны из git сгенерённые melos pubspec_overrides.yaml`.
3. **melos-скрипт `test`** в `melos.yaml` (псевдо):
   ```yaml
   test:
     description: Тесты всех модулей, где они есть
     run: |
       if [ -z "$(find test -name '*_test.dart' 2>/dev/null)" ]; then echo "нет тестов — пропуск";
       else fvm flutter test --reporter expanded; fi
     exec:
       concurrency: 3
       failFast: false          # видеть все красные модули за один прогон
     packageFilters:
       dirExists: test
   ```
4. **Локальный прогон до CI**, чтобы узнать о красном заранее.
   - `melos run gen --no-select`, затем `git status`. Если что-то изменилось, значит сгенерённое
     в `staging` устарело: коммитим регенерацию (`[DA-66] Обновлён сгенерённый код`).
   - `melos run test --no-select`. Сейчас тесты есть в actions, ai_assistant, auth, common_base,
     network, tokens, flow_engine, health_sports, reports.
   - Мелочь (сломанный импорт, устаревший мок) чиним в DA-66. Серьёзное — отдельная Jira-задача,
     а модуль временно исключаем через `packageFilters.ignore` скрипта `test` с комментарием
     `# TODO(DA-XX): ...`.
   - Корневые `fvm flutter test` и `fvm dart format --output=none --set-exit-if-changed lib test`
     должны быть зелёными.
5. **Composite action** `.github/actions/setup-melos/action.yml` (псевдо):
   ```yaml
   runs:
     using: composite
     steps:
       - shell: bash
         run: |
           set -euo pipefail
           dart pub global activate melos 6.3.2          # 8.x ломает gen
           echo "$HOME/.pub-cache/bin" >> "$GITHUB_PATH"
           # melos.yaml зовёт `fvm flutter` и ждёт sdkPath .fvm/flutter_sdk — на раннере fvm нет
           mkdir -p "$RUNNER_TEMP/fvm-shim" .fvm
           printf '#!/bin/sh\nexec "$@"\n' > "$RUNNER_TEMP/fvm-shim/fvm"
           chmod +x "$RUNNER_TEMP/fvm-shim/fvm"
           echo "$RUNNER_TEMP/fvm-shim" >> "$GITHUB_PATH"
           ln -sfn "$FLUTTER_ROOT" .fvm/flutter_sdk       # FLUTTER_ROOT экспортирует subosito
       - shell: bash
         run: melos bootstrap
   ```
   Если `FLUTTER_ROOT` не выставлен, берём SDK из `$(dirname "$(dirname "$(command -v flutter)")")`.
   `.fvm/` в `.gitignore`, симлинк в git не попадёт.
6. **`ci.yml`** — разбить `static-and-tests`:
   - `static` (timeout 20): checkout, `subosito` (cache), `flutter pub get`, Format, Analyze
     (`continue-on-error: true`, TODO оставить), корневой `flutter test --coverage`, upload coverage.
     По сути это старый джоб без шага codegen.
   - `codegen` (timeout 30): checkout, `subosito`, `./.github/actions/setup-melos`,
     `melos run gen --no-select`, затем проверка:
     ```bash
     CHANGED="$(git status --porcelain -- '*.g.dart' '*.freezed.dart' '*.gr.dart' '*.gen.dart')"
     if [ -n "$CHANGED" ]; then
       echo "$CHANGED"
       echo "::error::Сгенерированные файлы устарели — прогони melos run gen и закоммить результат."
       exit 1
     fi
     ```
     Старый шаг с `grep build_runner pubspec.yaml` удалить.
   - `module-tests` (timeout 30): checkout, `subosito`, `setup-melos`, `melos run test --no-select`.
   - `ios-compile` — без изменений.
   - Триггеры, `concurrency` и `env` не трогаем. `ios-testflight.yml` не меняется: `checks` через
     `workflow_call` автоматически получает новые джобы, а `ios-compile` на push пропускается по `if`.
7. **Документация.** В `.workflow/roles/_project.md`, раздел «Команды и CI», дописать:
   `melos run test --no-select` — это тесты модулей; CI теперь проверяет codegen и тесты модулей
   (строку «тесты гоняются только корневые» исправить). Скилл `.cursor/...` правок не требует:
   конвенции кода не меняются.
8. **PR** `bugFix/DA-66` → `release/1.0.0`. Ждём зелёные `static`, `codegen`, `module-tests`,
   `ios-compile`. Красное — чиним в той же ветке.
9. **Merge PR.** Пуш в `release/1.0.0` запускает `ios-testflight.yml`: сначала `checks`, потом
   `testflight`. Ждём билд `1.0.0 (N)` с N = `run_number + 20` ≥ 23 в App Store Connect и тег `v1.0.0+N`.
   Если run упал **после** upload, re-run нельзя (Apple отклонит дубликат номера) — нужен новый
   пуш или `workflow_dispatch`. До upload re-run безопасен.
10. **Back-merge** `release/1.0.0` → `staging` через PR (merge commit). Проверить, что `staging`
    собирается (`ios-compile` на PR не сработает, потому что он только для `release/**`, так что
    локально `fvm flutter build ios --release --no-codesign`), а `ci.yml` и `ios-testflight.yml`
    в обеих ветках совпадают: `git diff origin/staging origin/release/1.0.0 -- .github` пустой.

## Затрагиваемые модули и файлы
- Мерж: всё, что приходит из `staging` (36 коммитов, ~464 файла). Конфликты:
  `ios/Runner.xcodeproj/project.pbxproj` и 3 `.g.dart` в `modules/ai_assistant`.
- `.github/workflows/ci.yml` — разбивка на джобы, новый codegen, тесты модулей.
- `.github/actions/setup-melos/action.yml` — новый.
- `melos.yaml` — скрипт `test`.
- 9 `pubspec_overrides.yaml` удалены из индекса: `common_base/modules/{navigation,network,tokens}`,
  `leisure_relaxation`, `main`, `notification`, `reports`, `subscription`, `work_study`.
- Возможно: регенерированные `*.g.dart` / `*.freezed.dart` и точечные фиксы тестов модулей (по шагу 4).
- `.workflow/roles/_project.md` — раздел «Команды и CI».
- Не меняются: `ios-testflight.yml`, `scripts/build_ipa.sh`, `ios/` (кроме разрешения конфликта
  `pbxproj`), `android/`.

## Платформа и зависимости
- Только iOS. Android, keep-правила R8 и локальный APK не трогаем.
- Новых пакетов в приложении нет. В CI появляется melos 6.3.2 через `dart pub global activate`
  с точным пином.
- Разрешения, `Info.plist`, entitlements не меняются. Единственный риск в `ios/` — разрешение
  конфликта в `pbxproj` (Run Script FlutterFire, шрифт, подпись).
- Codegen: в шаге 4 `melos run gen --no-select` прогоняется по всем пакетам с `build_runner`.
- Флаги: `GEOFENCE_DEMO` и модуля `geofence_demo` в `staging` / релизе нет, App Store-сборка
  чистая (маркер сверяет `build_ipa.sh`).
- Подписка не затрагивается.
- Секреты и variables не меняются. `BUILD_NUMBER_OFFSET = 20` уже заведена.

## Вне scope
- Блокирующий analyze и разбор ~15 warnings / ~110 infos.
- Android CI и сборка APK.
- Перевод CI на `.fvmrc` вместо `FLUTTER_VERSION` в `env`, кэш pub, триггеры `ci.yml` на PR в `staging`.
- Серьёзные починки тестов модулей — отдельные задачи (временное исключение с TODO).
- Ветка `tech/geo-demo` и её правки `ios-testflight.yml` / `build_ipa.sh`.
- Покрытие тестами модулей, где тестов нет.

## Риски и запасные варианты
- **Большой мерж → регрессии в релизе.** Ловятся тестами, локальной сборкой и ручным
  smoke-тестом билда в TestFlight.
- **`pbxproj` разрешён неверно** (потерян Run Script FlutterFire или шрифт) → архив падает
  на раннере или крашится Crashlytics-символика. Запасной путь: взять `pbxproj` из релиза
  и перенести дельту `staging` руками.
- **Codegen ложно красный:** транзитивные зависимости генераторов в CI резолвятся свежее, чем
  локально (lock-и есть только у 3 модулей и корня), и вывод слегка отличается. Генераторы
  (`build_runner 2.5.4`, `freezed 3.1.0`, `json_serializable 6.9.5`) запинены точно, так что риск
  невысокий. Если всё же сработает — смотреть дифф в логе; в крайнем случае `continue-on-error`
  на шаге с TODO и отдельная задача.
- **Shim сломается**, если в скрипты melos попадут fvm-специфичные команды (`fvm use` и т. п.).
  Shim прокомментирован в action. Запасной вариант — настоящий fvm в CI.
- **`git rm --cached` overrides:** после pull у коллег эти 9 файлов **удалятся с диска** — нужен
  `melos bootstrap`. Предупредить команду в описании PR.
- **Тесты модулей покраснели** → исключение через `ignore` с TODO и отдельная задача, релиз
  не блокируется.
- **Время релизного пайплайна растёт:** `checks` теперь включает codegen и тесты модулей.
  Джобы параллельные, так что прирост — длина самого долгого из них.
- **Merge PR сразу отдаёт билд тестерам:** environment `testflight` без апрува. Мержить,
  только когда PR полностью зелёный.
- **Re-run после upload** даёт дубликат номера, Apple его отклонит → новый пуш или dispatch.
- **Ручная заливка с машины с номером выше счётчика** ломает последовательность → поднимать офсет.
- **`tech/geo-demo` позже конфликтует** с этими правками в `ios-testflight.yml` / `ci.yml`. Её
  нужно ребейзить на `staging` после back-merge.

## Критерии готовности
- `release/1.0.0` содержит все 36 коммитов `staging`: `git rev-list --count origin/release/1.0.0..origin/staging` = 0.
- Три `.g.dart` удалены, `pbxproj` сохраняет правки FlutterFire, шрифта и подписи.
- 9 `pubspec_overrides.yaml` вне git; после `melos bootstrap` `git status` чистый.
- Локально зелёные: `fvm dart format ... lib test`, корневой `fvm flutter test`,
  `melos run test --no-select`; `melos run gen --no-select` не даёт диффа.
- Analyze: новых замечаний в затронутых файлах нет (сам шаг в CI неблокирующий).
- На PR в `release/1.0.0` зелёные `static`, `codegen`, `module-tests`, `ios-compile`. Шаг codegen
  **реально выполняет** gen, в логе нет «пропускаю».
- Контрольная проверка: если в ветке-черновике испортить `.g.dart` или тест, соответствующий
  джоб краснеет (проверить один раз и откатить).
- После merge `ios-testflight.yml` зелёный, билд `1.0.0 (N≥23)` виден в TestFlight, тег `v1.0.0+N`
  стоит. Билд ставится на iPhone, проходит smoke: логин, дашборд, отчёты, ИИ-ассистент.
- Back-merge в `staging` смержен, `staging` собирается, `.github` в `staging` и `release/1.0.0` совпадает.
- Исключённые из прогона модули (если будут) — с TODO и заведённой Jira-задачей.
