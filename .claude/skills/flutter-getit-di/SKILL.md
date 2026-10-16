---
name: flutter-getit-di
description: >-
  How we do dependency injection with get_it in our Flutter Melos + FVM + Mason
  monorepos (hamkorbank, homecreditbank, siblings). Load this whenever
  registering a service / repository / usecase / bloc, creating or editing a DI
  module, deciding where a dependency is resolved, or handling multiple
  implementations of one interface — even if the user just says "wire this up",
  "register X", or "inject this". Covers central DI modules, resolve-at-the-edge,
  constructor injection into blocs, scopes/named instances, and DI codegen.
  Defers the module mechanism (injectable vs a base DI module), module location,
  and the exact gen command to the repo's CLAUDE.md.
---

# Dependency injection with get_it (our Flutter monorepos)

DI is get_it, registered in central modules, resolved only at the edge. Read
CLAUDE.md for the repo's module mechanism (e.g. injectable `@module` vs a
`BaseDiModule`), where modules live, and the DI gen command.

## 1. Register in the repo's DI module, not locally
- Add registrations to the feature's/central DI module following the repo's
  mechanism. Don't create a local `get_it` instance or an
  `injection_container.dart` inside a feature — registration is centralized.
- Group registrations by layer (data / domain / presentation) the way the
  surrounding module does.

## 2. Resolve only at the edge
- Resolve dependencies (`getIt<T>()` / `inject<T>()`) only in the page/screen or
  its route wrapper. A `*_view.dart` / screen body never resolves DI.
- Blocs and services receive their dependencies through the **constructor** —
  they never reach into the container themselves.

## 3. Register against the interface
- Register and resolve by the contract type (the `*Service`/`*Repository`
  interface), not the concrete impl, so call sites depend on the abstraction.

## 4. Multiple implementations / scenarios
- When one interface has several implementations, use the repo's scoping —
  named instances (`instanceName`) and/or scopes (`scopeName`), or private
  constructors with named factories (e.g. `.authorized` / `.unauthorized`).
  Don't disambiguate with ad-hoc globals or booleans.

## 5. Lifetime
- Match the repo's intent: singletons for shared infrastructure/services,
  factory for per-screen objects like blocs (so each screen gets a fresh bloc).
  Follow how neighbouring registrations are declared.

## 6. Regenerate after DI changes
- If the repo's DI is codegen-backed (e.g. injectable), run the DI gen command
  after editing a module — see CLAUDE.md. Never edit generated DI files by hand.
