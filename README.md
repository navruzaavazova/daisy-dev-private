<div align="center">

# 🌼 DAISY AI

**A life-balance planner with a voice-first AI assistant.**
Plan tasks, events and goals across the spheres of your life (Work, Family, Health, Finance, Rest)
and see how balanced your week really is.

![Flutter](https://img.shields.io/badge/Flutter-3.35-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20Android-lightgrey)
![State](https://img.shields.io/badge/state-BLoC-blueviolet)
![Monorepo](https://img.shields.io/badge/monorepo-Melos-orange)
![License](https://img.shields.io/badge/license-proprietary-red)

</div>

> [!NOTE]
> This is a private mirror of the `plusfuture/daisyai-frontend` mobile client. The backend is developed
> by a separate team and is not part of this repository.

---

## Table of contents

- [Screenshots](#screenshots)
- [What is DAISY AI](#what-is-daisy-ai)
- [Features](#features)
- [Tech stack](#tech-stack)
- [Architecture](#architecture)
  - [Big picture](#big-picture)
  - [Module map](#module-map)
  - [Anatomy of a feature module](#anatomy-of-a-feature-module)
  - [State management](#state-management)
  - [Dependency injection](#dependency-injection)
  - [Navigation](#navigation)
  - [Networking & error handling](#networking--error-handling)
  - [Flow engine: voice → structured action](#flow-engine-voice--structured-action)
  - [App start-up](#app-start-up)
- [Getting started](#getting-started)
- [Code generation & localization](#code-generation--localization)
- [Testing](#testing)
- [CI/CD & releases](#cicd--releases)
- [Project structure](#project-structure)
- [Conventions](#conventions)
- [AI-assisted workflow](#ai-assisted-workflow)
- [Known limitations & tech debt](#known-limitations--tech-debt)

---

## Screenshots

> Screens are shown with demo data.

<table>
  <tr>
    <th>Welcome</th>
    <th>Home: daily summary & spheres</th>
    <th>Voice assistant</th>
  </tr>
  <tr>
    <td><img src=".github/readme/01-welcome.png" width="250" alt="Welcome screen"></td>
    <td><img src=".github/readme/02-home.png" width="250" alt="Home screen with daily summary and life spheres"></td>
    <td><img src=".github/readme/03-voice.png" width="250" alt="Voice assistant"></td>
  </tr>
  <tr>
    <th>Work: weekly progress & tasks</th>
    <th>Health: vitals & activity</th>
    <th>Finance: savings goals</th>
  </tr>
  <tr>
    <td valign="top"><img src=".github/readme/04-work.png" width="250" alt="Work sphere with weekly progress and task list"></td>
    <td valign="top"><img src=".github/readme/05-health.png" width="250" alt="Health sphere with vitals and activity"></td>
    <td valign="top"><img src=".github/readme/06-finance.png" width="250" alt="Finance sphere with savings goals"></td>
  </tr>
  <tr>
    <th>Family: relationships & events</th>
    <th>Relaxation: life-balance dashboard</th>
    <th></th>
  </tr>
  <tr>
    <td valign="top"><img src=".github/readme/07-family.png" width="250" alt="Family sphere with activity, relationships and upcoming events"></td>
    <td valign="top"><img src=".github/readme/08-relaxation.png" width="250" alt="Relaxation dashboard with life balance chart"></td>
    <td></td>
  </tr>
</table>

---

## What is DAISY AI

DAISY AI is an iOS and Android app that helps people keep their life **in balance**. Everything the
user does (a task, a meeting, a workout, a savings goal) belongs to a *sphere of life*. The app tracks
how time and effort are spread across the spheres and shows the balance on a single dashboard.

The main interaction is the **AI assistant**. The user holds the mic button and says something like
*"Meet Amanda at the coffee shop tomorrow at 6 pm"*. The app transcribes the phrase, works out the
intent and its fields, opens the matching flow with those fields already filled in, and asks only
for what is still missing.

| Sphere | What the user does there |
|---|---|
| 💼 **Work & Study** | Tasks, priorities, deadlines, focus time |
| 👨‍👩‍👧 **Family & Relationships** | People, groups, meetings, shared events |
| ❤️ **Health & Sports** | Activities, health records, wearables and health-platform sync |
| 💰 **Finance** | Savings goals, budgets, progress tracking |
| 🌿 **Leisure & Relaxation** | Hobbies, rest and relaxation activities |

## Features

- **Voice-first AI assistant.** Speech is transcribed, classified into an intent and turned into a
  pre-filled step-by-step flow, with a confirmation sheet before anything is saved.
- **AI insights.** Personalized recommendations based on the user's activity, with free-tier usage
  limits and Pro unlimited access.
- **Dashboard & home summary.** Daily stats, balance across spheres and a summary that refreshes
  after every change.
- **Actions.** Tasks, activities and events with categories, sub-categories and statistics.
- **Calendars.** Reads and writes events in Google Calendar and the system calendar (Apple / Android).
  Tasks can be mirrored into the calendar.
- **Health integrations.** Apple Health, Google Fit / Health Connect, Garmin, WHOOP and Bluetooth
  LE devices.
- **Reports.** Period reports with PDF export and sharing.
- **Notifications.** Local reminders and push notifications through FCM.
- **Subscriptions.** Paywall and entitlements through RevenueCat, with AI access gated by
  subscription status.
- **Auth.** Email sign-up and sign-in, Google, Apple, password recovery and onboarding.

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter **3.35.0** (pinned with FVM), Dart 3 |
| Monorepo | **Melos 6.3.2** with 19 local packages; shared dependency versions are pinned in `melos.yaml` |
| State | `flutter_bloc` (BLoC only, no Cubits) + `freezed` states + sealed events |
| DI | `get_it`, organized into `BaseDiModule` modules |
| Navigation | `auto_route` 10 + guards |
| Networking | `dio` with auth and mutation interceptors, and `talker` logging |
| Serialization | `json_serializable`, `freezed` |
| Backend / infra | Firebase (Core, Auth, Crashlytics, Analytics, Messaging) |
| Payments | RevenueCat (`purchases_flutter`, `purchases_ui_flutter`), Stripe, `pay` |
| Platform | `health`, `device_calendar`, `flutter_blue_plus`, `record`, `permission_handler`, `flutter_local_notifications` |
| UI | `flutter_screenutil`, `flutter_svg`, `liquid_glass_renderer`, `shimmer`, `flutter_slidable` |
| Reports | `pdf`, `share_plus`, `flutter_file_dialog` |
| Testing | `flutter_test`, `bloc_test`, `mocktail` |
| CI/CD | GitHub Actions to TestFlight |

---

## Architecture

The app follows **feature-first Clean Architecture** inside a **Melos monorepo**. The root package
is a thin shell. All product code lives in packages under `modules/`. Each feature is a vertical
slice with `data`, `domain`, `presentation` and `di` layers.

### Big picture

```mermaid
flowchart TB
    subgraph SHELL["📱 App shell — lib/"]
        direction LR
        M["main.dart"] --> B["bootstrap.dart"] --> A["app.dart"]
        CDI["CoreDiModule<br/>(composition root)"]
    end

    subgraph NAV["🧭 navigation"]
        R["AppRouter<br/>*RouterImpl · AiAccessGate"]
    end

    subgraph FEAT["🧩 Feature modules"]
        direction LR
        F1["auth · account · main"]
        F2["actions · calendars · notification"]
        F3["ai_assistant · flow_engine"]
        F4["work_study · family_relationships<br/>finance · health_sports · leisure_relaxation"]
        F5["reports · subscription"]
    end

    subgraph CORE["🧱 Core"]
        direction LR
        CB["common_base<br/>BaseBloc · UseCase/Result · DI · design system"]
        NET["network<br/>Dio · interceptors · Failure · signals"]
        TOK["tokens<br/>token storage & refresh"]
    end

    API[("DAISY REST API<br/>/api/v1/…")]
    EXT[("Firebase · RevenueCat<br/>Health · Calendars · BLE")]

    SHELL --> NAV --> FEAT --> CORE
    SHELL --> FEAT
    NET --> API
    FEAT -.-> EXT
```

**Dependency rule:** dependencies point *down*. Feature modules depend on core packages, and only
the shell and `navigation` see every feature. Modules do not call each other's blocs to react to
events. Cross-module reactions go through **signals** in the `network` leaf package
(`MutationSignal`, `UserSessionSignal`).

### Module map

| Package | Responsibility |
|---|---|
| `common_base` | Base types (`BaseBloc`, `Statuses`, `UseCase`/`Result`, `BaseDiModule`, `DiScopeWidget`), design system and themes, shared services, `Endpoints`, `Flavor` |
| `common_base/modules/network` | `ApiService` over Dio, `AuthInterceptor`, `MutationInterceptor`, the sealed `Failure` hierarchy, `NetworkErrorHandler`, `CrashReporter`, cross-module signals |
| `common_base/modules/tokens` | Token DTOs, remote data source and `TokenRepository` with single-flight refresh; the tokens themselves are kept in secure storage provided by `common_base` |
| `common_base/modules/navigation` | `AppRouter` (auto_route), router implementations for every feature, route wrappers, `AiAccessGate` guard |
| `auth` | Splash, start, onboarding, sign-in and sign-up, social auth (Google / Apple), forgot password |
| `account` | Profile, edit profile, account options, help & support |
| `main` | Home, dashboard, home summary, global blocs, flow-engine bootstrap |
| `actions` | Tasks, activities, events, categories, statistics |
| `calendars` | System calendar and Google Calendar integration |
| `ai_assistant` | Voice assistant, AI insights, AI usage limits and entitlements |
| `flow_engine` | A finite-state machine that turns an intent into a guided, multi-step flow (see [below](#flow-engine-voice--structured-action)) |
| `work_study` | Work & Study sphere |
| `family_relationships` | People, groups, interactions |
| `finance` | Savings goals, budgets, progress |
| `health_sports` | Health records; Apple Health, Google Fit, Garmin, WHOOP and Bluetooth device connections |
| `leisure_relaxation` | Leisure and relaxation sphere |
| `reports` | Reports and PDF export |
| `subscription` | RevenueCat paywall, plans, subscription status |
| `notification` | Local and push notifications |

### Anatomy of a feature module

Each feature package is split into vertical slices, and each slice owns its layers. Example from
`modules/finance`:

```text
modules/finance/
├── lib/
│   ├── finance.dart                     # public API of the package (barrel)
│   ├── localization/                    # app_en.arb → generated L10n
│   └── money/                           # one vertical slice
│       ├── data/
│       │   ├── data_source/             # remote data source over ApiService
│       │   ├── repository/              # *RepositoryImpl: DTO → domain, errors → Failure
│       │   └── di/                      # FinanceGoalsDiModule (get_it registrations)
│       ├── domain/
│       │   ├── models/                  # freezed domain models
│       │   └── repository/              # abstract repository contracts
│       └── presentation/
│           ├── bloc/                    # BLoC + freezed state
│           ├── router/                  # abstract MoneyRouter (impl lives in navigation)
│           ├── view/                    # screens
│           └── widgets/                 # slice-local widgets
├── test/                                # mirrors lib/
├── l10n.yaml
└── pubspec.yaml
```

A request travels through the layers like this:

```mermaid
flowchart LR
    UI["Screen"] -- event --> BLOC["BLoC"]
    BLOC -- call --> UC["UseCase / Repository<br/>(domain contract)"]
    UC --> REPO["RepositoryImpl<br/>(data)"]
    REPO --> DS["RemoteDataSource"]
    DS --> API["ApiService (Dio)"]
    API -- DTO --> DS
    REPO -- "Result#lt;Failure, Model#gt;" --> BLOC
    BLOC -- "state (Statuses + data + Failure?)" --> UI
```

### State management

- **BLoC only.** Every bloc extends `BaseBloc<E, S>`, which closes stream subscriptions and controllers
  in `close()`.
- **Events** are `sealed` classes and are handled by private `_onX` methods.
- **States** are `freezed` and carry a `Statuses` value (`initial | loading | success | error`), the
  data and an optional `Failure`.
- **Async results** come back as `Result<Failure, T>` and are consumed with
  `result.fold(onFailure: …, onSuccess: …)`. Blocs never catch Dio exceptions themselves.
- **Lifetime.** App-wide blocs are `lazySingleton`s provided at the root with `MultiBlocProvider`.
  Screen blocs are `factory` registrations created by the screen.

### Dependency injection

- Every slice exposes an `XxxDiModule extends BaseDiModule` that registers implementations
  **by interface**.
- `lib/core_di_module.dart` is the **composition root**. It wires `AppRouter`, `Talker`, Dio
  (base URL chosen by `Flavor`), the API service, tokens and all feature modules.
- **Dependencies are resolved only at the edges**: `app.dart`, route wrappers and a screen's
  `create`. Blocs and services receive their dependencies through constructors, which keeps them
  testable with plain mocks.

### Navigation

- `auto_route` with a single `AppRouter` in the `navigation` package.
- **Router-per-feature abstraction.** A feature knows only its abstract `XxxRouter`, for example
  `MoneyRouter`. The concrete `XxxRouterImpl` lives in `navigation/lib/routes/`, so features stay
  unaware of each other's routes.
- **Guards.** `AiAccessGate` runs before every AI interaction. It checks Pro status locally first,
  then the remaining free AI quota on the backend, and opens the paywall when the quota is used up.
  A backend `429` is still handled in the screen as a `RateLimitFailure`, so the gate gives early
  feedback but is not the final authority.

### Networking & error handling

```mermaid
flowchart LR
    REQ["Request"] --> AI["AuthInterceptor<br/>adds the access token,<br/>refreshes it proactively if expired"]
    AI --> MI["MutationInterceptor<br/>successful POST/PUT/PATCH/DELETE<br/>→ MutationSignal"]
    MI --> TL["TalkerDioLogger<br/>(debug only)"]
    TL --> BE[("Backend")]
    BE -- error --> NEH["NetworkErrorHandler<br/>401 → refresh → retry<br/>maps errors to Failure"]
```

- **`Failure` is a sealed hierarchy** (`ServerFailure`, `RateLimitFailure`, `NoConnectionFailure`,
  `InvalidRefreshTokenFailure`, …), so the UI handles every case exhaustively. Errors are mapped to `Failure` in the data layer.
- **Token refresh** happens in two places. It runs proactively in `AuthInterceptor` before the
  request is sent, and reactively on `401` in `NetworkErrorHandler`. `TokenRepository` uses a
  single-flight refresh, so parallel requests trigger only one refresh call.
- **`MutationSignal`** is how the home summary stays fresh. Records created by voice or text are
  written by the backend (`/assistant/voice-crud/`, `/assistant/text-crud/`) and never pass through
  a client repository. Hooking the HTTP layer catches every mutation regardless of where it came
  from.
- **Crash reporting.** All uncaught errors from Flutter, the platform and the guarded zone go to
  Crashlytics through a `CrashReporter` abstraction. In release builds a widget that throws during
  `build()` renders a friendly fallback instead of the grey error box.

### Flow engine: voice → structured action

`flow_engine` turns free-form input into a validated record. Each category (tasks, social meetings,
finance goals, relaxation) is described declaratively by a `FlowDefinition<D extends FlowData>`:

```dart
abstract class FlowDefinition<D extends FlowData> {
  CategoryId get categoryId;
  List<FlowStep> get steps;
  D get initialData;
  D withDefaults(D preseeded);                         // defaults for the voice-seeded path
  D onStepCompleted(FlowStep step, D current, Object payload);
  FlowStep? nextStep(FlowStep current, D data);        // transition function
  FlowStep? recoveryFor(FlowStep failedStep, D data);  // where to go on failure
  StepConfig configFor(FlowStep step, D data);
  String? validate(FlowStep step, D current, Object payload) => null;
  bool get requiresConfirmation => true;
}
```

A generic `FlowBloc<D>` runs the definition. Step widgets come from a `StepRegistry`, and a
`FlowSubmitter` persists the result. Adding a new category means writing a definition, its step
widgets and a submitter. The engine itself does not change.

```mermaid
sequenceDiagram
    actor U as User
    participant L as Listening shell
    participant AB as AiBridgeService
    participant BE as Backend /ai/*
    participant IR as IntentRouter
    participant FB as FlowBloc#lt;D#gt;
    participant S as FlowSubmitter

    U->>L: hold mic & speak
    L->>AB: transcribe(audio)
    AB->>BE: POST /ai/transcribe
    BE-->>L: transcript
    L->>AB: extract intent
    AB->>BE: POST /ai/complete (daisy_intent)
    BE-->>L: IntentResult (category + fields)
    L->>IR: route(intent)
    IR-->>L: StartPreseeded | StartFresh | RetryVoice
    L->>FB: start with pre-seeded data
    loop until required fields are filled
        FB-->>U: next step widget
        U->>FB: answer (tap or voice, per-step AI extraction)
    end
    FB-->>U: confirmation sheet
    U->>FB: confirm
    FB->>S: submit(data)
    S->>BE: create record
```

Design decisions:

- **No made-up values.** If per-step AI extraction fails, the step returns `null` and the user picks
  the value by hand.
- **Type-safe polymorphism.** `IntentRouter` returns closures that build a concrete
  `FlowBloc<MeetingData>` and expose it as `FlowBloc<FlowData>`. This avoids the generic
  contravariance trap that would otherwise crash on the first event.
- **Mockable AI.** `WhisperService` and `IntentExtractor` are interfaces with backend and mock
  implementations, so flows can be tested without the network.

### App start-up

```mermaid
flowchart LR
    Z["runZonedGuarded"] --> BIND["WidgetsFlutterBinding<br/>+ portrait lock"]
    BIND --> FB["Firebase.initializeApp"]
    FB --> CR["Crashlytics handlers<br/>(Flutter + Platform + Zone)"]
    CR --> DI["BaseDiModule.initDi(CoreDiModule)"]
    DI --> FE["FlowEngineBootstrap.initialize"]
    FE --> RUN["runApp(App)"]
```

Firebase starts **before** DI because `CoreDiModule` wires `CrashReporter` to Crashlytics. The whole
bootstrap runs inside one guarded zone to avoid Flutter's zone-mismatch assertion.

---

## Getting started

### Prerequisites

- [FVM](https://fvm.app). The project is pinned to **Flutter 3.35.0** in `.fvmrc`.
- Melos **6.3.2**, activated globally with FVM's Dart. Melos 7+ and 8.x don't read this
  `melos.yaml`.
- Xcode 26.x with CocoaPods for iOS, and Android Studio with an SDK for Android.

> [!WARNING]
> Always use `fvm flutter` and `fvm dart`. A global Flutter of a different version rewrites
> `pubspec.lock` and breaks the build.

### Setup

```bash
fvm install                                    # installs the pinned SDK
fvm dart pub global activate melos 6.3.2
melos bootstrap                                # pub get in all packages (+ pre-bootstrap hook)
melos run gen --no-select                      # build_runner across packages, dependency-ordered
```

### Secrets

Runtime keys are passed with `--dart-define-from-file`. Create `secrets.json` in the repo root. The
file is git-ignored and must never be committed.

```json
{
  "REVENUECAT_IOS_API_KEY": "<your key>"
}
```

Without it the app still runs, but the RevenueCat SDK stays unconfigured and the paywall won't
appear.

### Run

```bash
fvm flutter run --dart-define-from-file=secrets.json
```

`Flavor` (`dev | prod | test`) is set in Dart and selects the backend base URL. `lib/main.dart`
starts with `Flavor.prod`.

---

## Code generation & localization

| What | How |
|---|---|
| `freezed`, `json_serializable`, `auto_route` | `melos run gen --no-select`. Runs in dependency order, because `navigation` reads the generated files of other packages. If a race occurs, use `-c 1`. |
| Localization | Each module has `l10n.yaml` and `lib/localization/app_en.arb`. The `L10n` class is generated on `fvm flutter pub get`. |
| Assets | `flutter_gen_runner`, run as part of `gen` |

Never edit generated files (`*.g.dart`, `*.freezed.dart`, `*.gr.dart`) by hand. CI fails if the
committed generated code is out of date (`tool/check_codegen.sh`).

## Testing

```bash
fvm flutter test                 # root package
melos run test --no-select       # every module that has a test/ directory
```

- Unit tests, `bloc_test` tests and widget tests, with mocks from **mocktail**.
- Tests mirror the `lib/` path inside their own package.
- About 55 test files cover the flow engine, reports, health, auth, AI assistant, network and
  tokens. `tokens` also has an integration test for the full token auth flow.

## CI/CD & releases

```mermaid
flowchart LR
    PR["PR / push"] --> CI
    subgraph CI["ci.yml"]
        direction TB
        S["Format · Analyze · Test<br/>(ubuntu)"]
        G["Codegen up to date<br/>(ubuntu)"]
        MT["Module tests<br/>(ubuntu)"]
        IOS["iOS build, no codesign<br/>(macOS, release PRs only)"]
    end
    REL["push release/x.y.z"] --> TF
    subgraph TF["ios-testflight.yml"]
        direction TB
        C["reuse ci.yml checks"] --> BUILD["build IPA<br/>scripts/build_ipa.sh"] --> UP["upload to TestFlight<br/>+ git tag"]
    end
```

- **iOS.** Pushing a `release/1.4.0` branch triggers an automatic TestFlight build. The version is
  taken from the branch name. The job runs on `macos-26` with Xcode 26.5, which Apple requires for
  the iOS 26 SDK.
- **Android.** Testers receive a locally built release APK:
  `fvm flutter build apk --release --dart-define-from-file=secrets.json`.
- The macOS runners cost about 10× more, so the iOS compile check runs only on PRs into
  `release/**`.

---

## Project structure

```text
.
├── lib/                       # thin app shell: main → bootstrap → app, CoreDiModule
├── modules/
│   ├── common_base/           # core: base types, design system, DI, endpoints
│   │   └── modules/
│   │       ├── navigation/    # AppRouter, *RouterImpl, guards
│   │       ├── network/       # Dio, interceptors, Failure, signals
│   │       └── tokens/        # auth tokens
│   ├── auth/  account/  main/  actions/  calendars/  notification/
│   ├── ai_assistant/  flow_engine/  reports/  subscription/
│   └── work_study/  family_relationships/  finance/  health_sports/  leisure_relaxation/
├── test/                      # root package tests
├── tool/                      # melos hooks, codegen check
├── scripts/build_ipa.sh       # release IPA build (local / CI)
├── .github/workflows/         # ci.yml, ios-testflight.yml
├── melos.yaml                 # workspace + pinned shared dependency versions
└── .fvmrc                     # Flutter SDK pin
```

## Conventions

- **Dependencies are pinned exactly** in `melos.yaml`. Version bumps are deliberate, never
  done "along the way" in another change.
- A **native plugin** that uses a platform channel must be a *direct* dependency of the root
  `pubspec.yaml`, not just a transitive one from a module.
- **UI strings** come only from the module's ARB file. Colors and text styles come only from the
  theme (`context.themes`) and `design_system/ui_components`.
- **Every screen has loading, error and empty states.** Errors are shown through `Failure`, never
  through a blank screen.
- **Every permission** (calendar, Health, notifications, microphone, location) handles denial and
  permanent denial, with a link to the system settings.
- **Sensitive data** (health, calendar, finance, voice) is never logged raw. Tokens and keys are
  never logged.
- **Formatting.** Run `fvm dart format lib test`, as CI does.
- **Git.** Branches are named `feature/DA-N` or `bugFix/DA-N` and are cut from `staging`. Commit
  messages follow `[DA-N] <what changed>`. PRs are merged into `staging` with a merge commit.

## AI-assisted workflow

The `dev` branch of this private mirror adds an AI layer on top of `staging`. It is used to work on
the project from Claude Code, locally or in the cloud, with the same context.

- `CLAUDE.md` is the entry point and holds the project rules.
- `.claude/skills/` contains code-convention skills: vertical slice, BLoC, testing, data and
  networking, error handling, DI and navigation.
- `.workflow/` is a role-based pipeline (analyst → planner → developer → reviewer → tester). Each
  stage writes a short summary file into `.workflow/tasks/DA-N/`.
- `.claude/commands/` contains thin wrappers: `/task:new`, `/role:*` and `/review:mr`.

AI-layer changes are always committed separately from code changes. Code commits can then be
cherry-picked into the team repository without them.

## Known limitations & tech debt

- `flutter analyze` is **not blocking** in CI yet. There are about 15 warnings, many in generated
  files, and about 110 infos, mostly deprecations.
- CI triggers on PRs into `main`, `develop` and `release/**`, but not into `staging`. A green check
  does not replace running the checks locally.
- The UI is **English only** for now (`app_en.arb`).
- Some feature packages still depend on other features (for example, `finance` depends on
  `actions` and `ai_assistant`), and `common_base` depends on `actions` and `notification`. The
  target is a strict "feature never imports a feature" rule, with shared contracts moved into core
  packages.

---

<div align="center">
<sub>Proprietary. All rights reserved.</sub>
</div>
