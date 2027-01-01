---
layout: default
title: Backend diagrams
---
# Backend diagrams

```mermaid
flowchart LR
  User((Mobile or watch user)) --> Login[Authenticate]
  User --> Health[Read/write health and activity]
  User --> Goals[Manage goals/workouts]
  User --> Insight[Request educational insight]
  Login --> API[Backend API]
  Health --> API
  Goals --> API
  Insight --> API --> ML[ML service]
  API --> DB[(PostgreSQL)]
```

The class responsibility, authenticated request activity, ML sequence and idempotent database lifecycle follow the API-to-storage boundary shown in the other site pages.
