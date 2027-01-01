# Backend development and operations

## Local prerequisites and startup

Use a JDK matching `pom.xml`, Maven wrapper, Docker Compose and PostgreSQL. From repository root:

```powershell
docker compose -f backendfitsense/compose.yaml up -d postgres
```

Start ML separately when testing intelligence routes, then from `backendfitsense/`:

```powershell
$env:DATABASE_USER = 'postgres'
$env:DATABASE_PASSWORD = 'fitsense_local'
$env:AUTH_SKIP_VERIFICATION = 'true'
$env:ML_BASE_URL = 'http://127.0.0.1:8082'
.\mvnw.cmd spring-boot:run '-Dspring-boot.run.profiles=local'
```

Local port is 8081. `AUTH_SKIP_VERIFICATION=true` is local-only; production must verify Firebase credentials and use HTTPS. Do not reuse local password in a deployed environment.

## Profiles, schema and demo data

- `local` profile uses local PostgreSQL, local ML URL and auth skip setting from `application-local.properties`.
- Flyway migrations are under `src/main/resources/db/migration`; baseline version 20 supports the documented legacy database lineage. Validate clean-database and baseline behavior before changing it.
- Seed scripts in `db/seed` are idempotent localized/content/catalog setup and can be disabled with `SEED_DATABASE=false`.
- Demo factories in `db/factory` run only with `factory` profile and insert repeatable fixture rows. Do not enable them against production data.
- Optional local Discord properties are private local config; never commit webhook URLs.

## Build and tests

Use the Maven wrapper so the project-pinned Maven version is used:

```powershell
.\mvnw.cmd test
.\mvnw.cmd package
```

Test scope can include unit, slice, API contract, repository, security and integration tests. Database integration tests may require Docker/Testcontainers. Check the exact test configuration and workflow when interpreting a CI result; a passing compile alone does not prove API or migration behavior.

## Configuration inventory

| Setting | Purpose | Handling |
|---|---|---|
| `JDBC_DATABASE_URL` | JDBC URL override | environment/secret config |
| `DATABASE_USER`, `DATABASE_PASSWORD` | PostgreSQL credentials | secret manager; local values only for dev |
| `PORT` | HTTP listen port override | deployment config |
| `AUTH_SKIP_VERIFICATION` | Local/test auth exception | never enable in deployed environment |
| `ML_BASE_URL` | ML API service endpoint | private service network config |
| ML API key property/env | Service-to-service authentication where configured | secret manager; align both services |
| `SEED_DATABASE` | Enable/disable initial seed scripts | profile-appropriate config |
| Discord webhook settings | Optional local auth event notifications | local secret file or secret store |

Treat names/defaults in `application.properties`, profile files and code as authoritative; do not copy secrets into this table or a checked-in `.env`.

## Troubleshooting

| Symptom | Check |
|---|---|
| Database connection refused | Compose service state, host/port, DB name, credentials and JDBC URL |
| Flyway validation fails | Applied history and checksum; never edit an applied migration to hide a mismatch |
| App cannot connect | port 8081, bind/firewall, emulator host mapping and client API URL |
| 401/403 | Firebase verification, expected principal and local profile behavior |
| ML request fails | ML process health, route/key policy, URL from backend runtime and timeout logs |
| Seed content absent | seed enabled property, profile and SQL idempotent execution logs |
| Testcontainers fails | Docker availability and test profile/configuration |

Redact user details, tokens, webhook URLs and health values before sharing logs. Use request IDs for cross-service diagnostics.
