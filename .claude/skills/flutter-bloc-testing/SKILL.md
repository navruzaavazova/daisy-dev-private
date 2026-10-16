---
name: flutter-bloc-testing
description: >-
  How we test BLoCs (and units) in our Flutter Melos + FVM + Mason monorepos
  (hamkorbank, homecreditbank, siblings). Load this whenever writing or editing
  a test for a bloc/usecase/repository, mocking a dependency, or setting up a
  test file — even if the user just says "add a test for this bloc", "test the
  failure case", or "mock the service". Covers blocTest, mocktail (not mockito),
  test-file mirroring, fallback registration, and assertion style. Defers test
  aggregation (single main vs per-file), golden testing, and the test-utils
  package to the repo's CLAUDE.md.
---

# BLoC & unit testing (our Flutter monorepos)

Tests use `blocTest` + `mocktail`, mirror the source tree, and assert on emitted
state. Read CLAUDE.md for the repo's test aggregation, golden setup, and any
shared test-utils package.

## 1. mocktail, not mockito
- Mock with `mocktail`: `class MockX extends Mock implements X {}`. Don't add
  mockito or `@GenerateMocks`, even if older docs mention it — the codebase uses
  mocktail.
- Register fallbacks for any custom types used in `any()`/argument matchers with
  `registerFallbackValue(FakeX())` in `setUpAll`.

## 2. Mirror the source tree
- A test lives at the mirror path under `test/` of the same package
  (`lib/.../foo_bloc.dart` → `test/.../foo_bloc_test.dart`). Don't drop tests in
  an unrelated location.

## 3. blocTest shape
- Use `blocTest<XBloc, XState>` with `setUp` (recreate mocks + bloc), `build`,
  optional `seed`, `act` (add the event), and `expect` (the ordered emitted
  states).
- Stub the service/usecase to return a success **and** a failure result in
  separate cases — cover both arms of the fold, not just the happy path. Small
  `resultSuccess(...)`/`resultFailure(...)` factories keep cases readable.

## 4. Assert on what matters
- Assert specific fields with `.having((s) => s.field, 'field', value)` / matchers
  like `isA<XState>().having(...)` rather than reconstructing whole state objects
  where that's brittle.
- Verify side effects on mocks with `verify(() => mock.method(...)).called(n)`
  when the behaviour (not just the state) is the point.

## 5. Follow the repo's harness
- If the repo aggregates tests under a single entry (e.g. a `void unitTests()` +
  one `all_test.dart` main with shared DI), register your new test there. If it
  doesn't, a plain `void main()` per file is fine. Match the package you're in —
  see CLAUDE.md.
- Run with the repo's command (e.g. `melos test` or `fvm flutter test` from the
  package). Report failures honestly with output.

## 6. Golden tests — only where the repo uses them
- Some repos use golden tests (`golden_toolkit`: `testGoldens` + `DeviceBuilder`
  + `screenMatchesGolden`), others have none. Only add goldens where the repo
  already does. Update baselines with the repo's `--update-goldens` flow; don't
  hand-edit golden images. See CLAUDE.md.
