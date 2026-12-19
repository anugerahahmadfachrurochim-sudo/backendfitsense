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
- `GET /api/content/settings`, `GET /api/content/text`
- `GET /api/users/me`, `PUT /api/users/me`
- `GET /api/goals`, `PUT /api/goals`
- `GET /api/home`
- `GET /api/nutrition`, `POST /api/nutrition`
- `GET /api/body-metrics`, `POST /api/body-metrics`
- `GET /api/health/summary`, `GET/POST /api/health/measurements`,
  `GET /api/health/alerts`
- `GET /api/health/symptoms/catalog`, `POST /api/health/symptoms/check`,
  `GET /api/health/symptoms/history`
- `POST /api/intelligence/analyze` (diteruskan ke ML service)

Sisa porting: health assessment, activity, workout, progress, insights,
integrations, dan Web/Inertia frontend.
