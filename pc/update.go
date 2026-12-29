package main

// The launcher updates itself: it takes the newest pc-v* release of the store's
// repo, checks its SHA-256, puts it in its own place and starts it. The old file
// is thrown away only after the new one has shown its window.

import (
	"crypto/sha256"
	_ "embed"
	"encoding/hex"
	"errors"
	"fmt"
	"io"
	"log"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"time"
)

//go:embed VERSION
var versionFile string

var version = strings.TrimSpace(versionFile)

const (
	pcAsset     = "BukLasu-Addons-PC.exe"
	maxExe      = 200 << 20
	updatedFlag = "--updated"
)

var (
	pcTagRe   = regexp.MustCompile(`^pc-v(\d+\.\d+\.\d+)$`)
	digestRe  = regexp.MustCompile(`^sha256:([0-9a-f]{64})$`)
	startWait = 45 * time.Second
)

type Launcher struct {
	Version string  `json:"version"`
	New     string  `json:"new"`
	Notes   string  `json:"notes"`
	Phase   string  `json:"phase"`
	Pct     float64 `json:"pct"`
	Error   string  `json:"error"`
	url     string
	sum     string
}

func newer(a, b string) bool {
	x, y := strings.Split(a, "."), strings.Split(b, ".")
	for i := 0; i < len(x) && i < len(y); i++ {
		m, _ := strconv.Atoi(x[i])
		n, _ := strconv.Atoi(y[i])
		if m != n {
			return m > n
		}
	}
	return false
}

// checkLauncher looks for a newer launcher. Call it without the lock.
func (a *App) checkLauncher(key string) error {
	var raw []struct {
		Tag    string `json:"tag_name"`
		Body   string `json:"body"`
		Draft  bool   `json:"draft"`
		Pre    bool   `json:"prerelease"`
		Assets []struct {
			Name   string `json:"name"`
			URL    string `json:"browser_download_url"`
			Digest string `json:"digest"`
		} `json:"assets"`
	}
	if err := a.getPublic(apiBase+"/repos/"+storeRepo+"/releases?per_page=100", key, &raw); err != nil {
		return err
	}
	found := Launcher{Version: version}
	best := version
	for _, r := range raw {
		m := pcTagRe.FindStringSubmatch(r.Tag)
		if m == nil || r.Draft || r.Pre || !newer(m[1], best) {
			continue
		}
		for _, s := range r.Assets {
			if d := digestRe.FindStringSubmatch(s.Digest); s.Name == pcAsset && d != nil {
				found.Notes = strings.Join(notesOf(r.Body), "; ")
				best, found.New, found.url, found.sum = m[1], m[1], s.URL, d[1]
			}
		}
	}
	a.mu.Lock()
	a.self = found
	a.mu.Unlock()
	return nil
}

func (a *App) selfStep(phase string, pct float64) {
	a.mu.Lock()
	a.self.Phase, a.self.Pct = phase, pct
	a.mu.Unlock()
}

// updateLauncher starts the update; the window follows it through state().
func (a *App) updateLauncher() error {
	a.mu.Lock()
	defer a.mu.Unlock()
	if a.busy || a.checking {
		return errors.New("Poczekaj, aż skończy się poprzednia praca")
	}
	if a.self.New == "" {
		return errors.New("Masz już najnowszy launcher")
	}
	a.busy, a.self.Error, a.self.Phase = true, "", "Pobieram"
	next := a.self
	go func() {
		err := a.replaceSelf(next)
		if err == nil {
			a.quit() // the new one is on the screen
			return
		}
		log.Println("launcher update:", err)
		a.mu.Lock()
		a.busy, a.self.Phase, a.self.Error = false, "", err.Error()
		a.mu.Unlock()
	}()
	return nil
}

func (a *App) replaceSelf(next Launcher) error {
	exe, err := os.Executable()
	if err != nil {
		return errors.New("Nie wiem, gdzie leży plik launchera")
	}
	old, fresh := exe+".old", exe+".new"
	defer os.Remove(fresh)
	if err := a.fetchLauncher(next, fresh); err != nil {
		return err
	}
	a.selfStep("Podmieniam", 100)
	if err := os.Remove(old); err != nil && !os.IsNotExist(err) {
		return errors.New("Windows trzyma stary plik launchera. Spróbuj jeszcze raz za chwilę")
	}
	if err := os.Rename(exe, old); err != nil {
		return errors.New("Windows nie pozwolił podmienić pliku launchera")
	}
	back := func() error {
		// A program that has just been stopped can hold its file for a moment.
		for i := 0; ; i++ {
			err := os.Remove(exe)
			if err == nil || os.IsNotExist(err) {
				err = os.Rename(old, exe)
			}
			if err == nil {
				return nil
			}
			if i == 50 {
				return fmt.Errorf("Nie udało się przywrócić launchera. Zmień nazwę %s na %s", filepath.Base(old), filepath.Base(exe))
			}
			time.Sleep(100 * time.Millisecond)
		}
	}
	if err := os.Rename(fresh, exe); err != nil {
		if e := back(); e != nil {
			return e
		}
		return errors.New("Windows nie pozwolił wstawić nowego launchera, został stary")
	}
	a.selfStep("Uruchamiam nowy", 100)
	if err := a.startNew(exe, next.New); err != nil {
		log.Println("new launcher:", err)
		if e := back(); e != nil {
			return e
		}
		return errors.New("Nowy launcher się nie uruchomił, został stary")
	}
	return nil
}

func (a *App) fetchLauncher(next Launcher, to string) error {
	w, err := os.Create(to)
	if err != nil {
		return errors.New("Nie mogę zapisać obok launchera. Przenieś go na przykład na pulpit")
	}
	defer w.Close()
	res, err := a.get(next.url, "application/octet-stream", "")
	if err != nil {
		return err
	}
	defer res.Body.Close()
	sum := sha256.New()
	var got int64
	buf := make([]byte, 64<<10)
	for {
		n, err := res.Body.Read(buf)
		if n > 0 {
			if _, e := w.Write(buf[:n]); e != nil {
				return errors.New("Nie udało się zapisać nowego launchera. Sprawdź miejsce na dysku")
			}
			sum.Write(buf[:n])
			if got += int64(n); got > maxExe {
				return errors.New("Plik launchera jest za duży")
			}
			if res.ContentLength > 0 {
				a.selfStep("Pobieram", 100*float64(got)/float64(res.ContentLength))
			}
		}
		if err == io.EOF {
			break
		}
		if err != nil {
			return errors.New("Pobieranie się przerwało, spróbuj jeszcze raz")
		}
	}
	if hex.EncodeToString(sum.Sum(nil)) != next.sum {
		return errors.New("Pobrany launcher ma złą sumę kontrolną, więc go nie wgrywam")
	}
	if err := w.Chmod(0o755); err != nil {
		log.Println("chmod:", err)
	}
	return w.Close()
}

func (a *App) helloFile() string { return filepath.Join(a.data, "updated.txt") }

// startNew runs the new launcher and waits until its window says hello.
func (a *App) startNew(exe, want string) error {
	_ = os.Remove(a.helloFile())
	a.release() // only one launcher may run, so make room for the new one
	ok := false
	defer func() {
		if !ok {
			a.reclaim()
		}
	}()
	cmd := exec.Command(exe, updatedFlag)
	if err := cmd.Start(); err != nil {
		return err
	}
	ended := make(chan error, 1)
	go func() { ended <- cmd.Wait() }()
	late := time.After(startWait)
	for {
		select {
		case err := <-ended:
			return fmt.Errorf("it closed at once: %v", err)
		case <-late:
			_ = cmd.Process.Kill()
			<-ended
			return errors.New("no window in time")
		case <-time.After(150 * time.Millisecond):
			if b, err := os.ReadFile(a.helloFile()); err == nil && string(b) == want {
				ok = true
				return nil
			}
		}
	}
}

// windowUp: this launcher works, so the one before it can go.
func (a *App) windowUp() {
	if len(os.Args) > 1 && os.Args[1] == updatedFlag {
		tmp := a.helloFile() + ".tmp"
		if os.WriteFile(tmp, []byte(version), 0o600) == nil {
			_ = os.Rename(tmp, a.helloFile())
		}
	}
	exe, err := os.Executable()
	if err != nil {
		return
	}
	go func() { // the old one needs a moment to close
		for i := 0; i < 60; i++ {
			if err := os.Remove(exe + ".old"); err == nil || os.IsNotExist(err) {
				break
			}
			time.Sleep(500 * time.Millisecond)
		}
	}()
}
