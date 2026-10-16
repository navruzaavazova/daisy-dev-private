---
name: flutter-feature-vertical-slice
description: >-
  How we build a new feature, module, or vertical slice in our Flutter
  Melos + FVM + Mason monorepos (hamkorbank, homecreditbank, siblings). Load
  this whenever the task is to add a new feature, screen flow, module, or a
  full data→domain→presentation slice — e.g. "add a transfers feature", "new
  module for X", "wire up the deposits screen end to end", or any time you're
  about to scaffold bloc + repository + data source together. Covers the
  scaffold command, the layer layout, where contracts live, build order, and
  the verify tail. Defers per-layer detail to the bloc / data-networking /
  error-handling / di / navigation skills, and exact commands/paths to the
  repo's CLAUDE.md.
---

# Feature vertical slice (our Flutter monorepos)

Build a feature as one vertical slice through data → domain → presentation.
This skill is the order and the wiring; per-layer rules live in the sibling
skills. Read CLAUDE.md first for the exact scaffold command, contracts location,
and codegen command. Apply `project-conventions` throughout (FVM, gen, deps).

## 1. Decide where it lives
- Reusable across features → a workspace path-package.
- App-specific → an in-app module folder under the root package.
- If unsure which, check CLAUDE.md's layout map. Don't put feature logic in the
  app's thin entrypoint shell.

## 2. Scaffold with the Mason feature brick
- Generate with the project's Mason feature brick (command in CLAUDE.md). Do not
  hand-create the folder tree.
- The brick is a starting point, not a finished feature. In some repos it only
  gives `presentation/` (bloc/view/widgets) and you add `data/` + `domain/` +
  mapper + route wiring by hand. Check what it actually produced before assuming.

## 3. Lay out the layers
```
<feature>/
├── data/
│   ├── (dto OR request + response)   @JsonSerializable
│   ├── repository/   <name>_repository_impl.dart   (try/catch → Failure)
│   ├── (data_source OR service_impl) over the Dio wrapper
│   └── mapper/       DTO → domain
├── domain/
│   ├── (entities OR models)
│   ├── repository/   interface
│   └── use_cases/    (only if this module uses them — see step 5)
└── presentation/
    ├── bloc/   <f>_bloc.dart, <f>_event.dart, <f>_state.dart
    ├── (view OR screen)/
    ├── widgets/
    ├── di/     (or a *_di_module — see di skill)
    └── router/ (only if it navigates — see navigation skill)
```
For a multi-feature module: sub-feature folders + a shared `data/` / `domain/`.

## 4. Put contracts in the right place
- The service/repository **interface** and the domain entity/model are the
  contract. They live in the repo's contracts location (a shared-domain package
  or a `*_api` package — see CLAUDE.md), not inside the feature.
- The **implementation** (repository impl, data source / service impl) stays in
  the feature.

## 5. Build bottom-up, then wire
1. DTO / request+response → mapper → data source / repository impl.
2. UseCase **only if the module uses them** — don't add empty pass-throughs.
   If the surrounding module already uses use cases, follow suit; if it doesn't,
   bloc may call the repository/service directly.
3. Bloc on top (see bloc-conventions skill).
4. Page/screen does DI; view does not (see di + navigation skills).
5. Register the new repository/service/bloc in the feature's DI module.
- Per-layer rules: data-networking, error-handling, flutter-bloc-conventions,
  flutter-getit-di, flutter-autoroute-navigation. Don't reinvent them here.

## 6. If the feature has a screen
- Add routing only via the navigation skill's flow (route module / wrapper +
  router interface + impl + app_router). Don't declare routes inside the feature
  module if the repo centralizes them.

## 7. Wire workspace + generate + verify
- New workspace package → declare it and `melos bootstrap` (see
  project-conventions, step 2).
- Run the repo's codegen command after adding freezed/json/route/DI code.
- Then analyze + format, and run tests if logic changed. Report failures.
