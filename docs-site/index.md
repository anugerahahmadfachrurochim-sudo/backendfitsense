---
layout: default
title: FitSense backend API
---

# FitSense backend API

Spring Boot backend for Flutter phone and Wear OS clients. It verifies caller identity, validates API requests, stores application data in PostgreSQL and orchestrates calls to the ML service. **Bahasa Indonesia:** backend memvalidasi identitas dan permintaan, menyimpan data aplikasi di PostgreSQL, dan mengatur komunikasi dengan layanan ML.

```mermaid
flowchart LR
  Phone[Flutter phone] --> API[Spring Boot REST API]
  Watch[Wear OS] --> API
  API --> Security[Firebase token verification]
  API --> DB[(PostgreSQL + Flyway)]
  API --> ML[FastAPI ML service]
```

## Documentation

- [Architecture and boundaries](architecture.md)
- [Use case, class and activity diagrams](diagrams.md)
- [Table families, ERD and migrations](database.md)
- [API domains and contract guidance](api.md)
- [Local development, tests and troubleshooting](development.md)

## Local start

Start PostgreSQL with `docker compose -f backendfitsense/compose.yaml up -d postgres` from the repository root. Start ML on port 8082 if needed. Then from `backendfitsense/`, set local database values and `AUTH_SKIP_VERIFICATION=true`, and run `./mvnw spring-boot:run -Dspring-boot.run.profiles=local` (PowerShell uses `mvnw.cmd`). Local auth skipping is not for deployed environments.

## Design and safety

Flyway migrations are the schema authority. The diagram groups tables conceptually; inspect each SQL migration for exact columns/keys. Keep locale-specific server text in Indonesian and English while preserving stable API identifiers. Protect tokens and private health data. AI output is educational screening/fitness estimate and not diagnosis.
