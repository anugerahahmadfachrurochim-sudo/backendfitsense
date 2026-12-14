# FitSense API (Spring Boot)

Migrasi backend Laravel-Rust ke Spring Boot 4.2.0 / Java 27.
Base package: `com.anugerahahmadfachrurochim.backendfitsense`.

## Menjalankan

Dari IDEA: pilih run configuration **FitSenseApplication** (profile `local`).
Profile itu memakai PostgreSQL `fitsense_spring`, port `8081`, auth skip, dan ML
di `http://127.0.0.1:8090` (lihat `src/main/resources/application-local.yml`).

Dari terminal:

```powershell
$env:JDBC_DATABASE_URL = "jdbc:postgresql://127.0.0.1:5432/fitsense_spring"
$env:AUTH_SKIP_VERIFICATION = "true"   # hanya untuk lokal/test
.\mvnw.cmd spring-boot:run
```

Untuk produksi, isi `GOOGLE_APPLICATION_CREDENTIALS` (service account Firebase)
dan biarkan `AUTH_SKIP_VERIFICATION=false`.

## Database

- Flyway ada di `src/main/resources/db/migration` dan merupakan port satu-per-satu
  dari 20 migration Laravel-Rust.
- Saat memakai database Laravel-Rust yang sudah ada, `baseline-version: 20`
  membuat Flyway melewati migration lama dan hanya menjalankan yang baru.
- Seed bilingual ada di `src/main/resources/db/seed` (hasil ekspor seeder Rust):
  `workout_plans`, `workout_exercises`, `localized_content`, `app_text`.
  Seed berjalan otomatis setelah Flyway dan bersifat idempotent (upsert).
  Matikan dengan `SEED_DATABASE=false`.

## Endpoint yang sudah diporting

- `GET /health`, `GET /version`
- `GET /api/v1/content/settings`, `GET /api/v1/content/text`
- `GET /api/v1/users/me`, `PUT /api/v1/users/me`
- `GET /api/v1/goals`, `PUT /api/v1/goals`
- `GET /api/v1/home`
- `GET /api/v1/nutrition`, `POST /api/v1/nutrition`
- `GET /api/v1/body-metrics`, `POST /api/v1/body-metrics`
- `GET /api/v1/health/summary`, `GET/POST /api/v1/health/measurements`,
  `GET /api/v1/health/alerts`
- `GET /api/v1/health/symptoms/catalog`, `POST /api/v1/health/symptoms/check`,
  `GET /api/v1/health/symptoms/history`
- `POST /api/v1/intelligence/analyze` (diteruskan ke ML service)

Sisa porting: health assessment, activity, workout, progress, insights,
integrations, dan Web/Inertia frontend.
