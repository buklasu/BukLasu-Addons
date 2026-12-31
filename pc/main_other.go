//go:build !windows

// Test stand: the same window in a browser, against a made-up GitHub.
package main

import (
	"encoding/json"
	"net"
	"net/http"
	"os"
	"time"
)

func main() {
	if v := os.Getenv("FAKE"); v != "" {
		apiBase, rawBase = v, v
	}
	app := newApp(os.Getenv("DATA"))
	countTick = time.Second
	go app.countLoop()
	if v := os.Getenv("BREAK"); v != "" && v == version { // a launcher that will not start
		os.Exit(3)
	}
	startWait, tick = 8*time.Second, time.Second
	firstWait, secondWait, stallWait = time.Second, 2*time.Second, 2*time.Second
	var door net.Listener
	open := func() {
		for i := 0; i < 50; i++ {
			l, err := net.Listen("tcp", "127.0.0.1:8099")
			if err == nil {
				door = l
				srv := &http.Server{}
				srv.SetKeepAlivesEnabled(false)
				go srv.Serve(l)
				return
			}
			time.Sleep(100 * time.Millisecond)
		}
		os.Exit(4)
	}
	app.release, app.reclaim, app.quit = func() { door.Close() }, open, func() { os.Exit(0) }
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "text/html")
		w.Write(page)
	})
	http.HandleFunc("/rpc", func(w http.ResponseWriter, r *http.Request) {
		var in struct {
			Method string
			Args   Args
		}
		json.NewDecoder(r.Body).Decode(&in)
		out, err := app.call(in.Method, in.Args)
		if err != nil {
			w.WriteHeader(500)
			w.Write([]byte(err.Error()))
			return
		}
		json.NewEncoder(w).Encode(out)
	})
	open()
	select {}
}
