---
name: flutter-data-networking
description: >-
  How we do the data layer and networking in our Flutter Melos + FVM + Mason
  monorepos (hamkorbank, homecreditbank, siblings). Load this whenever adding or
  editing a data source, repository implementation, DTO / request / response
  model, mapper, or any call that hits the backend — even if the user just says
  "add an API call", "fetch X from the server", "add this endpoint", or "make a
  model for this JSON". Covers JsonSerializable DTOs, DTO→domain mappers, the
  manual data-source/repository pattern over our Dio wrapper, parsers, and URL
  constants. Defers failure mapping to error-handling, and the exact client
  class / endpoint mechanism / named clients to the repo's CLAUDE.md.
---

# Data layer & networking (our Flutter monorepos)

Networking is manual and layered: model → mapper → data source/repository →
our Dio wrapper. There is no OpenAPI/generated client — don't introduce one.
Read CLAUDE.md for the repo's client class, endpoint mechanism, and any named
clients. Failure mapping rules → error-handling skill.

## 1. Never touch Dio directly
- Go through the repo's client wrapper (e.g. an `ApiService` / `RestClientService`
  over Dio). Features and repositories call the wrapper, not `Dio`.
- Don't build a Dio instance, add interceptors, or set base URLs in a feature —
  that's centralized in DI (see CLAUDE.md).

## 2. DTO / request / response models
- Use `json_serializable` annotations, not hand-written `dart:convert`.
- Match the repo's split convention:
  - one `<name>_dto.dart` with `@JsonSerializable(...)` + `fromJson`, **or**
  - a `*_request.dart` (`@JsonSerializable(createFactory: false)` + `toJson`) and
    a `*_response.dart` (`@JsonSerializable(createToJson: false)` + `fromJson`).
- Backend is snake_case — rely on the repo's field-rename setting, don't manually
  rename every field.
- Models are codegen-backed: run gen after editing them; never edit `*.g.dart`.

## 3. Mapper DTO → domain
- Convert DTO → domain entity/model with the repo's mapper idiom (a `*Mapper`
  class with `toEntity()`, or an `extension … toDomain()`). Follow the file's
  neighbours.
- Mapping happens in the data layer (repository/service), **never** in the bloc
  or the view. The presentation layer only ever sees domain types.

## 4. Data source / repository
- Implement the request behind the repo's pattern — an `*RemoteDataSource`(+Impl)
  or a `*_repository_impl` — that calls the client wrapper:
  `client.get/post(<url>, body: …, parser: ObjectParser(<Response>.fromJson))`.
- Use `ObjectParser` for a single object and `ListParser` (or the repo's list
  parser) for arrays — don't decode JSON by hand.
- Wrap the call in `try/catch` and convert a `DioException` into the repo's
  `Failure` type. The exact failure types and the success/`Either`/`Result`
  shape are the error-handling skill's job — see it for the wrapping rules.

## 5. URLs / endpoints
- Put the URL in the repo's endpoint constants (a constants holder, or the
  encrypted endpoints mechanism — see CLAUDE.md). Never hardcode a URL string
  inline at the call site, and never put PII in a URL.

## 6. Don't re-handle transport concerns
- 401/refresh, 403, retry, connectivity, SSL pinning are centralized (interceptors
  + the network error handler). Don't reimplement token refresh or retry inside a
  repository — see error-handling skill.
- For background/low-priority calls, pick the repo's background client variant if
  it has one (see CLAUDE.md); don't invent your own.

## 7. Contracts
- The repository/service **interface** + domain types live in the repo's contracts
  location (shared-domain or a `*_api` package). The impl in this layer
  implements that interface. See flutter-feature-vertical-slice for placement.
