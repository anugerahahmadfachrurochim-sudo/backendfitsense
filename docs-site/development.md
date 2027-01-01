---
layout: default
title: Backend development
---
# Backend development

Start local PostgreSQL, set local database values and run:

```powershell
.\mvnw.cmd spring-boot:run '-Dspring-boot.run.profiles=local'
.\mvnw.cmd test
.\mvnw.cmd package
```

Local profile auth skip is for local development only. Use `factory` profile only with demo data in a disposable environment. Flyway files already applied must not be edited. Do not commit secrets or production health data.
