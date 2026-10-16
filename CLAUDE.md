# CLAUDE.md — DAISY AI (frontend)

Приватная копия `plusfuture/daisyai-frontend` с ИИ-слоем: ветка `dev` = `staging` +
workflow, команды, скиллы и эти правила. Нужна, чтобы работать с проектом из облачного
Claude Code с тем же контекстом, что и локально.

**Сначала прочитай `.workflow/roles/_project.md`** — продукт, стек, архитектура,
команды, CI, источники истины и принципы, которые нельзя нарушать. Здесь не дублируется,
здесь — только точка входа и правила работы.

## Общение

- Отвечай на русском. Кратко, по делу, без воды; лёгкий сарказм допустим.
- Пользователь — engineer (Flutter/Dart, Android/Kotlin). Очевидное не разжёвывать.
- Нетривиальный технический ответ: вывод → рабочее решение → пример → подводные камни →
  best practices. Простой вопрос — пара строк. Несколько решений — сравни с учётом
  командной разработки, долгосрочной поддержки и стоимости; мнение не выдавай за факт.
- **Подтверждение scope.** Перед большой задачей (массовая правка файлов, многошаговое
  исследование, длинный прогон, ответ >5k токенов) — сначала 3–5 строк: как понял,
  что сделаешь и какие файлы затронешь, варианты (полный / минимальный). Ждать «да».
  «Делай сразу» / «ASAP» — без подтверждения. Мелочи — сразу.

## ИИ-workflow

Pipeline по ролям — `.workflow/README.md`. Команды-обёртки — `.claude/commands/`:

| Команда | Что делает |
|---|---|
| `/task:new DA-N` | папка задачи `.workflow/tasks/DA-N/` |
| `/role:analyst DA-N` → `planner` → `developer` → `reviewer` → `tester` | стадии, итоги `01-…05-*.md` |
| `/review:mr <ветка \| DA-N>` | ревью чужого PR → `.workflow/reviews/<ID>/review.md` |

Суть ролей — в `.workflow/roles/*.md` (живые промпты: роль повела себя не так — правится
промпт). Итог стадии — решения, а не переписка, в один экран. Прочие файлы задачи — в
`tasks/<ID>/docs/`.

## Скиллы (`.claude/skills/`)

Конвенции кода: `project-conventions`, `flutter-feature-vertical-slice`,
`flutter-bloc-conventions`, `flutter-bloc-testing`, `flutter-data-networking`,
`flutter-error-handling`, `flutter-getit-di`, `flutter-autoroute-navigation`.
Они общие для наших монорепо и отсылают сюда за конкретикой этого проекта:

- **Flutter root** — корень репо. Корневой пакет `daisy_ai` — тонкий shell (`lib/`),
  фичи — `modules/<pkg>`, база — `modules/common_base` и
  `modules/common_base/modules/{navigation,network,tokens}`.
- **Workspace** — `melos.yaml` (`packages: modules/*`, `modules/common_base/modules/*`);
  общие версии зависимостей пинятся в `command.bootstrap.dependencies`.
  Mason-brick'а в этом репо нет: новый модуль — по образцу соседнего.
- **Codegen** — `melos run gen --no-select` (без TTY), при гонке `-c 1`.
  Глобальный melos — **6.3.2** (`fvm dart pub global activate melos 6.3.2`); 7+/8.x
  `melos.yaml` не читают.
- **l10n** — `l10n.yaml` в каждом модуле: `lib/localization/app_en.arb` → класс `L10n`
  (`lib/localization/generated/`), генерится при `fvm flutter pub get` модуля
  (`generate: true`).
- **Базовые типы** — `BaseBloc` (`common_base/lib/bloc/base_bloc.dart`), `Statuses`
  (`bloc/statuses.dart`), `UseCase` / `Result` (`usecases/usecase.dart`), `BaseDiModule`
  (`di/base_di_module.dart`), `Failure` (`network/lib/errors/failure.dart`).
- **Навигация** — `navigation/lib/app_router.dart`, реализации `routes/*_router_impl.dart`,
  гарды — `guards/` (`ai_access_gate.dart`).
- **Flavors** — `Flavor { dev, prod, test }` (`common_base/lib/flavor.dart`),
  `--flavor` у `scripts/build_ipa.sh`.
- Архитектурный канон дополнительно — `.cursor/skills/flutter-melos-clean-architecture/SKILL.md`.

## Команды (кратко, подробно — в `_project.md`)

```bash
fvm flutter pub get                         # только через fvm: глобальный flutter другой версии
melos bootstrap                             # pre-hook tool/melos_pre_bootstrap.sh
melos run gen --no-select                   # codegen
fvm dart format lib test                    # ТОЛЬКО lib test, modules/ целиком не форматировать
fvm flutter analyze --fatal-infos           # критерий: нет новых замечаний в затронутых файлах
fvm flutter test                            # в корне и в каждом затронутом modules/<pkg>
```

Голый `flutter` / `dart` запрещён: перепишет `pubspec.lock` под чужой SDK.

## Облако: ограничения

- **`secrets.json` в облаке нет** (gitignore) и не появится — не создавать, не просить
  вставить в чат. Release-сборки, RevenueCat и всё, что требует `--dart-define-from-file`,
  проверяются локально. Подписи iOS / ASC-ключей в облаке тоже нет.
- **Окружение может быть без FVM/Flutter.** Перед прогоном проверь `fvm --version`;
  нет — так и скажи и не подменяй глобальным flutter. Не можешь прогнать analyze/тесты —
  явно напиши, что не проверено.
- **Нет устройства.** Разрешения, Health, календари, геолокация, R8-сборка — только
  локально; в итогах помечай как «проверить на устройстве».

## Git в этом репо

- `origin` здесь — приватный `navruzaavazova/daisy-dev-private`, а не рабочий репо команды.
- `dev` — база для облачной работы. Рабочие ветки от `dev`: `feature/DA-N` / `bugFix/DA-N`,
  коммиты `[DA-N] <что сделано>` по-русски.
- **Коммиты кода и ИИ-слоя не смешивать.** Правки `.workflow/`, `.claude/`, `CLAUDE.md` —
  отдельными коммитами. Так код переносится в `plusfuture/daisyai-frontend`
  cherry-pick'ом на ветку от `staging` без ИИ-файлов.
- `staging` здесь — зеркало `staging` рабочего репо без ИИ-слоя: от него считают дифф
  роли ревью (`origin/staging`). Может отставать — обновляется только локально.
- Обновление базы: `staging` из рабочего репо пушится сюда и мержится в `dev`
  (локально, где есть оба remote).
- В `plusfuture/daisyai-frontend` из облака ничего не пушить и PR туда не открывать.

## Чувствительное

Никаких реальных данных пользователей (здоровье, календари, финансы, email) и секретов
(`secrets.json`, `REVENUECAT_*`, `.p8`, сертификаты, пароли keystore) — ни в коде, ни в
`.workflow/`, ни в логах прогона, ни в ответах. `DaisyKey.jks`, `google-services.json`,
`GoogleService-Info.plist` лежат в репо исторически — не трогать, не копировать, не
выводить содержимое.
