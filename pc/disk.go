package main

// settings.json and manual.json are also written from outside, when an addon is
// put into the game by hand, so they are read again whenever they change.

import (
	"bytes"
	"encoding/json"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"time"
)

type Manual struct {
	Version string `json:"version"`
	At      string `json:"at"`
}

// readJSON also takes files saved by PowerShell, which puts a mark in front.
func readJSON(file string, out any) error {
	b, err := os.ReadFile(file)
	if err != nil {
		return err
	}
	return json.Unmarshal(bytes.TrimPrefix(b, []byte("\xef\xbb\xbf")), out)
}

func writeWhole(file string, v any) error {
	b, err := json.MarshalIndent(v, "", "  ")
	if err != nil {
		return err
	}
	tmp := strings.TrimSuffix(file, ".json") + ".tmp"
	if err := os.WriteFile(tmp, b, 0o600); err != nil {
		return err
	}
	return os.Rename(tmp, file)
}

func (a *App) settingsFile() string { return filepath.Join(a.data, "settings.json") }
func (a *App) manualFile() string   { return filepath.Join(a.data, "manual.json") }

func stamp(file string) string {
	s, err := os.Stat(file)
	if err != nil {
		return ""
	}
	return s.ModTime().String() + strconv.FormatInt(s.Size(), 10)
}

// reload takes the settings from the disk. Half-written files are left for later.
// Call it with the lock held.
func (a *App) reload() {
	now := stamp(a.settingsFile())
	if now == "" || now == a.seen {
		return
	}
	var s Settings
	if readJSON(a.settingsFile(), &s) != nil {
		return
	}
	a.seen = now
	if s.Folder == "" {
		s.Folder = a.set.Folder
	}
	if s.Installed == nil {
		s.Installed = map[string]string{}
	}
	if s.Enabled == nil {
		s.Enabled = map[string]bool{}
	}
	a.set = s
}

func (a *App) manuals() map[string]Manual {
	m := map[string]Manual{}
	_ = readJSON(a.manualFile(), &m)
	return m
}

// forgetManual: the launcher has put its own files there.
func (a *App) forgetManual(id string) {
	m := map[string]json.RawMessage{}
	if readJSON(a.manualFile(), &m) != nil || m[id] == nil {
		return
	}
	delete(m, id)
	_ = writeWhole(a.manualFile(), m)
}

func manualTime(at string) string {
	t, err := time.Parse(time.RFC3339, at)
	if err != nil {
		return ""
	}
	return t.Format("02.01 15:04")
}

// build is N in v1.2.3-buklasuN, or -1.
func build(tag string) int {
	if i := strings.LastIndex(tag, "-buklasu"); i >= 0 {
		if n, err := strconv.Atoi(tag[i+len("-buklasu"):]); err == nil {
			return n
		}
	}
	return -1
}

// What GitHub said last time, so the window is never empty while it asks again.
type lastTime struct {
	Addons   []Addon              `json:"addons"`
	Private  []string             `json:"private"`
	Releases map[string][]Release `json:"releases"`
}

func (a *App) lastFile() string { return filepath.Join(a.data, "last.json") }

func (a *App) keep() {
	l := lastTime{Addons: a.addons, Releases: a.releases}
	for _, x := range a.addons {
		if x.Private {
			l.Private = append(l.Private, x.ID)
		}
	}
	_ = os.MkdirAll(a.data, 0o700)
	_ = writeWhole(a.lastFile(), l)
}

func (a *App) recall() {
	var l lastTime
	if readJSON(a.lastFile(), &l) != nil || len(l.Addons) == 0 {
		var c catalog
		_ = json.Unmarshal([]byte(bundledCatalog), &c)
		a.addons = c.Addons
		sort.SliceStable(a.addons, func(i, j int) bool { return rank(a.addons[i]) < rank(a.addons[j]) })
		return
	}
	for _, id := range l.Private {
		for i := range l.Addons {
			if l.Addons[i].ID == id {
				l.Addons[i].Repo, l.Addons[i].Private = privateRepo, a.set.Key != ""
			}
		}
	}
	for _, x := range l.Addons {
		if x.Repo != privateRepo || x.Private { // without the key they are not shown
			a.addons = append(a.addons, x)
		}
	}
	if l.Releases != nil {
		a.releases = l.Releases
	}
}
