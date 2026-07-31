---
name: flutter-melos-clean-architecture
description: >-
  Scaffold and extend Flutter Melos monorepos with clean architecture: thin app
  shell, feature packages, vertical slices (data/domain/presentation/di), get_it
  BaseDiModule composition root, BLoC + freezed, auto_route navigation package,
  and cross-module signals. Use when creating a new Flutter monorepo, adding a
  module or feature slice, wiring DI in CoreDiModule, connecting modules without
  cycles, or when the user asks for project structure / architecture conventions
  like daisy_ai / hamkorbank-style Melos apps.
---

# Flutter Melos clean architecture

Portable layout used by Daisy AI and sibling Melos + FVM monorepos. Apply when
scaffolding a new app or adding features. Prefer FVM for all flutter/dart commands.

## 1. Root = thin shell

```
app/
├── melos.yaml              # workspace, pinned deps, gen/format scripts
├── pubspec.yaml            # path deps to modules + native plugins (direct!)
├── lib/
│   ├── main.dart           # → initializeApp(flavor)
│   ├── bootstrap.dart      # binding, Firebase/SDK, BaseDiModule.initDi, runApp
│   ├── app.dart            # DiScope + MultiBlocProvider + MaterialApp.router
│   └── core_di_module.dart # composition root
├── ios/ / android/
├── modules/
└── secrets.json            # --dart-define-from-file (gitignored)
```

**Never** put business logic in root `lib/`.

## 2. Packages under `modules/`

```
modules/
├── common_base/            # BaseBloc, UseCase, BaseDiModule, design system
│   └── modules/
│       ├── navigation/     # AppRouter + *RouterImpl (auto_route)
│       ├── network/        # Dio, ApiService, Failure, signals
│       └── tokens/         # secure storage / refresh
├── auth/
├── account/
├── main/                   # home / tabs
└── <feature>/
```

### Dependency direction (acyclic)

```
feature  →  common_base | network | navigation | tokens
feature  ↛  feature
shell    →  all modules
```

Cross-feature reactions go through **signals** in `network`, not through
importing another feature package.

## 3. Vertical slice

```
modules/<package>/lib/<feature>/
├── <feature>.dart
├── di/<feature>_di_module.dart
├── data/
│   ├── data_source/          # remote / local
│   ├── dto/request|response  # @JsonSerializable
│   ├── mapper/               # DTO → domain
│   └── repository/           # *_repository_impl.dart
├── domain/
│   ├── model/
│   ├── repository/           # abstract interface
│   └── use_case/
└── presentation/
    ├── bloc/                 # *_bloc, *_event, *_state (+ freezed)
    ├── view/
    ├── widgets/
    └── router/               # abstract *Router only
```

Build bottom-up: DTO → mapper → data source → repo impl → use case → bloc →
screen → DI module → route.

## 4. DI (get_it + BaseDiModule)

```dart
// Feature
class XxxDiModule extends BaseDiModule {
  const XxxDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<XxxRepository>(() => XxxRepositoryImpl(...));
    getIt.registerFactory<XxxUseCase>(() => XxxUseCase(...));
    getIt.registerFactory<XxxBloc>(() => XxxBloc(...)); // or lazySingleton if app-wide
  }
}

// Core (only place that wires feature modules)
class CoreDiModule extends BaseDiModule {
  @override
  void initModule(GetIt getIt) {
    // infra first (Dio, ApiService, signals…)
    const XxxDiModule().initModule(getIt);
  }
}
```

Rules:
- Resolve (`get` / `DiGetter`) **only at the edge**: `app.dart`, route wrapper, screen `create`.
- Blocs/services take deps via **constructor** — never `GetIt` inside a bloc.
- Register against the **interface**, not the impl.
- App-wide bloc: `lazySingleton` + `BlocProvider(lazy: false)`.
- Per-screen bloc: `factory`.

## 5. Cross-module signals

```dart
// network/services/user_session_signal.dart (example)
class UserSessionSignal {
  int? get currentUserId;
  Stream<int?> get stream;
  void notify(int? userId); // dedupe same id
}
```

- Publisher (e.g. account repo / logout use case) → `signal.notify(...)`.
- Consumer (e.g. subscription bloc) → subscribe in constructor via `BaseBloc.subs`.
- Same pattern as `MutationSignal` for backend writes.
- Do **not** glue blocs with `BlocListener` in the shell across modules.

## 6. Presentation

| Concern | Convention |
|---------|------------|
| State | BLoC only (`BaseBloc`), never Cubit |
| State shape | freezed + `Statuses` + optional `Failure` |
| Events | abstract/sealed base + concrete classes |
| Async | `result.fold(onFailure:, onSuccess:)` |
| Navigation | abstract `*Router` in feature; `*RouterImpl` in `navigation` |
| Errors | map to `Failure` in data layer; bloc does not catch Dio |

## 7. Bootstrap order

```
main → bootstrap:
  WidgetsFlutterBinding
  CoreDiModule + await BaseDiModule.initDi / allReady if needed
  Firebase / third-party SDK configure
  runApp(App(coreDiModule))

App:
  DiScopeWidget
  MultiBlocProvider (app-wide blocs)
  MaterialApp.router(AppRouter)
```

## 8. Stack pins (melos)

- FVM Flutter SDK
- Melos workspace
- get_it + BaseDiModule
- flutter_bloc + freezed
- auto_route (routes only in navigation)
- dio + Talker
- build_runner scoped per package (`melos gen` / package filter)

Native plugins that call platform channels must be **direct** deps of the **root**
`pubspec.yaml` (transitive from a module is not enough) + `pod install` / Gradle sync.

## 9. New feature checklist

- [ ] Package under `modules/` (or subfolder of existing package)
- [ ] Vertical slice: data / domain / presentation / di
- [ ] `XxxDiModule` registered in `CoreDiModule`
- [ ] Abstract router + impl in `navigation` + route in `AppRouter`
- [ ] App-wide state → `BlocProvider` in `app.dart` (`lazy: false` if must listen at start)
- [ ] Cross-module side effects → signal in `network`
- [ ] Native plugin → root pubspec + iOS pods / Android
- [ ] Scoped codegen + analyze

## 10. Anti-patterns

- Business logic in root `lib/`
- Feature A imports Feature B
- `GetIt` / `context.read` of another module's bloc for orchestration
- Configuring SDKs in bootstrap without identity when identity comes from profile/session
- Forgetting `lazy: false` for app-wide listeners that nobody `watch`es
- Hand-editing `*.freezed.dart` / `*.g.dart` / `*.gr.dart`
- `pub upgrade` / bumping pinned melos deps casually

## Related skills

When implementing layers, also load sibling skills if available:
- `flutter-feature-vertical-slice`
- `flutter-getit-di`
- `flutter-bloc-conventions`
- `flutter-autoroute-navigation`
- `flutter-data-networking`
- `project-conventions`
