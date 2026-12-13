# FitSense API (Spring Boot)

Migrasi backend Laravel-Rust ke Spring Boot 4.2.0 / Java 27.

## Menjalankan

```powershell
# PostgreSQL lokal
createdb -h 127.0.0.1 -U postgres fitsense_spring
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
- `GET /api/v1/content/settings`
- `GET /api/v1/content/text`
- `GET /api/v1/users/me`
- `PUT /api/v1/users/me` (termasuk idempotency key dan avatar)

Endpoint lain sedang diporting bertahap dari `backend/src/http/handlers`.
