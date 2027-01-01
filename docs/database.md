# Database tables, relationships and change flow

PostgreSQL is the durable application data store. Flyway migrations under `src/main/resources/db/migration/` define schema changes in order. This guide groups tables by product domain; it intentionally does not invent column-level SQL. Inspect the migration before writing queries or an ERD requiring exact nullability/index details.

## Table families

| Domain | Tables found in migrations | Purpose |
|---|---|---|
| Identity/session | `users`, `sessions`, `user_sessions` | Account profile and session-related records |
| Health | `health_measurements`, `health_alerts`, `symptom_reports`, `body_metrics`, `body_profiles` | Reported health observations and profile data |
| Activity | `activities`, `activity_predictions` | Recorded activity and prediction records |
| Goals | `user_goals`, `user_goals_history`, `goal_step_progress` | Current goals, history and step progress |
| Workout | `workout_plans`, `workout_exercises`, `workout_sessions` | Catalog and user workout sessions |
| Nutrition | `nutrition_entries`, `food_catalog` | Diary entries and food lookup catalog |
| Sleep / wellbeing | `sleep_sessions`, `mindfulness_sessions`, `hydration_entries` | Sleep, mindfulness and hydration records |
| Insights / notifications | `insights`, `notifications` | User-facing generated insight and notification records |
| Wear integration | `wear_link_codes`, `wear_devices`, `integrations` | Provider/device linking and integration state |
| Content | `localized_content`, `app_text` | Locale-aware application content |
| Reliability | `idempotency_keys` | Safe retry/deduplication records |
| Infrastructure carry-over | `cache`, `cache_locks`, `jobs`, `failed_jobs`, `job_batches`, `job_batch_jobs` | Tables retained from legacy migration lineage; verify active use before assuming a runtime subsystem |
| Support | `support_requests` | User support submissions |

## Logical ER diagram

```mermaid
erDiagram
  USERS ||--o{ ACTIVITIES : owns
  USERS ||--o{ HEALTH_MEASUREMENTS : reports
  USERS ||--o{ HEALTH_ALERTS : receives
  USERS ||--o{ SYMPTOM_REPORTS : submits
  USERS ||--o{ BODY_METRICS : records
  USERS ||--o{ USER_GOALS : tracks
  USERS ||--o{ USER_GOALS_HISTORY : changes
  USERS ||--o{ WORKOUT_SESSIONS : completes
  USERS ||--o{ NUTRITION_ENTRIES : logs
  USERS ||--o{ SLEEP_SESSIONS : records
  USERS ||--o{ MINDFULNESS_SESSIONS : records
  USERS ||--o{ INSIGHTS : receives
  USERS ||--o{ NOTIFICATIONS : receives
  USERS ||--o{ WEAR_DEVICES : links
  WORKOUT_PLANS ||--o{ WORKOUT_EXERCISES : contains
  FOOD_CATALOG ||--o{ NUTRITION_ENTRIES : may_match
```

This is a domain-level relationship view, not a guarantee of exact foreign keys. Check each migration for actual constraints and relationship direction. Use migrations V01–V33 as schema history, not as a hand-maintained alternative schema.

## Migration workflow

1. Locate latest migration version and read related prior migrations.
2. Add a new monotonically versioned migration. Never edit a migration already applied in shared environments.
3. Include required indexes, constraints, nullability/defaults and safe backfill strategy.
4. Ensure change works for existing rows and rolling deployment order.
5. Update JDBC query/mapping and API contract in the same change.
6. Verify against a clean local database and an already-migrated database using the project's supported build/test workflow.
7. Document any data retention, backfill, rollback/recovery and deployment sequencing.

Seed SQL under `db/seed/` is idempotent catalog/content setup and runs according to seed configuration. Demo rows under `db/factory/` are opt-in fixtures; do not treat them as production seed data. Never put real user records in either directory.

## Data lifecycle and privacy

The backend scopes private records to the authenticated user. Repository SQL must bind parameters, enforce ownership and avoid cross-account access. Health, symptoms, activity routes and wearable data are sensitive. Minimize retention and log only safe IDs/statuses. Before destructive schema/data work, provide a reviewed migration and explicit recovery path.
