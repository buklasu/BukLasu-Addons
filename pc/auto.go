package main

// Keeps the installed addons really up to date: every check compares the files in
// the game with the newest release and puts it in when they differ. It never writes
// over files the user has changed, and never undoes a version he picked himself.

import (
	"sync"
	"time"
)

type wait struct{ tag, why string } // why: "mine" or "game"

var (
	ticking sync.Once
	tick    = time.Minute
)

func (a *App) refresh(force bool) {
	a.check(force)
	a.auto()
}

func (a *App) auto() {
	s := a.state()
	if !s.Auto || !s.AutoCheck || s.Checking || s.Busy {
		return
	}
	var ids []string
	for _, r := range s.Rows {
		if r.Update && r.Installed && r.Wait == "" {
			ids = append(ids, r.ID)
		}
	}
	if len(ids) > 0 {
		_ = a.start(ids, func(x Addon) (string, error) { return a.install(x, "", true) })
	}
}

// keepFresh works for as long as the window is open.
func (a *App) keepFresh() {
	for range time.Tick(tick) {
		a.mu.Lock()
		every := 30 * time.Minute
		if a.set.Key != "" { // GitHub allows far more questions with a key
			every = 10 * time.Minute
		}
		off := a.set.NoCheck || a.set.NoAuto || a.busy || a.checking
		due := time.Since(a.fetched) >= every
		game := false
		for _, w := range a.waits {
			game = game || w.why == "game"
		}
		a.mu.Unlock()
		switch {
		case off:
		case due:
			a.refresh(true)
		case game && !gameRunning():
			a.mu.Lock()
			for id, w := range a.waits {
				if w.why == "game" {
					delete(a.waits, id)
				}
			}
			a.mu.Unlock()
			a.auto()
		}
	}
}

// hold keeps the version the user has chosen until something newer comes out.
func (a *App) hold(id, tag string) {
	a.mu.Lock()
	defer a.mu.Unlock()
	rels := a.releases[id]
	if len(rels) == 0 {
		return
	}
	if a.set.Held == nil {
		a.set.Held = map[string]string{}
	}
	if tag == "" || tag == rels[0].Tag {
		delete(a.set.Held, id)
	} else {
		a.set.Held[id] = rels[0].Tag
	}
	a.save()
}
