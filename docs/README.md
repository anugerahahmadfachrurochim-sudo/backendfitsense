# FitSense backend documentation

The Spring Boot backend is the mobile and Wear OS system boundary for identity checks, application APIs, PostgreSQL persistence and ML-service orchestration. These documents describe the repository's current shape; migration SQL and controller code are authoritative.

| Guide | Contents |
|---|---|
| [Architecture](architecture.md) | Modules, HTTP boundaries and dependent services |
| [Diagrams](diagrams.md) | Use cases, class relationships, activities and request sequences |
| [Database and migrations](database.md) | Table families, relationships and safe migration workflow |
| [API domains](api.md) | Route groups, auth, locale, validation and error handling |
| [Development and operations](development.md) | Local setup, profiles, tests, seeds and troubleshooting |
| [Jekyll docs site](../docs-site/index.md) | Published documentation entry point |

## System context

```mermaid
flowchart LR
  Phone[Flutter phone] -->|HTTPS /api| BE[Spring Boot]
  Watch[Wear OS client] -->|HTTPS /api| BE
  Phone --> Firebase[Firebase Auth token]
  Watch --> Firebase
  BE --> PG[(PostgreSQL)]
  BE --> ML[Python FastAPI ML]
  BE --> Provider[External provider integrations as configured]
```

**Bahasa Indonesia:** backend memvalidasi identitas dan payload, mengatur akses data aplikasi, menyimpan data di PostgreSQL, lalu meneruskan permintaan AI yang didukung ke layanan ML. Jangan mengirim kredensial atau data kesehatan asli ke contoh dokumentasi.
