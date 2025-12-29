package checker

import (
	"net/http"
	"time"

	"health-checker/internal/models"
)

func CheckURL(url string) models.HealthCheck {
	var durationMs *int

	start := time.Now()
	res, err := http.Get(url)
	if err == nil {
		d := int(time.Since(start).Milliseconds())
		durationMs = &d
	}

	status := "down"

	if err == nil && res.StatusCode == 200 {
		status = "up"
	}

	return models.HealthCheck{
		URL:            url,
		Status:         status,
		ResponseTimeMs: durationMs,
		CheckedAt:      time.Now(),
	}
}
