---
layout: default
title: Backend database
---
# Backend database

Flyway SQL files under `src/main/resources/db/migration/` define schema history. Current domain families include users/sessions, health measurements/alerts/symptom reports, activities/predictions, goals/history/progress, workout plans/exercises/sessions, nutrition and food catalog, body metrics/profiles, sleep/mindfulness/hydration, insights/notifications, integration/wear links, localized content, support requests and idempotency keys.

```mermaid
erDiagram
  USERS ||--o{ ACTIVITIES : owns
  USERS ||--o{ HEALTH_MEASUREMENTS : reports
  USERS ||--o{ USER_GOALS : tracks
  USERS ||--o{ NUTRITION_ENTRIES : logs
  USERS ||--o{ SLEEP_SESSIONS : records
  USERS ||--o{ WORKOUT_SESSIONS : completes
  WORKOUT_PLANS ||--o{ WORKOUT_EXERCISES : includes
```

This is logical only; verify actual constraints in SQL before implementing a query or migration.
