## Transcendence42

Transcendence42 es una colección de microservicios y una SPA (frontend) diseñada
para soportar torneos y juegos en línea (ej.: Pong), con autenticación, partidos
remotos, historial de partidas, y herramientas de administración. Este repositorio
contiene servicios back-end, el frontend en TypeScript + Tailwind y recursos para
desplegarlo localmente y en producción.

En este README encontrarás la información esencial para comenzar; la documentación
extendida (guías, detalles de arquitectura y decisiones de diseño) está en la
Wiki del proyecto y en `ANALISI.md`.

Tabla de contenidos
- Introducción
- Arquitectura y servicios
- Requisitos
- Arranque rápido (desarrollo)
- Desarrollo (frontend / servicios)
- Tests y lint
- Despliegue
- Contribuir
- Recursos y enlaces

Arquitectura (resumen)
- Frontend: `frontend/` — SPA en TypeScript, Vite y Tailwind.
- Gateway/API: `services/api-gateway/` — puerta de enlace hacia los microservicios.
- Servicios:
        - `auth-service/` — autenticación y gestión de usuarios.
        - `user-service/` — gestión de datos de usuario y perfiles.
        - `game-service/`, `match-service/` — lógica de juego, matchmaking y partidas.
- Contenerización: Docker y `docker-compose.yml` para orquestar servicios locales.

Requisitos
- Docker >= 20.x y docker-compose (o la integración de Docker Desktop).
- Node.js 18+ (solo si trabajas localmente en frontend sin contenedores).
- npm o pnpm para instalar dependencias del `frontend/` si lo ejecutas local.

Arranque rápido (desarrollo local)
1) Clonar el repositorio:

         git clone <repo-url>
         cd transcendence42

2) Levantar todo con Docker Compose (recomendado):

         docker compose up --build

         - Esto construye/levanta los servicios y el frontend en modo de desarrollo
                 según el `docker-compose.yml` del repo.

3) Acceder a la aplicación:
- Frontend: https://localhost (o la URL/puerto expuesto por compose)
- API Gateway: http://localhost:<puerto-api>

Desarrollo (rápido)
- Frontend local (sin docker):
        cd frontend
        npm install
        npm run dev

- Servicios node (ej. `auth-service`):
        cd services/auth-service
        npm install
        npm run dev

Nota: revisar las variables de entorno en `envs_folder/` y `services/*/ssl` para los certificados locales.

Tests y lint
- Cada servicio contiene scripts npm para lint y test. Ejecuta, por ejemplo:
        cd services/auth-service
        npm test

Despliegue
- Este repo no incluye un pipeline CI/CD por defecto. En `ANALISI.md` hay
        recomendaciones para CI (GitHub Actions), gestión de secretos y despliegue.

Contribuir
- Lee primero `docs/CONTRIBUTING.md` (o crea una issue si no existe).
- Sigue las convenciones de commits y linters del repo.

Wiki y documentación extendida
- En este repositorio hemos añadido archivos semilla en `docs/wiki/`.
- Para contenidos largos, por favor usa la Wiki de GitHub (habilítala en la pestaña
        "Wiki" del repositorio) y copia/pega las páginas de `docs/wiki/` si quieres
        iniciar la wiki desde estos borradores.
- También hay un `ANALISI.md` en la raíz con el análisis técnico y decisiones.

Contacto y recursos
- Autor/Contacto: revisa la metadata del proyecto o abre una issue.

Licencia
- Añade aquí la licencia del proyecto (p.ej. MIT). Si no hay, indica "por definir".

-----

Archivos útiles
- `docker-compose.yml` — orquestación local.
- `envs_folder/` — variables de entorno de ejemplo (no subir secretos).
- `frontend/` — SPA basada en Vite + Tailwind.
- `services/` — microservicios (auth, user, game, match, api-gateway).

Para información detallada, ver `ANALISI.md` y las páginas en `docs/wiki/`.

----
Pequeña nota: este README está pensado para contener lo esencial y enlaces a la
documentación extendida; si quieres, adapto el idioma (inglés) o incluyo ejemplos
de comandos docker-compose más específicos.


[↑TOP↑](#table-of-contents--taula-de-continguts)

---

## CAT

```Markdown
#### Mòdul principal: Utilitzar un framework per construir el backend.
En aquest mòdul principal, es requereix utilitzar un framework web específic per al 
desenvolupament del backend: Fastify amb Node.js. (1 punt) *

#### Mòdul menor: Utilitzar un framework o toolkit per construir el front-end.
El desenvolupament del frontend ha d'utilitzar Tailwind CSS a més de Type-
script, i res més (0.5 punts) *

#### Mòdul menor: Utilitzar una base de dades per al backend i més.
La base de dades designada per a totes les instàncies de BD del projecte és SQLite. Aquesta elecció
assegura la consistència i compatibilitat de dades entre tots els components del projecte i pot
ser un prerequisit per a altres mòduls, com el mòdul de Framework del backend (0.5 punts) *

#### Mòdul principal: Gestió d'usuaris estàndard, autenticació i usuaris a través de tornejos.
◦ Els usuaris poden registrar-se de forma segura al lloc web.
◦ Els usuaris registrats poden iniciar sessió de forma segura.
◦ Els usuaris poden seleccionar un nom de visualització únic per participar en tornejos.
◦ Els usuaris poden actualitzar la seva informació.
◦ Els usuaris poden pujar un avatar, amb una opció per defecte si no se'n proporciona cap.
◦ Els usuaris poden afegir altres com a amics i veure el seu estat en línia.
◦ Els perfils d'usuari mostren estadístiques, com victòries i derrotes.
◦ Cada usuari té un Historial de Partides que inclou jocs 1v1, dates i
detalls rellevants, accessible als usuaris amb sessió iniciada. (1 punt) *

#### Mòdul principal: Implementar autenticació remota.
En aquest mòdul principal, l'objectiu és implementar el següent sistema d'autenticació:
Google Sign-in.
Sorpresa.
Les característiques clau i objectius inclouen:
◦ Integrar el sistema d'autenticació, permetent als usuaris iniciar sessió de forma segura.
◦ Obtenir les credencials i permisos necessaris de l'autoritat per habilitar
l'inici de sessió segur.
◦ Implementar fluxos d'inici de sessió i autorització amigables per a l'usuari que s'adhereixin a les millors pràc-
tiques i estàndards de seguretat.
◦ Assegurar l'intercanvi segur de tokens d'autenticació i informació d'usuari
entre l'aplicació web i el proveïdor d'autenticació.
Aquest mòdul principal pretén proporcionar una autenticació d'usuari remota, oferint als usuaris una
forma segura i convenient d'accedir a l'aplicació web. (1 punt) X 

#### Mòdul principal: Jugadors remots
Ha de ser possible que dos jugadors juguin remotament. Cada jugador es troba en un
ordinador separat, accedint al mateix lloc web i jugant al mateix joc de Pong. (1 punt) X

#### Mòdul principal: Múltiples jugadors
Ha de ser possible tenir més de dos jugadors. Cada jugador necessita control en viu
(per tant, el mòdul "jugadors remots" és altament recomanat). Depèn de tu decidir
com es podria jugar el joc amb 3, 4, 5, 6 o més jugadors. Juntament amb el joc regular
de 2 jugadors, pots definir un nombre específic de jugadors, major que 2, per a aquest
mòdul multijugador. Ex: 4 jugadors podrien jugar en un tauler quadrat, amb cada jugador
controlant un costat únic del quadrat. (1 punt) X

#### Mòdul principal: Afegir un altre joc amb historial d'usuari i matchmaking.
L'objectiu d'aquest mòdul principal és introduir un nou joc, diferent del Pong, i
incorporar característiques com el seguiment de l'historial d'usuari i matchmaking. Les característiques clau
i objectius inclouen:
◦ Desenvolupar un nou joc atractiu per diversificar les ofertes de la plataforma i entretenir
els usuaris.
◦ Implementar el seguiment de l'historial d'usuari per registrar i mostrar les estadístiques individuals de joc
dels usuaris.
◦ Crear un sistema de matchmaking per permetre als usuaris trobar oponents i participar
en partides justes i equilibrades.
◦ Assegurar que l'historial de joc d'usuari i les dades de matchmaking s'emmagatzemin de forma segura i
es mantinguin actualitzades.
◦ Optimitzar el rendiment i la capacitat de resposta del nou joc per proporcionar una
experiència d'usuari agradable. Actualitzar i mantenir regularment el joc per arreglar
errors, afegir noves característiques i millorar el gameplay.
Aquest mòdul principal pretén expandir la teva plataforma introduint un nou joc,
millorant el compromís de l'usuari amb l'historial de gameplay, i facilitant el matchmaking
per a una experiència de joc agradable. (1 punt) X

#### Mòdul principal: Introduir un oponent IA.
En aquest mòdul principal, l'objectiu és incorporar un jugador IA al joc.
Notablement, l'ús de l'algoritme A* no està permès per a aquesta tasca. Les característiques clau
i objectius inclouen:
◦ Desenvolupar un oponent IA que proporcioni una experiència de joc desafiadora i atractiva
per als usuaris.
◦ La IA ha de replicar el comportament humà, el que significa que en la teva implementació d'IA, 
has de simular l'entrada de teclat. La restricció aquí és que
la IA només pot refrescar la seva vista del joc una vegada per segon, requerint que
anticipi rebots i altres accions.
La IA ha d'utilitzar power-ups si has escollit implementar el
mòdul d'opcions de personalització del joc.
◦ Implementar lògica d'IA i processos de presa de decisions que permetin al jugador IA
fer moviments intel·ligents i estratègics.
◦ Explorar algoritmes alternatius i tècniques per crear un jugador IA efectiu
sense dependre d'A*.
◦ Assegurar que la IA s'adapti a diferents escenaris de joc i interaccions d'usuari. (1 punt) X

#### Mòdul menor: Opcions de compliment GDPR amb anonimització d'usuari, gestió de dades
locals i eliminació de compte.
L'objectiu d'aquest mòdul menor és introduir opcions de compliment GDPR que permetin
als usuaris exercir els seus drets de privacitat de dades. Les característiques clau i objectius inclouen:
◦ Implementar característiques compatibles amb GDPR que permetin als usuaris sol·licitar l'anonimització
de les seves dades personals, assegurant que la seva identitat i informació sensible
estiguin protegides.
◦ Proporcionar eines per als usuaris per gestionar les seves dades locals, incloent la capacitat de
veure, editar o eliminar la seva informació personal emmagatzemada dins del sistema.
◦ Oferir un procés simplificat per als usuaris per sol·licitar l'eliminació permanent dels
seus comptes, incloent totes les dades associades, assegurant el compliment amb les regulacions
de protecció de dades.
◦ Mantenir una comunicació clara i transparent amb els usuaris sobre els seus drets
de privacitat de dades, amb opcions fàcilment accessibles per exercir aquests drets.
Aquest mòdul menor pretén millorar la privacitat de l'usuari i la protecció de dades oferint
opcions de compliment GDPR que empoderen els usuaris per controlar la seva informació personal
i exercir els seus drets de privacitat de dades dins del sistema.
Si no estàs familiaritzat amb el Reglament General de Protecció de Dades (GDPR), és
Sorpresa.
essencial entendre els seus principis i implicacions, especialment pel que fa a la
gestió de dades d'usuari i privacitat. El GDPR és un reglament que pretén protegir les
dades personals i privacitat dels individus dins de la Unió Europea (UE) i l'
Àrea Econòmica Europea (AEE). Estableix regles i directrius estrictes per a les organitzacions
sobre com han de gestionar i processar les dades personals.
Per obtenir una millor comprensió del GDPR i els seus requisits, és fortament
recomanat visitar el lloc web oficial de la Comissió Europea sobre protecció de dades¹.
Aquest lloc web proporciona informació completa sobre el GDPR,
incloent els seus principis, objectius i drets d'usuari. També ofereix recursos addicionals
per aprofundir en el tema i assegurar el compliment amb el reglament.
Si no estàs familiaritzat amb el GDPR, si us plau pren el temps per visitar l'enllaç proporcionat
i familiaritzar-te amb els reglaments abans de procedir amb aquest projecte. (0.5 punts) X

#### Mòdul principal: Implementar Autenticació de Dos Factors (2FA) i JWT.
L'objectiu d'aquest mòdul principal és millorar la seguretat i l'autenticació d'usuari
introduint l'Autenticació de Dos Factors (2FA) i utilitzant JSON Web Tokens
(JWT). Les característiques clau i objectius inclouen:
◦ Implementar l'Autenticació de Dos Factors (2FA) com una capa addicional de seguretat
per als comptes d'usuari, requerint que els usuaris proporcionin un mètode de verificació secundari,
com un codi d'una sola vegada, a més de la seva contrasenya.
◦ Utilitzar JSON Web Tokens (JWT) com un mètode segur per a l'autenticació i
autorització, assegurant que les sessions d'usuari i l'accés als recursos es gestionin
de forma segura.
◦ Proporcionar un procés de configuració amigable per a l'usuari per habilitar 2FA, amb opcions per a codis SMS,
aplicacions d'autenticació, o verificació basada en correu electrònic.
◦ Assegurar que els tokens JWT s'emetin i validin de forma segura per prevenir l'accés
no autoritzat als comptes d'usuari i dades sensibles.
Aquest mòdul principal pretén enfortir la seguretat del compte d'usuari oferint l'Autenticació
de Dos Factors (2FA) i millorant l'autenticació i autorització a través de l'ús de JSON Web Tokens (JWT). (1 punt) X

#### Mòdul principal: Dissenyar el Backend com a Microserveis.
L'objectiu d'aquest mòdul principal és arquitecturar el backend del sistema utilitzant un
enfocament de microserveis. Les característiques clau i objectius inclouen:
◦ Dividir el backend en microserveis més petits i lleugerament acoblats, cadascun responsable
de funcions o característiques específiques.
◦ Definir límits clars i interfícies entre microserveis per habilitar el
desenvolupament, desplegament i escalat independents.
◦ Implementar mecanismes de comunicació entre microserveis, com APIs RESTful
o cues de missatges, per facilitar l'intercanvi de dades i coordinació.
◦ Assegurar que cada microservei sigui responsable d'una sola tasca ben definida o
capacitat empresarial, promovent la mantenibilitat i escalabilitat.
Aquest mòdul principal pretén millorar l'arquitectura del sistema adoptant un enfocament
de disseny de microserveis, habilitant una major flexibilitat, escalabilitat i mantenibilitat
dels components del backend. (1 punt) *

#### Mòdul principal: Implementar Tècniques 3D Avançades
Aquest mòdul principal, "Gràfics", se centra en millorar els aspectes visuals del joc
de Pong. Introdueix l'ús de tècniques 3D avançades per crear una experiència de joc
més immersiva. Específicament, el joc de Pong es desenvoluparà utilitzant Babylon.js
per aconseguir els efectes visuals desitjats.
◦ Gràfics 3D Avançats: L'objectiu principal d'aquest mòdul és implementar
tècniques de gràfics 3D avançades per elevar la qualitat visual del joc
de Pong. Utilitzant Babylon.js, l'objectiu és crear efectes visuals impressionants
que submergeixi els jugadors en l'entorn de joc.
◦ Gameplay Immersiu: La incorporació de tècniques 3D avançades millora
l'experiència general de gameplay proporcionant als usuaris un joc de Pong
visualment atractiu i captivador.
◦ Integració Tecnològica: La tecnologia escollida per a aquest mòdul és Babylon.js.
Aquestes eines s'utilitzaran per crear els gràfics 3D, assegurant compatibilitat i
rendiment òptim.
Aquest mòdul principal pretén revolucionar els elements visuals del joc de Pong introduint
tècniques 3D avançades. A través de l'ús de Babylon.js, pretenem proporcionar
als jugadors una experiència de joc immersiva i visualment impressionant. (1 punt) *

#### Mòdul menor: Suport en tots els dispositius.
En aquest mòdul, el focus principal és assegurar que el teu lloc web funcioni perfectament en
tots els tipus de dispositius. Les característiques clau i objectius inclouen:
◦ Assegurar que el lloc web sigui responsiu, adaptant-se a diferents mides de pantalla i orientacions,
proporcionant una experiència d'usuari consistent en ordinadors de sobretaula, portàtils, tauletes
i smartphones.
◦ Assegurar que els usuaris puguin navegar fàcilment i interactuar amb el lloc web utilitzant
diferents mètodes d'entrada, com pantalles tàctils, teclats i ratolins, depenent del
dispositiu que estiguin utilitzant.
Aquest mòdul pretén proporcionar una experiència consistent i amigable per a l'usuari en tots els dispositius,
maximitzant l'accessibilitat i la satisfacció de l'usuari. (0.5 punts) X

#### Mòdul menor: Ampliar la Compatibilitat del Navegador.
En aquest mòdul menor, l'objectiu és millorar la compatibilitat de l'aplicació web
afegint suport per a un navegador web adicional. Les característiques clau i
objectius inclouen:
◦ Estendre el suport del navegador per incloure un navegador web adicional, assegurant que
els usuaris puguin accedir i utilitzar l'aplicació sense problemes.
◦ Realitzar proves exhaustives i optimització per assegurar que l'aplicació web
funcioni correctament i es mostri correctament en el navegador nouvament suportat.
◦ Abordar qualsevol problema de compatibilitat o discrepàncies de renderització que puguin sorgir en
el navegador web afegit.
◦ Assegurar una experiència d'usuari consistent en tots els navegadors suportats, mantenint
la usabilitat i funcionalitat.
Aquest mòdul menor pretén ampliar l'accessibilitat de l'aplicació web
suportant un navegador web adicional, proporcionant als usuaris més opcions per a la seva
experiència de navegació. (0.5 punts) X

#### Mòdul menor: Suport multiidioma.
En aquest mòdul menor, l'objectiu és assegurar que el teu lloc web suporti múltiples
idiomes per atendre una base d'usuaris diversa. Les característiques clau i objectius inclouen:
◦ Implementar suport per a un mínim de tres idiomes al lloc web per
acomodar una audiència àmplia.
Sorpresa.
◦ Proporcionar un commutador d'idioma o selector que permeti als usuaris canviar fàcilment
l'idioma del lloc web segons les seves preferències.
◦ Traduir el contingut essencial del lloc web, com menús de navegació, encapçalaments i
informació clau, als idiomes suportats.
◦ Assegurar que els usuaris puguin navegar i interactuar amb el lloc web sense problemes,
independentment de l'idioma seleccionat.
◦ Considerar utilitzar paquets d'idioma o biblioteques de localització per simplificar el
procés de traducció i mantenir la consistència entre diferents idiomes.
◦ Permetre als usuaris establir el seu idioma preferit com a predeterminat per a visites posteriors.
Aquest mòdul menor pretén millorar l'accessibilitat i inclusivitat del teu lloc web
oferint contingut en múltiples idiomes, fent-lo més amigable per a una audiència internacional diversa. (0.5 punts) X

#### Mòdul principal: Reemplaçar el Pong Bàsic amb Pong del Costat del Servidor i Implementar una API.
En aquest mòdul principal, l'objectiu és reemplaçar el joc de Pong bàsic amb un
joc de Pong del costat del servidor, acompanyat de la implementació d'una API. Les característiques clau i
objectius inclouen:
◦ Desenvolupar lògica del costat del servidor per al joc de Pong per gestionar el gameplay, moviment de la pilota,
puntuació i interaccions del jugador.
◦ Crear una API que exposi els recursos necessaris i endpoints per interactuar
amb el joc de Pong, permetent l'ús parcial del joc via la Interfície de Línia de Comandaments (CLI)
i interfície web.
◦ Dissenyar i implementar els endpoints de l'API per suportar la inicialització del joc, controls del jugador
i actualitzacions de l'estat del joc.
◦ Assegurar que el joc de Pong del costat del servidor sigui responsiu, proporcionant una experiència
de joc atractiva i agradable.
◦ Integrar el joc de Pong del costat del servidor amb l'aplicació web, permetent als usuaris
jugar al joc directament al lloc web.
Aquest mòdul principal pretén elevar el joc de Pong migrant-lo al costat del servidor,
habilitant la interacció tant a través d'una interfície web com CLI mentre ofereix una
API per a l'accés fàcil als recursos i característiques del joc. (1 punt) X
```

[↑TOP↑](#table-of-contents--taula-de-continguts)

---

## Microservices Architecture Detailed

### **Main Structure**

```
ft_transcendence/
├── services/
│   ├── api-gateway/          # Single entry point (3001)
│   ├── auth-service/         # JWT Authentication (3002)
│   ├── user-service/         # User/profile management + Friends (3003)
│   ├── game-service/         # Pong logic + WebSockets (3004)
│   └── match-service/        # History/statistics (3005)
├── frontend/                 # React SPA (3000)
├── shared/                   # Shared TypeScript types
├── database/                 # SQLite per service
└── docker-compose.yml        # Complete orchestration
```

### **How the SPA Works**

**1. Communication Flow:**
```
Frontend (React) → API Gateway → Specific Microservice → SQLite
```

**2. Routing & Navigation:**
```typescript
// Frontend routing
/login        → auth-service
/profile      → user-service  
/game         → game-service + WebSockets
/leaderboard  → match-service
```

**3. State Management:**
```typescript
// Context API for global state management
UserContext     → Authenticated user
GameContext     → Current game state
MatchContext    → History and statistics
SocketContext   → WebSocket connections
```

### **Work Distribution (5 People)**

**Person 1: Frontend Lead**
- React SPA + Tailwind CSS
- Routing and navigation
- Shared UI components
- Integration with all services

**Person 2: Auth + User Services**
- `auth-service`: JWT, login/register
- `user-service`: Profiles, avatars
- Session and permission management

**Person 3: Game Engine**
- `game-service`: Pong logic
- Babylon.js 3D rendering
- WebSockets for multiplayer
- Game physics algorithms

**Person 4: Data & Analytics**
- `match-service`: Match history
- Statistics and rankings
- SQLite database design
- Reports and analytics

**Person 5: Infrastructure**
- `api-gateway`: Nginx/Fastify proxy
- Docker + Docker Compose
- CI/CD and deployment

###  **Data Architecture**

**Each service has its own SQLite DB:**
```
auth-service/db/     → users_auth.db        (credentials, tokens)
user-service/db/     → users_profiles.db    (profiles, avatars, friendships)
game-service/db/     → games_state.db       (game states)
match-service/db/    → matches_history.db   (history, statistics)
```

## **Real Workflow Examples**

### **Example: User wants to play a match**

1. **Frontend** → HTTP request to `https://localhost/api/game/create`
2. **API Gateway** → Verifies JWT token with **Auth Service**
3. **API Gateway** → Redirects to **Game Service**
4. **Game Service** → Queries **User Service** for player data
5. **Game Service** → Creates match and establishes WebSocket
6. **Game Service** → Notifies **Match Service** of game start
7. **Match Service** → Updates statistics and notifies friends via User Service

### **Example: User registration**

1. **Frontend** → POST `https://localhost/api/auth/register`
2. **API Gateway** → Redirects to **Auth Service**
3. **Auth Service** → Creates credentials in `users_auth.db`
4. **Auth Service** → Calls **User Service** to create profile
5. **User Service** → Creates profile in `users_profiles.db`
6. **Auth Service** → Generates JWT token
7. **Frontend** → Receives token and redirects to dashboard

### **Example: Real-time game session**

1. **Frontend** → WebSocket connection to `wss://localhost/api/game/ws`
2. **API Gateway** → Proxies WebSocket to **Game Service**
3. **Game Service** → Validates player authentication
4. **Game Service** → Updates game state in `games_state.db`
5. **Game Service** → Broadcasts game events to all players
6. **Game Service** → Sends match events to **Match Service**
7. **Match Service** → Records move history and statistics

### **Architecture Overiview Connections**

┌─────────────────┐    ┌─────────────────┐
│   HTTP (80)     │───▶│   HTTPS (443)   │
│   Redirect      │    │   API Gateway   │
│   Server        │    │   (SSL)         │
└─────────────────┘    └─────────────────┘
                              │
                              │ Routes to:
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
        ▼                     ▼                     ▼
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│ Auth Service│    │ User Service│    │ Game Service│
│   (SSL)     │    │   (SSL)     │    │   (SSL)     │
└─────────────┘    └─────────────┘    └─────────────┘
        │                     │                     │
        ▼                     ▼                     ▼
┌─────────────┐    ┌─────────────┐
│Match Service│    │  Frontend   │
│   (SSL)     │    │  (No SSL)   │
└─────────────┘    └─────────────┘