#!/usr/bin/env bash
#
# Проверка: сгенерённый код в modules/ актуален (CI — джоб codegen).
#
# Сравниваем без учёта формата. В репо сгенерённое лежит в разной ширине:
# build_runner пишет в 80 колонок, а `melos run format` переформатирует всё в 120.
# Поэтому и закоммиченное, и свежесгенерённое приводим к одной ширине и сравниваем
# уже их — ловим устаревший код, а не разницу переносов.
#
# Локально: запускать на чистом по сгенерённому дереве (иначе скрипт откажется).
# Индекс и рабочее дерево по сгенерённым файлам в конце возвращаются к HEAD.
set -euo pipefail

cd "$(dirname "$0")/.."

GEN=('modules/*.g.dart' 'modules/*.freezed.dart' 'modules/*.gr.dart' 'modules/*.gen.dart')

if ! git diff --quiet HEAD -- "${GEN[@]}"; then
  echo "Есть незакоммиченные правки в сгенерённых файлах — закоммить или откати их перед проверкой." >&2
  exit 2
fi

restore() {
  git reset -q -- "${GEN[@]}"
  git checkout -q -- "${GEN[@]}"
  git ls-files -z --others --exclude-standard -- "${GEN[@]}" | xargs -0 rm -f
}
trap restore EXIT

normalize() {
  git ls-files -z --cached --others --exclude-standard -- "${GEN[@]}" \
    | xargs -0 fvm dart format -l 120 > /dev/null
}

# Эталон — закоммиченное в единой ширине — кладём в индекс.
normalize
git add -- "${GEN[@]}"

melos run gen --no-select

normalize

# Рабочее дерево против эталона: изменённые, удалённые и новые файлы.
CHANGED="$(git diff --name-status -- "${GEN[@]}"; git ls-files --others --exclude-standard -- "${GEN[@]}" | sed 's/^/A\t/')"
if [ -n "$CHANGED" ]; then
  echo "$CHANGED"
  git diff -- "${GEN[@]}" | head -200
  echo "::error::Сгенерённые файлы устарели — прогони melos run gen --no-select и закоммить результат."
  exit 1
fi

echo "Сгенерённый код актуален."
