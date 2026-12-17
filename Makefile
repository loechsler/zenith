up:
	docker compose up -d

down:
	docker compose down

build:
	docker compose build --no-cache

logs:
	docker compose logs -f --tail 100

restart:
	docker compose restart

ps:
	docker compose ps

bash-%:
	docker compose exec $* bash
