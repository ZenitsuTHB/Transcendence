## ANALISI — Análisis técnico del repositorio Transcendence42

Este documento recoge las decisiones técnicas, la estructura del repositorio y
las instrucciones y recomendaciones más importantes para desarrolladores y
para el despliegue en entornos de integración/producción.

Resumen
- Proyecto: conjunto de microservicios + SPA para un sistema de torneos/juegos.
- Objetivo: facilitar el desarrollo, pruebas y despliegue mediante Docker
  (docker-compose) y una estructura modular por servicios.

Estructura principal (resumen)
- `frontend/` — SPA en TypeScript + Vite + Tailwind.
- `services/` — microservicios organizados por responsabilidad:
  - `auth-service/`
  - `api-gateway/`
  - `user-service/`
  - `game-service/`, `match-service/`
- `envs_folder/` — ejemplos/plantillas de variables de entorno.
- `docker-compose.yml` — orquestación local.

Decisiones y motivación
- Microservicios: desacoplamiento de responsabilidades para facilitar escalado y
  despliegue independiente.
- Fastify (mencionado en docs): rendimiento y ecosistema para Node.js.
- SQLite en entorno educativo/local; en producción valorar migración a RDBMS
  gestionado según necesidades (Postgres, MySQL).

Variables de entorno y secretos
- No subir secretos. `envs_folder/` sirve como plantilla.
- Revisa cada `services/*/README.md` o `config` para las variables obligatorias
  (puertos, conexiones a DB, JWT_SECRET, OAuth creds, etc.).

SSL / certificados
- En el workspace hay certificados de ejemplo (`ssl/cert.pem`, `ssl/key.pem`).
- Para producción usar certificados válidos (Let's Encrypt, CA corporativa).

Docker y desarrollo
- Uso principal: `docker compose up --build` desde la raíz.
- Nota: algunos servicios pueden exponer puertos internos distintos a los
  mapeados. Revisa `docker-compose.yml` si necesitas cambiar puertos.

Pruebas y calidad
- Añadir pipelines de CI que ejecuten: lint, tests unitarios y de integración
  básicos, y builds del frontend.
- Recomendación: GitHub Actions con matrices (node versions) y caché de npm.

Recomendaciones para CI/CD
- Workflows sugeridos:
  - `ci.yml`: lint + test + build artefactos.
  - `release.yml`: build de imágenes Docker y push (si tienes registry).
  - `deploy.yml`: despliegue a staging/producción (opcional).
- Gestión de secretos: GitHub Secrets / Vault / AWS Secrets Manager.

Checklist para dejar el repo "profesional"
- [ ] Añadir LICENSE.
- [ ] Añadir `docs/CONTRIBUTING.md` y plantillas de PR/ISSUE.
- [ ] Crear GitHub Actions: CI básico (lint + test) y release pipeline.
- [ ] Documentar variables de entorno obligatorias por servicio.
- [ ] Preparar guía de despliegue (k8s/compose) si se requiere producción.

Problemas conocidos / limitaciones
- SQLite está bien para pruebas/entrega académica; no es óptimo para multi-instancia.
- No hay pipeline CI configurado por defecto (debe añadirse).

Siguientes pasos sugeridos
1. Revisar y completar `envs_folder/` con plantillas claras y ejemplos.
2. Añadir un flujo de CI (GitHub Actions) con tests automáticos.
3. Migrar instrucciones largas del README a la Wiki organizada.

Si quieres, puedo generar los workflows de GitHub Actions y un `CONTRIBUTING.md`.
