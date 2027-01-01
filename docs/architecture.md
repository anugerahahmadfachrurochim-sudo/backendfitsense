# Backend architecture

## Runtime layers

```mermaid
flowchart TD
  Client[Flutter phone / Wear OS] --> Security[Firebase bearer token verification]
  Security --> Controller[REST controllers and validation]
  Controller --> Service[Domain/service orchestration]
  Service --> Repository[JDBC repositories / SQL]
  Repository --> PG[(PostgreSQL)]
  Service --> MLAdapter[ML HTTP adapter]
  MLAdapter --> ML[FastAPI service]
  Controller --> Content[Locale-aware content and response mapping]
```

Spring Boot is an API backend, not the legacy Laravel/Rust web frontend. The application uses Spring MVC, Bean Validation, JDBC, PostgreSQL, Flyway, OAuth2 resource-server support and Actuator. The local profile changes auth/database/ML settings for development and must not be used as production security posture.

## Responsibility boundaries

| Boundary | Responsibility |
|---|---|
| Controllers | HTTP route, request parsing, authentication principal and response status |
| Services | Application rules and coordination across persistence/integrations |
| JDBC/data layer | SQL execution and mapping; keep queries parameterized |
| Firebase security | Validate caller identity outside local auth-skip mode |
| Flyway | Ordered, versioned schema changes in `db/migration` |
| Seed runner | Idempotent localized catalog/setup rows when enabled |
| Factory runner | Opt-in deterministic demo fixtures under `factory` profile |
| ML adapter | Call configured ML base URL, translate/contain downstream failures |
| Actuator/health | Process and dependency observability without exposing private data |

## Request lifecycle

1. Client sends bearer token, locale and request correlation/idempotency metadata.
2. Security verifies token and resolves the user identity; local skip mode is an explicit development exception.
3. Controller validates shape and supported values, then calls service logic.
4. Service checks user ownership and domain constraints before repository operations.
5. JDBC executes parameterized SQL; Flyway-owned schema constraints remain the persistence contract.
6. For intelligence routes, backend forwards only the required validated payload to ML and maps the result.
7. Response preserves stable machine IDs, localized text and safe error shape.

## Reliability and security

- Idempotency records prevent duplicate supported writes on retries; clients should reuse the same key for the same mutation.
- Keep API secrets, database passwords, Firebase service credentials, webhook URLs and ML keys outside committed files.
- Use HTTPS and strict token verification in deployed environments.
- Do not log bearer tokens, complete health payloads or raw provider data. Use request IDs and redacted diagnostics.
- Downstream ML unavailability should be represented explicitly; do not silently invent predictions.

See [database lifecycle](database.md), [API map](api.md) and [development](development.md).
