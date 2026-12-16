package main

import (
	_ "embed"
	"encoding/json"
	"html/template"
	"log"
	"net/http"
	"os"
	"runtime"
	"time"
)

//go:embed index.html
var indexHTML string

func main() {
	page := template.Must(template.New("index").Parse(indexHTML))
	hostname, err := os.Hostname()
	if err != nil {
		log.Fatal(err)
	}

	details := map[string]string{
		"status":   "ok",
		"service":  "golang",
		"version":  runtime.Version(),
		"hostname": hostname,
	}

	http.HandleFunc("/health", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		w.Header().Set("Cache-Control", "no-store")
		if err := json.NewEncoder(w).Encode(details); err != nil {
			log.Print(err)
		}
	})

	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path != "/" {
			http.NotFound(w, r)
			return
		}
		w.Header().Set("Content-Type", "text/html; charset=utf-8")
		if err := page.Execute(w, details); err != nil {
			log.Print(err)
		}
	})

	server := &http.Server{
		Addr:              ":8080",
		ReadHeaderTimeout: 5 * time.Second,
		WriteTimeout:      10 * time.Second,
		IdleTimeout:       60 * time.Second,
	}
	log.Println("Go HTTP server is listening on :8080")
	log.Fatal(server.ListenAndServe())
}
