---
name: flutter-error-handling
description: >-
  How we model and handle errors in our Flutter Melos + FVM + Mason monorepos
  (hamkorbank, homecreditbank, siblings). Load this whenever wrapping a network
  or repository call, returning a result from a service/usecase, deciding how a
  failure reaches the UI, handling 401/refresh/403, adding a new failure type,
  or logging an error — even if the user just says "handle the error case",
  "what if the request fails", or "show an error on the screen". Covers the
  Failure hierarchy, fold-based results, the try/catch boundary, the centralized
  network error handler, and logging. Defers the concrete Failure/Result types
  and the network-handler internals to the repo's CLAUDE.md.
---

# Error handling (our Flutter monorepos)

Errors are values, not loose exceptions: lower layers turn failures into a typed
`Failure`, async APIs return a fold-able result, and the UI renders from state.
Read CLAUDE.md for the repo's concrete `Failure`/`Result` types and network
handler. Bloc-side reaction → bloc skill; data-side wrapping → data-networking.

## 1. Typed failures, not raw exceptions
- Failures are a sealed type hierarchy (the repo's `Failure` / `AppFailure`).
  Add a new variant to that hierarchy rather than throwing ad-hoc `Exception`s.
- Never let a raw `DioException` escape the data layer into domain/presentation.

## 2. Results are fold-able
- Services/usecases return the repo's result type (`Either<Failure, T>` or a
  `Result<F, T>`) — never a bare value that can throw.
- Consumers handle **both** arms with `fold(onFailure, onSuccess)`. Don't unwrap
  with `!` / force-cast and skip the failure arm.

## 3. The try/catch boundary is the repository/data source
- Wrap the client call in `try/catch` there: a `DioException` → the repo's
  `ServerFailure`; map timeouts/connectivity to their dedicated failures.
- `on Failure → Left/failure`, success → `Right/success`. Rethrow what the repo
  rethrows (e.g. cancel/timeout where the convention is rethrow); turn everything
  else unexpected into the repo's generic/unhandled failure.
- A usecase normally just passes the repository result through (or wraps
  `makeRequest` per the repo's base usecase) — it doesn't add its own catch logic.

## 4. Don't duplicate transport-level handling
- 401 + token refresh + retry, 403 identity flow, antifraud lock, logout-on-bad-
  refresh are centralized in the network error handler. Do **not** reimplement
  refresh, retry, or logout inside a repository or bloc.
- Treat the handler as already having mapped these — the bloc reacts to the
  resulting failure, it doesn't re-detect 401.

## 5. Failure → state → UI
- The bloc puts the failure into state (a `failure` field + an error status) via
  `fold` — see bloc skill. It does not show dialogs itself.
- The view renders the error from state through a `BlocListener`/`BlocConsumer`
  (checking the failure / error status). Cast to the specific failure only when
  the UI needs its payload (e.g. a server error response object).

## 6. Logging
- Log through the repo's logger (e.g. Talker) and/or crash reporter — never
  `print`. Unhandled errors are caught globally (`FlutterError.onError` /
  `PlatformDispatcher.instance.onError` / a global handler); don't swallow an
  error locally just to hide it.
