package main

import (
	"fmt"
	"os"

	"github.com/joho/godotenv"
)

func main() {
	err := godotenv.Load()
	if err != nil {
		fmt.Println("No .env file found")
	}
	dbUser := os.Getenv("DB_USER")
	dbPass := os.Getenv("DB_PASS")

	fmt.Println("=== Dummy App Credentials ===")
	fmt.Println("DB User:", dbUser)
	fmt.Println("DB Pass:", dbPass)
}
