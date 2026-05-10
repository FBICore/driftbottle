package main

import (
	"context"
	"log"
	"os"

	"driftbottle/backend/bottle"

	"github.com/gin-gonic/gin"
	"github.com/redis/go-redis/v9"
)

func main() {
	addr := os.Getenv("REDIS_ADDR")
	if addr == "" {
		addr = "localhost:6379"
	}

	rdb := redis.NewClient(&redis.Options{Addr: addr})
	if err := rdb.Ping(context.Background()).Err(); err != nil {
		log.Fatalf("redis connect failed: %v", err)
	}

	store := bottle.NewStore(rdb)

	// Auto-seed on first run if pool is empty
	exists, err := store.Exists()
	if err != nil {
		log.Fatalf("redis check failed: %v", err)
	}
	if !exists {
		if err := store.Seed(bottle.DefaultBottles()); err != nil {
			log.Fatalf("seed failed: %v", err)
		}
		log.Println("seeded 5 default bottles")
	}

	r := gin.Default()
	bottle.NewHandler(store).RegisterRoutes(r)

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}
	log.Printf("driftbottle backend listening on :%s", port)
	r.Run(":" + port)
}
