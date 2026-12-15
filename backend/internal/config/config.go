package config

import "os"

type Config struct {
	Addr        string
	DatabaseURL string
	Version     string
}

func Load() Config {
	return Config{
		Addr:        env("ADDR", ":8080"),
		DatabaseURL: env("DATABASE_URL", "postgres://gritech:gritech@localhost:5432/gritech?sslmode=disable"),
		Version:     env("APP_VERSION", "0.1.0"),
	}
}

func env(key, def string) string {
	if v := os.Getenv(key); v != "" {
		return v
	}
	return def
}
