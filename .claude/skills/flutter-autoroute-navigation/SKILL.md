---
name: flutter-autoroute-navigation
description: >-
  How we do navigation with auto_route in our Flutter Melos + FVM + Mason
  monorepos (hamkorbank, homecreditbank, siblings). Load this whenever adding a
  screen/route, wiring navigation between screens, editing app_router or a root/
  flow, adding a guard, or passing data between screens — even if the user just
  says "add a screen", "navigate to X", "open this page", or "make a flow".
  Covers @RoutePage on a wrapper/proxy, auto route naming, the router
  interface+impl split, centralized router config, guards, and DI placement.
  Defers the proxy/wrapper shape, guard names, route-config location, and gen
  command to the repo's CLAUDE.md.
---

# Navigation with auto_route (our Flutter monorepos)

Navigation is auto_route, centralized, with screen-launch wrapped in a proxy and
navigation actions behind a router service. Read CLAUDE.md for the repo's
wrapper/proxy shape, where route config lives, guard names, and the gen command.
DI rules → di skill.

## 1. @RoutePage goes on a wrapper/proxy, not raw on a screen
- Annotate the repo's wrapper/proxy (a `*ScreenWrapper` or a `*RouteModule`),
  which sets up DI + bloc and then renders the actual screen. Follow the repo's
  pattern — don't scatter `@RoutePage` directly onto plain widgets if it uses a
  wrapper.
- The wrapper does the DI; the screen/view does not resolve DI (see di skill).

## 2. Route name is derived — don't fight it
- The router config uses `replaceInRouteName` (e.g. `Screen|ScreenWrapper→Route`,
  `Page|Screen→Route`), so the route name is generated from the class name.
- Only set an explicit `name:` for flows/roots where the derived name isn't what
  you want. Don't hand-name ordinary routes.

## 3. Navigation actions live in a router service, not in widgets
- Define a router **interface** for the screen (e.g. `*RouterService` / `*Router`)
  and an **implementation** in the navigation layer. Methods take `BuildContext`
  and call `context.router.push/replace/...`.
- Widgets/blocs call the router interface; they don't call `context.router`
  directly with ad-hoc routes. Leave-confirmation dialogs belong in the impl.

## 4. Pass data in, return data out — not via pop payloads
- Pass arguments through the route constructor / DI.
- Return results through callbacks, not by reading a value off `pop`. Don't have
  a child `pop` data up to mutate a parent.

## 5. Centralized config + guards
- Register routes in the repo's central place (`app_router` and its roots/flows).
  If the repo centralizes routes, **don't** declare routes inside the feature
  module.
- Nested flows go under a root/flow route (`AutoRouter()` child). Protect routes
  with the repo's guard (e.g. an auth guard) where access requires it.

## 6. Regenerate after route changes
- Routes are codegen-backed (`app_router.gr.dart`). After adding/editing a route,
  wrapper, or the config, run the repo's route gen (and DI gen if you registered
  a router service) — see CLAUDE.md. Never edit `*.gr.dart` by hand.
