---
layout: default
title: Backend architecture
---
# Backend architecture

```mermaid
flowchart TD
  Client[Flutter phone / watch] --> Security[Firebase token verification]
  Security --> Controller[REST controller and request validation]
  Controller --> Service[Domain orchestration]
  Service --> Repository[JDBC and parameterized SQL]
  Repository --> DB[(PostgreSQL)]
  Service --> MLClient[ML service adapter]
  MLClient --> ML[FastAPI]
```

Spring MVC controllers are the HTTP boundary. Services own application logic. JDBC persistence is managed against the Flyway schema. The backend is responsible for user ownership and downstream ML coordination; clients do not use database credentials.

See the [API guide](api.md), [database guide](database.md) and [development page](development.md).
