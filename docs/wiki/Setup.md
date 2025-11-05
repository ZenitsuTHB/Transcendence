# Wiki — Setup (Desarrollo local)

Prerequisitos
- Docker / docker-compose
- Node.js 18+ y npm (opcional, si vas a trabajar el frontend localmente sin docker)

Pasos rápidos
1. Clonar el repositorio:

   git clone <repo-url>
   cd transcendence42

2. Levantar con Docker Compose (todo):

   docker compose up --build

3. Ejecutar el frontend en modo desarrollo (sin docker):

   cd frontend
   npm install
   npm run dev

Variables de entorno
- Revisa `envs_folder/` para plantillas. No subas secretos al repo.

SSL local
- Para pruebas locales el repo incluye certificados de ejemplo en `ssl/`.

Problemas frecuentes
- Si un servicio no arranca revisar logs: `docker compose logs <service>`.
- Si puertos están en uso, cambia los mapeos en `docker-compose.yml`.
