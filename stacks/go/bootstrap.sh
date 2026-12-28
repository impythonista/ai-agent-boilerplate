#!/bin/bash
set -e
PROJECT_NAME=$1
echo "Select Go Framework: 1) net/http  2) Gin  3) Fiber  4) Skip"
read -p "Choice [1-4]: " FW
if [ "$FW" != "4" ]; then go mod init "$PROJECT_NAME" && mkdir -p cmd/api internal/handler; fi
case $FW in
  1) printf 'package main\nimport ("fmt"; "net/http")\nfunc main() { mux := http.NewServeMux(); mux.HandleFunc("GET /health", func(w http.ResponseWriter, r *http.Request) { fmt.Fprintln(w, "ok") }); http.ListenAndServe(":8080", mux) }\n' > cmd/api/main.go ;;
  2) go get -u https://github.com && printf 'package main\nimport "https://github.com"\nfunc main() { r := gin.Default(); r.GET("/health", func(c *gin.Context) { c.JSON(200, gin.H{"status": "ok"}) }); r.Run(":8080") }\n' > cmd/api/main.go ;;
  3) go get -u https://github.com && printf 'package main\nimport "https://github.com"\nfunc main() { app := fiber.New(); app.Get("/health", func(c *fiber.Ctx) error { return c.JSON(fiber.Map{"status": "ok"}) }); app.Listen(":8080") }\n' > cmd/api/main.go ;;
  *) echo "Skipping Go scaffolding." ;;
esac
