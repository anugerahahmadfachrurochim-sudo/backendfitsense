# FitSense API (Spring Boot)

Migrasi backend Laravel-Rust ke Spring Boot 4.2.0 / Java 27.
Base package: `com.anugerahahmadfachrurochim.backendfitsense`.

## Menjalankan

Dari IDEA: pilih run configuration **BackendfitsenseApplication** (profile `local`).
Profile itu memakai PostgreSQL `fitsense`, port `8081`, auth skip, dan ML
di `http://127.0.0.1:8082` (lihat `src/main/resources/application-local.properties`).

## Port dan alur

| Komponen | Port |
|---|---|
| Mobile (Flutter web/dev) | 8080 |
| Backend Spring Boot | 8081 |
| ML service | 8082 |

## Full-stack local development

The mobile app and Wear OS watch use this Spring Boot API. It stores account,
health, activity, sleep, mindfulness, nutrition, and wearable records in
PostgreSQL, then calls the Python ML API for AI/ML predictions. The Flutter
client sends the active ID/EN locale with every request and queues writes when
the device is offline.

Start the local database from the repository root:

```powershell
docker compose -f backendfitsense/compose.yaml up -d postgres
```

In a second terminal, start the ML API:

```powershell
cd machine-learning-fitsense
python -m pip install -r requirements.txt
python -m src.api.main
```

In a third terminal, start this backend:

```powershell
$env:DATABASE_USER = "postgres"
$env:DATABASE_PASSWORD = "fitsense_local"
$env:AUTH_SKIP_VERIFICATION = "true"  # local development only
$env:ML_BASE_URL = "http://127.0.0.1:8082"
.\mvnw.cmd spring-boot:run "-Dspring-boot.run.profiles=local"
```

The Flutter app connects to `http://10.0.2.2:8081` on an Android emulator.
For a physical phone or watch, configure the computer's LAN address on the
device, for example `http://192.168.1.20:8081`; allow inbound port 8081 on the
computer. Use HTTPS and Firebase token verification outside local development.

The Compose file starts only PostgreSQL and persists its data in the
`fitsense-postgres` volume. Remove that volume only when you intentionally want
to reset the local database.

Alur refresh: **backendfitsense → ml → mobile → backendfitsense → ml → mobile**.
Backend memanggil ML untuk intelligence, mobile memuat ulang data dari backend,
lalu siklus berulang saat pengguna me-refresh layar.

Dari terminal:

```powershell
$env:JDBC_DATABASE_URL = "jdbc:postgresql://127.0.0.1:5432/fitsense_spring"
$env:AUTH_SKIP_VERIFICATION = "true"   # hanya untuk lokal/test
.\mvnw.cmd spring-boot:run
```

Untuk produksi, isi `GOOGLE_APPLICATION_CREDENTIALS` (service account Firebase)
dan biarkan `AUTH_SKIP_VERIFICATION=false`.

## Factory data (demo)

`src/main/resources/db/factory` berisi data demo lengkap (users, goals,
activities, health measurements + alerts, workout sessions, nutrition, body
metrics, notifications, symptom reports, insights), terpisah dari pipeline
seed. Dimuat oleh `FactoryRunner` hanya saat profil `factory` aktif:

```powershell
.\mvnw.cmd spring-boot:run "-Dspring-boot.run.profiles=factory"
# atau bersama profil lokal:
.\mvnw.cmd spring-boot:run "-Dspring-boot.run.profiles=local,factory"
```

Semua file idempotent (PK tetap + `ON CONFLICT`), jadi aman dijalankan ulang.
Urutannya diatur `FactoryRunner` (`01_UserFactory` → `10_InsightFactory`).

## Database

- Flyway ada di `src/main/resources/db/migration` dan merupakan port satu-per-satu
  dari 20 migration Laravel-Rust.
- Saat memakai database Laravel-Rust yang sudah ada, `baseline-version: 20`
  membuat Flyway melewati migration lama dan hanya menjalankan yang baru.
- Seed bilingual ada di `src/main/resources/db/seed` (hasil ekspor seeder Rust):
  `workout_plans`, `workout_exercises`, `localized_content`, `app_text`.
  Seed berjalan otomatis setelah Flyway dan bersifat idempotent (upsert).
  Matikan dengan `SEED_DATABASE=false`.

## Endpoint utama

- `GET /health`, `GET /version`
- `GET /api/content/settings`, `GET /api/content/text`
- `GET /api/users/me`, `PUT /api/users/me`
- `GET /api/goals`, `PUT /api/goals`, `GET /api/goals/history`
- `GET /api/home`
- `GET /api/nutrition`, `POST /api/nutrition`, `GET /api/nutrition/history`
- `GET /api/body-metrics`, `POST /api/body-metrics`
- `GET /api/health/summary`, `GET/POST /api/health/measurements`,
  `GET /api/health/alerts`, `GET /api/health/assessment`
- `GET /api/health/symptoms/catalog`, `POST /api/health/symptoms/check`,
  `GET /api/health/symptoms/history`
- `POST /api/intelligence/analyze`, `GET /api/intelligence/health/screening`,
  `POST /api/intelligence/activity/predict` (diteruskan ke ML service)
- `GET /api/workouts/overview?category=`, `POST /api/workouts/sessions`,
  `GET /api/workouts/sessions`
- `GET /api/progress/overview?weeks=`
- `GET /api/gym/overview`, `GET /api/fitness/overview`
- `GET /api/notifications`, `GET/PUT/DELETE /api/notifications/{id}`

Frontend Web/Inertia lama tidak diporting; API ini dipakai aplikasi mobile.

## Documentation map

- [Documentation index](docs/README.md)
- [Architecture and request lifecycle](docs/architecture.md)
- [Use case, class, activity and sequence diagrams](docs/diagrams.md)
- [Database tables and migration workflow](docs/database.md)
- [API domains and contract rules](docs/api.md)
- [Development, profiles, testing and troubleshooting](docs/development.md)
- [Jekyll documentation site](docs-site/index.md)

## Operational boundaries

The backend owns authorization, user-scoped persistence and orchestration. Phone/watch clients do not access PostgreSQL directly. ML is a downstream service; failed or rejected inference must remain explicit. Local auth skipping and factory demo records are for development only. Keep database credentials, Firebase service credentials, ML keys and Discord webhook URLs outside Git.

All user-facing server text should have Indonesian and English variants, while API codes and IDs remain stable across locales. Health and AI-derived results are educational and must not be presented as diagnosis or medical advice.
