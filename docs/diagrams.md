# Backend diagrams

## Use cases

```mermaid
flowchart LR
  Mobile((Phone app)) --> U1[Authenticate and manage profile]
  Mobile --> U2[Read/write health, activity, sleep and nutrition]
  Mobile --> U3[Manage goals and workout sessions]
  Mobile --> U4[Request ML-assisted insight]
  Watch((Wear OS)) --> U2
  Watch --> U5[Link device / sync supported observations]
  Operator((Operator)) --> U6[Deploy and observe API]
  U1 --> API[Spring Boot API]
  U2 --> API
  U3 --> API
  U4 --> API --> ML[ML service]
  U5 --> API
  API --> DB[(PostgreSQL)]
```

## Class / component responsibilities

```mermaid
classDiagram
  class RestController {
    +parse request
    +validate route input
    +return HTTP response
  }
  class DomainService {
    +enforce user ownership
    +apply business rules
  }
  class JdbcRepository {
    +read and write parameterized SQL
  }
  class FirebaseSecurity {
    +verify bearer token
    +resolve user identity
  }
  class MlClient {
    +forward validated prediction request
    +map downstream result/failure
  }
  class Flyway {
    +apply ordered migrations
  }
  RestController --> DomainService
  DomainService --> JdbcRepository
  RestController --> FirebaseSecurity : protected routes
  DomainService --> MlClient : intelligence features
  JdbcRepository --> Flyway : schema contract
```

This is a logical component diagram. Concrete controller/service/repository names and injection structure can differ by feature; inspect `src/main/java/...` before implementation changes.

## Authenticated API activity

```mermaid
flowchart TD
  A[Client sends request] --> B[Resolve route and security policy]
  B --> C{Token valid?}
  C -->|No| D[401/403 safe error]
  C -->|Yes| E[Validate body, query and locale]
  E --> F{Valid?}
  F -->|No| G[4xx validation envelope]
  F -->|Yes| H[Service checks ownership and domain rules]
  H --> I[Repository executes parameterized SQL]
  I --> J[Map stable response and locale]
  J --> K[Return response]
```

## Intelligence sequence

```mermaid
sequenceDiagram
  participant App as Mobile / Wear OS
  participant Controller
  participant Service
  participant ML as FastAPI ML
  App->>Controller: authenticated analysis request
  Controller->>Controller: validate and resolve caller
  Controller->>Service: validated request + locale
  Service->>ML: configured service request
  ML-->>Service: rule/model envelope or error
  Service->>Service: map downstream status, preserve limitations
  Service-->>Controller: API response
  Controller-->>App: localized safe result
```

## Database write lifecycle

```mermaid
flowchart LR
  Request[Validated request] --> Owner[User/ownership check]
  Owner --> Idem{Idempotency key already handled?}
  Idem -->|Yes| Previous[Return prior result]
  Idem -->|No| Tx[Execute transaction and constraints]
  Tx --> Save[(PostgreSQL table family)]
  Save --> Record[Store idempotency outcome]
  Record --> Response[Return persisted response]
```

Exact transaction boundaries and idempotency scope vary per route; see service code and migrations.
