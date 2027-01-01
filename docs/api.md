# Backend API domains and contract guide

## Route inventory

The following route families are listed in the project README. Exact methods, request DTOs, response schemas, auth requirements and query parameters are defined by each controller and its tests.

| Domain | Representative endpoints |
|---|---|
| Health/version | `GET /health`, `GET /version` |
| Content | `GET /api/content/settings`, `GET /api/content/text` |
| Profile | `GET/PUT /api/users/me` |
| Goals | `GET/PUT /api/goals`, `GET /api/goals/history` |
| Home/progress | `GET /api/home`, `GET /api/progress/overview?weeks=` |
| Nutrition | `GET/POST /api/nutrition`, `GET /api/nutrition/history` |
| Body metrics | `GET/POST /api/body-metrics` |
| Health measurements | `GET /api/health/summary`, `GET/POST /api/health/measurements`, alerts and assessment routes |
| Symptoms | Catalog, `POST /api/health/symptoms/check`, history routes |
| Intelligence | `POST /api/intelligence/analyze`, screening and activity prediction routes |
| Workout/session | Workout overview, `POST /api/workouts/sessions`, session history |
| Fitness/gym | `/api/fitness/overview`, `/api/gym/overview` |
| Notifications | `GET /api/notifications`, resource GET/PUT/DELETE routes |
| Other domains | Activity, sleep, mindfulness, support, wear linking, insights and auth events |

## Request flow

```mermaid
sequenceDiagram
  participant Client
  participant Security
  participant Controller
  participant Service
  participant DB as PostgreSQL
  Client->>Security: Bearer token + locale + request metadata
  Security->>Security: Verify identity (except explicit local-only skip)
  Security->>Controller: Authenticated principal
  Controller->>Controller: Validate request and supported values
  Controller->>Service: User-scoped command/query
  Service->>DB: Parameterized query/transaction
  DB-->>Service: Persisted data
  Service-->>Controller: Domain result
  Controller-->>Client: Stable envelope and localized display text
```

## Contract rules

- Use stable IDs/enums independently from translated labels.
- Propagate `id` or `en` locale for localized text; default behavior is controlled by backend contract.
- Validate unit, numeric range, ownership and required fields server-side even when the mobile app validates too.
- Use an idempotency key on supported mutations and reuse it for a retry of the same operation.
- Do not return internal stack traces, SQL details, tokens or secrets in errors.
- Keep health/ML status, provenance and disclaimers intact when mapping downstream results.

## ML integration

Intelligence controllers use the configured `fitsense.ml.base-url` (local default `http://127.0.0.1:8082`). Backend is the client-facing boundary; app clients should not receive the ML service secret or need direct ML network access. Test ML timeout, unavailable response, invalid downstream payload and normal result mapping. Do not silently claim ML prediction success when the service failed.

## Contract change checklist

Update controller/DTO validation, service, persistence if relevant, API fixtures/tests, mobile client model/repository, ML mapping when relevant, bilingual text and docs together. Check backward compatibility for older phone/watch builds.
