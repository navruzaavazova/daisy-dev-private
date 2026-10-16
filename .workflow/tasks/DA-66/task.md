# DA-66: CI/CD релизной ветки release/1.0.0 + подтягивание staging

## Статус
- [x] 01 Анализ → `01-analysis.md`
- [x] 02 План → `02-plan.md`
- [ ] 03 Разработка → `03-dev-notes.md`
- [ ] 04 Ревью → `04-review.md`
- [ ] 05 Тестирование → `05-testing.md`

## Описание
Подтянуть `staging` в `release/1.0.0`, вернуть в CI проверку codegen и тесты модулей, добиться
зелёного run и билда в TestFlight (номер ≥ 23 через `BUILD_NUMBER_OFFSET`). Ветка `bugFix/DA-66`
от `release/1.0.0`, после релиза — back-merge в `staging`. Только iOS.

## Ссылки
- Jira: <url DA-66>
- Figma / дока: <url>

## Файлы
- `docs/` — отчёты, схемы, презентации, тексты для Jira (в корне папки — только итоги стадий)
