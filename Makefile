# ft_transcendence - Makefile
NAME = ft_transcendence
COMPOSE = docker compose
# use command shell to execute bash and doble $$ for use inside Makefile
#HOST_IP = $(shell hostname -I | awk '{print $$1}')

.PHONY: all up build start down restart re clean fclean logs ps \
		help build-no-cache exec-api exec-auth exec-backend exec-frontend exec-game update-dns

.PHONY: docker-volumes-dry-run docker-volumes-clean docker-old-list docker-old-remove

# Compile and start all services with dynamic DNS update
#all: update-dns build

# Update dynamic DNS (DuckDNS)
#update-dns:
#	@bash ./update_dns.sh

# Compile and start all services without dynamic DNS update
all: build

# Start services (without forcing rebuild)
start:
	$(COMPOSE) up -d

up: start

# Build and start (force rebuild)
build:
	$(COMPOSE) up --build -d

down:
	$(COMPOSE) down

# Restart without rebuilding
restart: down start

# Build without cache
build-no-cache:
	$(COMPOSE) build --no-cache
	$(COMPOSE) up -d

# Full rebuild (force rebuild)
re: fclean build

# Full clean (containers and volumes) with dynamic DNS update
# clean: update-dns
# 	$(COMPOSE) down -v || true
# 	docker system prune -f || true

clean:
	$(COMPOSE) down -v || true
	docker system prune -f || true

fclean: clean
	$(COMPOSE) down -v --rmi all --remove-orphans
	docker system prune -af --volumes

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

img:
	$(COMPOSE) images

# Simple query: list all containers and images (for review)
docker-old-list:
	@echo "== Containers (all) =="; \
	docker ps -a; \
	echo ""; \
	@echo "== Images (all) =="; \
	docker images

# Remove all containers and project images matching ft_transcendence-* (non-interactive)
docker-old-remove:
	@echo "Stopping and removing all containers..."; \
	containers=$$(docker ps -a -q); \
	if [ -n "$$containers" ]; then \
		docker rm -f $$containers || true; \
	else \
		echo "No containers to remove."; \
	fi; \
	@echo "Removing images matching ft_transcendence-*..."; \
	imgs=$$(docker images --format '{{.Repository}}:{{.Tag}} {{.ID}}' | awk '/^ft_transcendence-/{print $$1}'); \
	if [ -n "$$imgs" ]; then \
		for i in $$imgs; do docker rmi --force $$i || true; done; \
	else \
		echo "No ft_transcendence-* images found."; \
	fi; \
	@echo "Done."

# Execute bash interactiu en cada contenidor
exec-api:
	$(COMPOSE) exec -it api-gateway sh

exec-auth:
	$(COMPOSE) exec -it auth-service sh

exec-frontend:
	$(COMPOSE) exec -it frontend sh

exec-game:
	$(COMPOSE) exec -it game-service sh

exec-user:
	$(COMPOSE) exec -it user-service sh

exec-match:
	$(COMPOSE) exec -it match-service sh

help:
	@echo "$(NAME) - Comandes disponibles:"
	@echo ""
	@echo "  make            - Build and start all services (default)"
	@echo "  make start      - Start services without rebuild"
	@echo "  make up         - Alias for start"
	@echo "  make build      - Build and start with forced rebuild"
	@echo "  make build-no-cache - Build without cache"
	@echo "  make down       - Stop all services"
	@echo "  make restart    - Stop and start services"
	@echo "  make re         - Full rebuild (clean + build)"
	@echo "  make clean      - Clean containers and volumes"
	@echo "  make fclean     - Full clean (all containers and images)"
	@echo "  make logs       - Show logs in real time"
	@echo "  make ps         - Show container status"
	@echo "  make img        - Show docker images"
	@echo ""
	@echo "  make exec-api       - Execute shell in api-gateway"
	@echo "  make exec-auth      - Execute shell in auth-service"
	@echo "  make exec-frontend  - Execute shell in frontend"
	@echo "  make exec-game      - Execute shell in game-service"
	@echo "  make exec-user      - Execute shell in user-service"
	@echo "  make exec-match     - Execute shell in match-service"
	@echo "  make docker-volumes-dry-run - Show volumes in use and containers that reference them (no changes)"
	@echo "  make docker-volumes-clean   - Stop containers using active volumes and remove those volumes (confirmation required). Use FORCE=1 to skip confirmation."
	@echo "  make docker-old-list        - List all containers and images (for review)"
	@echo "  make docker-old-remove      - Remove all containers and remove project images (ft_transcendence-*). VERY DESTRUCTIVE"
