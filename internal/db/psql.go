package db

import (
	"database/sql"
	"log"

	"health-checker/internal/models"

	_ "github.com/lib/pq"
)

var DB *sql.DB

func Connect() {
	var err error
	DB, err = sql.Open("postgres", "postgres://health_checker_user:password@localhost:5432/health_checker?sslmode=disable")
	if err != nil {
		log.Fatal("Cannot connect to DB:", err)
	}

	if err := DB.Ping(); err != nil {
		log.Fatal("Cannot ping DB:", err)
	}

	log.Println("✅ Connected to Postgres")
}

func InsertHealthCheck(h models.HealthCheck) error {
	query := `
		INSERT INTO health_checks (id, url, status, response_time_ms, checked_at)
		VALUES (gen_random_uuid(), $1, $2, $3, $4)
	`
	_, err := DB.Exec(query, h.URL, h.Status, h.ResponseTimeMs, h.CheckedAt)
	if err != nil {
		log.Println("Error inserting health check:", err)
	}
	return err
}
