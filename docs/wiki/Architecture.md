# Wiki — Arquitectura

Visión general
- Frontend (SPA) <-> API Gateway <-> Microservicios

Componentes y responsabilidades
- Frontend (`frontend/`): UI, autenticación cliente, integración SSE/WebSocket
- API Gateway (`services/api-gateway/`): enrutamiento, autenticación centralizada,
  agregación de respuestas.
- Auth Service: login, registro, JWT, OAuth (Google), 2FA (si implementado).
- User Service: perfiles, historial, estadísticas.
- Game/Match Services: lógica de juego, sincronización de partidas, matchmaking.

Comunicación entre servicios
- REST para consultas y comandos simples.
- WebSockets / SSE para eventos en tiempo real (estado de partidas, presencia).

Datos y persistencia
- SQLite en desarrollo; evaluar migración a sistema relacional en producción.

Escalado y despliegue
- Contenerizar cada servicio; en producción usar Kubernetes o similar para
  escalado automátizado.

Diagramas (texto)

Frontend -> API Gateway -> Auth Service
                    -> User Service
                    -> Game Service -> Match Service

Recomendaciones
- Documentar contratos HTTP (OpenAPI) si la API va a ser consumida por terceros.
- Añadir monitorización y métricas (Prometheus / Grafana) para servicios críticos.
