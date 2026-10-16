---
name: project-conventions
description: >-
  Conventions and command discipline for our Flutter Melos + FVM + Mason
  monorepos (hamkorbank, homecreditbank, and siblings). Load this whenever
  working inside one of our Flutter banking monorepos — before running any
  flutter / dart / melos / mason command, adding or wiring a workspace package,
  running code generation, editing pubspec or dependencies, or deciding where
  new code should live. Trigger it even when the user only says "add a package",
  "run the build", "regenerate", or "bump X" without mentioning conventions.
  This skill holds the cross-project rules; the exact Flutter root path and the
  exact codegen command for the current repo live in that repo's CLAUDE.md —
  read it first.
---

# Project conventions (our Flutter monorepos)

Non-negotiable rules for our repos. They are project-agnostic; per-project
specifics (Flutter root, package name, exact gen command, flavors) live in the
repo's CLAUDE.md. Read CLAUDE.md first, then apply these.

## 0. Orient before acting
- Read the repo's CLAUDE.md for: Flutter root, root package name, exact codegen
  command, l10n command, flavors. Do not assume — roots differ (one repo roots
  at git root, another at `src/`).
- Run every `flutter` / `dart` command through **FVM**: `fvm flutter …`,
  `fvm dart …`. Never call bare `flutter`/`dart`.
- Run all melos/mason commands from the Flutter root named in CLAUDE.md.

## 1. Where code goes
- New feature code lives in a workspace module, never in the root app's thin
  entrypoint shell. If unsure which directory, check CLAUDE.md's layout map.
- A workspace path-package (own `pubspec.yaml` + `name:`) is imported as
  `package:<name>/…`. An in-app feature folder is imported via the root
  package. Confirm which kind you're in before adding imports — don't mix them.

## 2. Adding a workspace package
1. Create it with the project's Mason module brick (see CLAUDE.md), not by hand.
2. Declare it in the workspace list (root `pubspec.yaml` `workspace:` and/or the
   repo's `modules_paths` — whichever that repo uses).
3. Add it as a `path:` dependency wherever it's referenced.
4. Run `melos bootstrap` from the Flutter root.

## 3. Code generation discipline
- Generate with the repo's melos gen command from CLAUDE.md. Prefer the scoped
  form when the repo has one (per-package gen) over a global gen.
- Do not invent a gen command. If global gen is disabled in `melos.yaml`, it is
  disabled on purpose — use the scoped command.
- After editing anything codegen-backed (freezed, json_serializable, routes,
  DI), run gen before analyze. Routes and DI may need their own scoped gen runs.

## 4. Never edit generated files
- Treat as read-only outputs: `*.g.dart`, `*.freezed.dart`, `*.gr.dart`,
  `*.mapper.dart`, `app_router.gr.dart`, `*GeneratedPluginRegistrant*`.
- To change them, edit the source and re-run gen. If a fix seems to require
  hand-editing a generated file, the source or the gen config is wrong.

## 5. Dependencies are pinned — don't disturb them
- Never run `pub upgrade` / `flutter pub upgrade`. These repos carry deliberate
  `dependency_overrides`; upgrading breaks them.
- Don't add, remove, or bump a dependency unless the task is explicitly about
  that. Don't "tidy" pubspec during unrelated work.

## 6. Don't refactor or reformat on the side
- Make the change the task asks for. No drive-by renames, reformatting, or
  restructuring of files you didn't need to touch.
- Format only via the repo's formatter command (e.g. `melos format`), not ad-hoc
  `dart format` with a different line length.

## 7. Before you call it done
- Run the repo's analyze command (`melos analyze` or `fvm flutter analyze`) and
  the format command. Fix what they report.
- Run tests if the task touched logic (command in CLAUDE.md / the testing
  skill). Report failures honestly with output.
