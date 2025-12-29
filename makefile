.PHONY: up down restart logs psql clean

# Docker
up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose down
	docker compose up -d

logs:
	docker compose logs -f

psql:
	docker exec -it health_checker_db psql -U health_checker_user -d health_checker

migrate-up:
	docker run --rm \
		--network cli-health-checker_default \
		-v $(PWD)/migrations:/migrations \
		migrate/migrate \
		-path=/migrations \
		-database "postgres://health_checker_user:password@health_checker_db:5432/health_checker?sslmode=disable" up

migrate-down:
	docker run --rm \
		--network cli-health-checker_default \
		-v $(PWD)/migrations:/migrations \
		migrate/migrate \
		-path=/migrations \
		-database "postgres://health_checker_user:password@health_checker_db:5432/health_checker?sslmode=disable" down
