package main

import (
	"health-checker/internal/checker"
	"health-checker/internal/db"
	"log"
)

func main() {
	db.Connect()

	hc := checker.CheckURL("https://www.worldtabletennis.com/home")

	if err := db.InsertHealthCheck(hc); err != nil {
		log.Fatal("Failed to insert health check:", err)
	}
	log.Println("✅ Health check saved for", hc.URL)

}
