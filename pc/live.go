package main

// Watches the saved file of BukLasu Path. When a level 60 character wears something
// new, the simulator counts quietly in the background what every item would bring to
// that very gear, and the answers are put where the addon reads them: Data/Own.lua.
// The game reads them at the next /reload.

import (
	"archive/zip"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log"
	"net"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"slices"
	"sort"
	"strings"
	"time"
)

const (
	simRepo = "wowsims/forever"
	ownFile = "BukLasuShopping/Data/Own.lua" // written by the launcher, so never "your own change"
)

type CountRow struct {
	Name   string      `json:"name"`
	Class  string      `json:"class"`
	Level  int         `json:"level"`
	At     string      `json:"at"`
	State  string      `json:"state"` // low, none, wait, now, old, ok
	Builds int         `json:"builds"`
	All    int         `json:"all"`
	Specs  []CountSpec `json:"specs"`
}

type CountSpec struct {
	ID   string  `json:"id"`
	Done bool    `json:"done"`
	Base float64 `json:"base"`
	Full float64 `json:"full"`
}

type Count struct {
	On    bool       `json:"on"`
	Phase string     `json:"phase"`
	Pct   float64    `json:"pct"`
	Error string     `json:"error"`
	Rows  []CountRow `json:"rows"`
	Path  string     `json:"path"` // "", none, old: whether the addon can read the answers
}

type counter struct {
	chars  []simChar
	stamps map[string]string
	done   map[string]ownChar
	data   *simData
	now    string // the character counted right now
	phase  string
	pct    float64
	err    string
	retry  time.Time
	tries  int
}

func (a *App) ownStore() string { return filepath.Join(a.data, "own.json") }

func (a *App) savedFiles() []string {
	a.mu.Lock()
	dir := a.set.Folder
	a.mu.Unlock()
	if dir == "" {
		return nil
	}
	root := filepath.Dir(filepath.Dir(dir))
	files, _ := filepath.Glob(filepath.Join(root, "WTF", "Account", "*", "SavedVariables", "BukLasuShopping.lua"))
	return files
}

// look reads the saved files again when the game has written them.
func (a *App) look() {
	files := a.savedFiles()
	fresh, changed := map[string]string{}, false
	for _, f := range files {
		fresh[f] = stamp(f)
		changed = changed || fresh[f] != a.count.stamps[f]
	}
	if !changed && len(files) == len(a.count.stamps) {
		return
	}
	var all []simChar
	for _, f := range files {
		b, err := os.ReadFile(f)
		if err == nil {
			var c []simChar
			if c, err = readChars(string(b)); err == nil {
				all = append(all, c...)
			}
		}
		if err != nil { // the game is just writing it: once more in a moment
			log.Println("count: read:", err)
			return
		}
	}
	a.mu.Lock()
	a.count.chars, a.count.stamps = all, fresh
	a.count.retry = time.Time{}
	a.mu.Unlock()
}

// version: new sets are counted again just like a new simulator.
func (d *simData) version() string { return d.Sim + "/" + d.Sets }

func (d *simData) builds(class string) []string {
	var out []string
	for id, b := range d.Builds {
		if b.Class == class {
			out = append(out, id)
		}
	}
	sort.Strings(out)
	return out
}

// missing gives the builds of a character that are not counted for what it wears now,
// the one chosen in the addon first. Call it with the lock held.
func (a *App) missing(c simChar) []string {
	if c.Level < 60 || len(c.Worn) < 8 || a.count.data == nil {
		return nil
	}
	was := a.count.done[c.Key]
	var out []string
	for _, id := range a.count.data.builds(c.Class) {
		if was.Sign == c.Sign && was.Sim == a.count.data.version() && was.Builds[id] != nil {
			continue
		}
		if id == c.Build {
			out = append([]string{id}, out...)
		} else {
			out = append(out, id)
		}
	}
	return out
}

func (a *App) countState() Count {
	n := &a.count
	s := Count{On: !a.set.NoCount, Phase: n.phase, Pct: n.pct, Error: n.err, Rows: []CountRow{}}
	path := filepath.Join(a.set.Folder, "BukLasuShopping")
	if !isDir(path) {
		s.Path = "none"
	} else if !exists(filepath.Join(path, "Data", "Own.lua")) {
		s.Path = "old"
	}
	for _, c := range n.chars {
		r := CountRow{Name: c.Name, Class: c.Class, Level: c.Level}
		was := n.done[c.Key]
		if n.data != nil {
			r.All = len(n.data.builds(c.Class))
		}
		todo := a.missing(c)
		left := len(todo)
		if n.data != nil && c.Level >= 60 {
			for _, id := range n.data.builds(c.Class) {
				x := CountSpec{ID: id, Done: !slices.Contains(todo, id) && was.Builds[id] != nil}
				if x.Done {
					x.Base, x.Full = was.Builds[id].Base, was.Builds[id].Full
				}
				r.Specs = append(r.Specs, x)
			}
		}
		r.Builds = r.All - left
		if len(was.Builds) > 0 {
			r.At = was.At.Format("02.01, 15:04")
		}
		switch {
		case c.Level < 60:
			r.State = "low"
		case r.All == 0 || len(c.Worn) < 8:
			r.State = "none"
		case n.now == c.Key:
			r.State = "now"
		case left == 0:
			r.State = "ok"
		case r.At != "" && was.Sign != c.Sign:
			r.State = "old"
		default:
			r.State = "wait"
		}
		s.Rows = append(s.Rows, r)
	}
	sort.SliceStable(s.Rows, func(i, j int) bool { return s.Rows[i].Level > s.Rows[j].Level })
	return s
}

// putOwn writes all the answers for the addon, when it is there and new enough to read them.
func (a *App) putOwn() {
	a.mu.Lock()
	to := filepath.Join(a.set.Folder, filepath.FromSlash(ownFile))
	var all []ownChar
	for _, k := range sortedKeys(a.count.done) {
		if c := a.count.done[k]; len(c.Builds) > 0 {
			all = append(all, c)
		}
	}
	a.mu.Unlock()
	if len(all) == 0 || !exists(to) {
		return
	}
	text := []byte(ownLua(all))
	if b, err := os.ReadFile(to); err == nil && string(b) == string(text) {
		return
	}
	tmp := to + ".tmp"
	if err := os.WriteFile(tmp, text, 0o644); err != nil {
		log.Println("count: write:", err)
		return
	}
	if err := os.Rename(tmp, to); err != nil {
		_ = os.Remove(tmp)
		log.Println("count: write:", err)
	}
}

func (a *App) countPhase(phase string, pct float64) {
	a.mu.Lock()
	a.count.phase, a.count.pct = phase, pct
	a.mu.Unlock()
}

// countLoop works for as long as the launcher does, also without a window.
func (a *App) countLoop() {
	a.mu.Lock()
	a.count.done = map[string]ownChar{}
	if b, err := os.ReadFile(a.ownStore()); err == nil {
		_ = json.Unmarshal(b, &a.count.done)
	}
	d, err := loadSims()
	if err != nil {
		log.Println("count:", err)
		a.count.err = "Launcher jest uszkodzony, pobierz go jeszcze raz"
		a.mu.Unlock()
		return
	}
	for k, c := range a.count.done { // told in another way by an older launcher
		if c.Sim != d.version() {
			delete(a.count.done, k)
		}
	}
	a.count.data = d
	a.mu.Unlock()
	for ; ; time.Sleep(countTick) {
		a.look()
		a.mu.Lock()
		off, busy := a.set.NoCount, a.busy
		var next *simChar
		for i, c := range a.count.chars {
			if len(a.missing(c)) > 0 {
				next = &a.count.chars[i]
				break
			}
		}
		wait := time.Now().Before(a.count.retry)
		a.mu.Unlock()
		if !busy {
			a.putOwn()
		}
		if off || next == nil || wait || busy {
			continue
		}
		err := a.countChar(*next)
		a.mu.Lock()
		a.count.now, a.count.phase, a.count.pct = "", "", 0
		if err == nil || err == errStopped {
			a.count.err, a.count.tries = "", 0
		} else {
			log.Println("count:", err)
			a.count.err = err.Error()
			a.count.tries++
			a.count.retry = time.Now().Add(min(time.Hour, time.Duration(a.count.tries)*2*time.Minute))
		}
		a.mu.Unlock()
	}
}

var countTick = 5 * time.Second

func (a *App) countChar(c simChar) error {
	a.mu.Lock()
	a.count.now = c.Key
	ids, d := a.missing(c), a.count.data
	was := a.count.done[c.Key]
	a.mu.Unlock()
	exe, err := a.simulator(d.Sim)
	if err != nil {
		return err
	}
	a.countPhase("Uruchamiam symulator", 0)
	addr, stop, err := startSim(exe)
	if err != nil {
		return err
	}
	defer stop()
	next := ownChar{Key: c.Key, Name: c.Name, Sign: c.Sign, Sim: d.version(), Builds: map[string]*ownBuild{}}
	if was.Sign == c.Sign && was.Sim == d.version() {
		next.Builds = was.Builds
	}
	s := &simmer{data: d, addr: addr, target: 0.1, client: http.Client{Timeout: 5 * time.Minute}}
	s.all = perBuild * len(ids)
	last := time.Time{}
	s.stop = func() bool {
		if time.Since(last) < 3*time.Second {
			return false
		}
		last = time.Now()
		a.look()
		a.mu.Lock()
		defer a.mu.Unlock()
		if a.set.NoCount {
			return true
		}
		for _, x := range a.count.chars {
			if x.Key == c.Key {
				return x.Sign != c.Sign // changed the gear in the middle: from the start
			}
		}
		return true
	}
	s.step = func(done, all int) { a.countPhase("Liczę", min(99, 100*float64(done)/float64(all))) }
	from := time.Now()
	for _, id := range ids {
		o, err := s.build(d.Builds[id], c)
		if err != nil {
			if err == errStopped {
				return err
			}
			log.Println("count:", id, err)
			return errors.New("Symulator się zatrzymał, spróbuję sam jeszcze raz")
		}
		// A copy, as the window may be reading the old one.
		more := map[string]*ownBuild{id: o}
		for k, v := range next.Builds {
			if k != id {
				more[k] = v
			}
		}
		next.Builds, next.At = more, time.Now()
		a.mu.Lock()
		a.count.done[c.Key] = next
		if err := writeWhole(a.ownStore(), a.count.done); err != nil {
			log.Println("count: save:", err)
		}
		busy := a.busy
		a.mu.Unlock()
		if !busy {
			a.putOwn()
		}
	}
	log.Println("count:", c.Name, len(ids), "builds", s.done, "fights", time.Since(from).Round(time.Second))
	return nil
}

// ---------------------------------------------------------------- the simulator

// simulator gives the program of that version, and takes it from its authors the first time.
func (a *App) simulator(tag string) (string, error) {
	if p := os.Getenv("BUKLASU_SIM"); p != "" { // the test stand
		return p, nil
	}
	dir := filepath.Join(a.data, "sim")
	exe := filepath.Join(dir, "wowsimforever-"+tag+".exe")
	if exists(exe) {
		return exe, nil
	}
	a.countPhase("Pobieram symulator, tylko ten jeden raz", 0)
	a.mu.Lock()
	key := unprotect(a.set.Key)
	a.mu.Unlock()
	var rel struct {
		Assets []struct {
			Name   string `json:"name"`
			URL    string `json:"browser_download_url"`
			Digest string `json:"digest"`
		} `json:"assets"`
	}
	if err := a.getPublic(apiBase+"/repos/"+simRepo+"/releases/tags/"+tag, key, &rel); err != nil {
		if err == errOffline {
			return "", err
		}
		return "", errors.New("Nie udało się pobrać symulatora, spróbuję sam jeszcze raz")
	}
	for _, s := range rel.Assets {
		sum := digestRe.FindStringSubmatch(s.Digest)
		if !strings.HasSuffix(s.Name, "_windows_amd64.zip") || strings.Contains(s.Name, "cli") || sum == nil {
			continue
		}
		if err := os.MkdirAll(dir, 0o700); err != nil {
			return "", errors.New("Nie mogę zapisać symulatora. Sprawdź miejsce na dysku")
		}
		file := filepath.Join(dir, "sim.zip")
		defer os.Remove(file)
		if err := a.fetchSim(s.URL, sum[1], file); err != nil {
			return "", err
		}
		return exe, unpackSim(file, exe)
	}
	return "", errors.New("Nie ma już symulatora w wersji " + tag + ". Zaktualizuj launcher")
}

func (a *App) fetchSim(url, want, to string) error {
	res, err := a.get(url, "application/octet-stream", "")
	if err != nil {
		return err
	}
	defer res.Body.Close()
	w, err := os.Create(to)
	if err != nil {
		return errors.New("Nie mogę zapisać symulatora. Sprawdź miejsce na dysku")
	}
	defer w.Close()
	sum, buf := sha256.New(), make([]byte, 64<<10)
	var got int64
	for {
		n, err := res.Body.Read(buf)
		if n > 0 {
			if _, e := w.Write(buf[:n]); e != nil {
				return errors.New("Nie mogę zapisać symulatora. Sprawdź miejsce na dysku")
			}
			sum.Write(buf[:n])
			if got += int64(n); got > maxZip {
				return errors.New("Plik symulatora jest za duży")
			}
			if res.ContentLength > 0 {
				a.countPhase("Pobieram symulator, tylko ten jeden raz", 100*float64(got)/float64(res.ContentLength))
			}
		}
		if err == io.EOF {
			break
		}
		if err != nil {
			return errors.New("Pobieranie symulatora się przerwało, spróbuję sam jeszcze raz")
		}
	}
	if hex.EncodeToString(sum.Sum(nil)) != want {
		return errors.New("Pobrany symulator ma złą sumę kontrolną, więc go nie używam")
	}
	return nil
}

func unpackSim(file, exe string) error {
	bad := errors.New("Pobrany symulator jest uszkodzony, spróbuję sam jeszcze raz")
	z, err := zip.OpenReader(file)
	if err != nil {
		return bad
	}
	defer z.Close()
	for _, f := range z.File {
		if !strings.HasSuffix(strings.ToLower(f.Name), ".exe") || f.UncompressedSize64 > maxUnpacked {
			continue
		}
		r, err := f.Open()
		if err != nil {
			return bad
		}
		defer r.Close()
		tmp := exe + ".tmp"
		w, err := os.Create(tmp)
		if err != nil {
			return errors.New("Nie mogę zapisać symulatora. Sprawdź miejsce na dysku")
		}
		_, err = io.Copy(w, io.LimitReader(r, maxUnpacked))
		if e := w.Close(); err == nil {
			err = e
		}
		if err == nil {
			err = os.Rename(tmp, exe)
		}
		if err != nil {
			_ = os.Remove(tmp)
			return bad
		}
		old, _ := filepath.Glob(filepath.Join(filepath.Dir(exe), "wowsimforever-*.exe")) // earlier versions
		for _, o := range old {
			if o != exe {
				_ = os.Remove(o)
			}
		}
		return nil
	}
	return bad
}

// startSim runs the simulator for this computer only, out of the way of the game.
func startSim(exe string) (string, func(), error) {
	failed := errors.New("Symulator się nie uruchomił. Sprawdź, czy nie blokuje go antywirus")
	l, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		return "", nil, failed
	}
	addr := l.Addr().String()
	l.Close()
	cmd := exec.Command(exe, "-host", addr, "-launch=false", "-nvc")
	cmd.Dir = filepath.Dir(exe)
	cmd.Env = append(os.Environ(), "DO_NOT_TRACK=1", fmt.Sprintf("GOMAXPROCS=%d", max(1, runtime.NumCPU()/2)))
	quietly(cmd)
	in, err := cmd.StdinPipe() // it leaves when this closes, so it never stays behind the launcher
	if err != nil {
		return "", nil, failed
	}
	if err := cmd.Start(); err != nil {
		log.Println("count: start:", err)
		return "", nil, failed
	}
	ended := make(chan struct{})
	go func() { _ = cmd.Wait(); close(ended) }()
	stop := func() { in.Close(); _ = cmd.Process.Kill(); <-ended }
	ask := http.Client{Timeout: 2 * time.Second}
	for i := 0; i < 120; i++ {
		select {
		case <-ended:
			return "", nil, failed
		case <-time.After(250 * time.Millisecond):
		}
		if res, err := ask.Get("http://" + addr + "/version"); err == nil {
			res.Body.Close()
			if res.StatusCode == 200 {
				return addr, stop, nil
			}
		}
	}
	stop()
	return "", nil, failed
}
