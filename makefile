.PHONY: build docker-up docker-down up down restart logs psql migrate-up migrate-down

build:
	go build -o bin/cli-health-checker cmd/main.go

docker-up:
	docker run -d \
  --name health_checker_db \
  -e POSTGRES_USER=health_checker_user \
  -e POSTGRES_PASSWORD=password \
  -e POSTGRES_DB=health_checker \
  -p 5432:5432 \
  -v health_checker_db_data:/var/lib/postgresql/data \
  postgres:16

docker-down:
	docker stop health_checker_db || true
	docker rm health_checker_db || true
	docker volume rm health_checker_db_data || true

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
		--network host \
		-v $(PWD)/migrations:/migrations \
		migrate/migrate \
		-path=/migrations \
		-database "postgres://health_checker_user:password@localhost:5432/health_checker?sslmode=disable" up

migrate-down:
	docker run --rm \
		--network host \
		-v $(PWD)/migrations:/migrations \
		migrate/migrate \
		-path=/migrations \
		-database "postgres://health_checker_user:password@localhost:5432/health_checker?sslmode=disable" down
