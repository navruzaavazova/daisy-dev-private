---
name: flutter-bloc-conventions
description: >-
  How we write BLoCs, events, and states in our Flutter Melos + FVM + Mason
  monorepos (hamkorbank, homecreditbank, siblings). Load this whenever creating
  or editing a *_bloc.dart / *_event.dart / *_state.dart file, adding an event
  and its handler, shaping bloc state, or deciding how a screen reacts to async
  results — even if the user just says "add a bloc", "handle this event", or
  "make the screen load X". Covers BLoC-only rule, sealed events, private
  handlers, freezed state with status + failure, fold on async results, and
  constructor DI. Defers error mapping to error-handling, wiring to di, and the
  base class / status enum / copy idiom to the repo's CLAUDE.md.
---

# BLoC conventions (our Flutter monorepos)

Our state management is BLoC, top to bottom. This skill is how a bloc, its
events, and its state are shaped. Read CLAUDE.md for the repo's base class,
status enum, and state copy idiom. Error handling → error-handling skill;
wiring/DI → di skill; data parsing → data-networking skill.

## 1. BLoC only — never Cubit
- Write a `Bloc`, not a `Cubit`. Cubit is legacy; if you see one, it's old code,
  not a pattern to copy.
- Use the repo's base class if it has one (e.g. a `BaseBloc<E,S>` or a fetch
  base) — don't extend raw `Bloc` when the repo provides a base. See CLAUDE.md.

## 2. Three files per bloc
- `<feature>_bloc.dart`, `<feature>_event.dart`, `<feature>_state.dart`.
- freezed partials are `part` of their file.

## 3. Events: sealed, typed, not name-trusted
- `sealed class <Feature>Event` (with the repo's marker — `@immutable` or
  `extends Equatable`/a base event). Concrete events extend it.
- Internal/private events are prefixed with `_`.
- Do **not** rely on the event's suffix or verb tense to know what it is — naming
  is inconsistent across the codebase (imperative vs past, with/without `Event`).
  Dispatch on the **type** (`extends <Feature>Event`) and match the existing
  naming already used in that file.

## 4. Handlers: one private method per event
- Signature: `FutureOr<void> _onX(XEvent event, Emitter<XState> emit)`.
- Register the repo's way — `on<XEvent>(_onX)` in the constructor, or a
  `switch (event)` over the sealed type. Follow what the file already does.
- The bloc owns the logic. Don't push business logic into the view, and don't
  put error-display branching in widgets.

## 5. State: freezed, with status + failure
- State is a freezed class. It carries a load **status** (the repo's enum) and an
  optional **failure** field — so the view can render loading/loaded/error from
  one object.
- Emit a copy, never mutate: use the repo's idiom (`copyWith(...)`,
  `copyWith.call(...)`, or `copyWithLoading/Loaded/Failure`). See CLAUDE.md.

## 6. Async results go through fold
- Service/usecase calls return a fold-able result. Handle both arms:
  `result.fold((failure) => emit(... status error, failure ...),
               (data)    => emit(... status loaded, data ...))`.
- Do **not** `try/catch` Dio or map network errors in the bloc — that's the data
  layer + error-handling skill. The bloc reacts to an already-mapped result.

## 7. Dependencies via constructor only
- The bloc receives its service/usecase/repository through the constructor.
- A bloc never resolves DI itself (no `inject<>()` / `getIt` in its body) and
  never touches Dio/HTTP or parses JSON. Those live in lower layers.

## 8. Concurrency
- For search/refresh/rapid-fire events, use the repo's event transformers
  (`debounce`, `restartable`, `droppable`) where it provides them — don't let
  overlapping requests race.
