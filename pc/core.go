// BukLasu Addons: installs and updates BukLasu's World of Warcraft addons from
// their GitHub releases. This file is the part without a window; it follows the
// same catalog and rules as the Decky plugin on the Steam Deck.
package main

import (
	"archive/zip"
	"bytes"
	"crypto/sha1"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"io/fs"
	"net/http"
	"os"
	"path"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"sync"
	"time"
)

const (
	storeRepo   = "buklasu/BukLasu-Addons"
	privateRepo = "buklasu/BukLasu-Private" // read with the user's own key, which goes to api.github.com only
	appName     = "BukLasuAddons"
	cacheFor    = 90 * time.Second
	maxZip      = 300 << 20
	maxUnpacked = 1 << 30
)

var (
	apiBase = "https://api.github.com"
	rawBase = "https://raw.githubusercontent.com"

	titleRe   = regexp.MustCompile(`^(?:Launcher )?v?\d+(?:\.\d+)+:\s*`)
	restartRe = regexp.MustCompile(`<!--\s*restart:\s*(yes|no)\s*-->`)
	keyRe     = regexp.MustCompile(`^[A-Za-z0-9_]{20,255}$`)
	colorRe   = regexp.MustCompile(`\|c[0-9a-fA-F]{8}|\|r`)
	textRe    = regexp.MustCompile(`(?i)\.(lua|xml|toc|md|txt)$`)
)

const bundledCatalog = `{"addons":[
{"id":"portalshop-buklasu","name":"PortalShop BukLasu","repo":"buklasu/PortalShopV2","asset_prefix":"PortalShopV2","folders":["PortalShopV2"],"match":"exact","description":"Sklep z portalami dla maga."},
{"id":"buklasu-windows","name":"BukLasu Windows","repo":"buklasu/BukLasuWindows","asset_prefix":"BukLasuWindows","folders":["BukLasuWindows"],"match":"exact","description":"Zmiana rozmiaru okien i czcionek."},
{"id":"consoleport-edited","name":"Console Port (edited by BukLasu)","repo":"buklasu/ConsolePort","asset_prefix":"ConsolePortEdited","folders":["ConsolePortEdited"],"match":"prefix","description":"Sterowanie padem. Tylko Steam Deck."}]}`

type Addon struct {
	ID      string   `json:"id"`
	Name    string   `json:"name"`
	Repo    string   `json:"repo"`
	Prefix  string   `json:"asset_prefix"`
	Folders []string `json:"folders"`
	Match   string   `json:"match"`
	Desc    string   `json:"description"`
	Private bool     `json:"-"`
}

type Release struct {
	Tag     string
	Date    string
	URL     string
	Restart bool
	Notes   []string
}

type Settings struct {
	Folder    string            `json:"folder"`
	Installed map[string]string `json:"installed"`
	Enabled   map[string]bool   `json:"enabled"`
	Key       string            `json:"key,omitempty"` // protected for this Windows account
	NoCheck   bool              `json:"no_check"`
	NoWarn    bool              `json:"no_warn"`
	NoAuto    bool              `json:"no_auto"`
	NoCount   bool              `json:"no_count"`
	Trayed    bool              `json:"trayed"` // starting with Windows was turned on once, the rest is up to the user
	Greeted   bool              `json:"greeted"`
	Held      map[string]string `json:"held,omitempty"` // newest release at the time he chose another one
}

type Copy struct {
	ID   string `json:"id"`
	Dir  string `json:"dir"`
	Name string `json:"name"`
	Tag  string `json:"tag"`
	Date string `json:"date"`
	Mine bool   `json:"mine"`
}

type Row struct {
	ID        string   `json:"id"`
	Name      string   `json:"name"`
	Desc      string   `json:"desc"`
	Have      string   `json:"have"`
	Last      string   `json:"last"`
	Log       []string `json:"log"`
	Tags      []string `json:"tags"`
	Manual    string   `json:"manual"`
	Wait      string   `json:"wait"` // why it was not updated by itself: mine, held
	Restart   bool     `json:"restart"`
	Off       bool     `json:"off"`
	Private   bool     `json:"private"`
	Installed bool     `json:"installed"`
	Update    bool     `json:"update"`
	Phase     string   `json:"phase"`
	Pct       float64  `json:"pct"`
	Done      string   `json:"done"`
	Error     string   `json:"error"`
	Prev      string   `json:"prev"`
	PrevDir   string   `json:"prevDir"`
}

type Ask struct {
	ID      string   `json:"id"`
	Name    string   `json:"name"`
	Files   []string `json:"files"`
	More    int      `json:"more"`
	Unknown bool     `json:"unknown"`
}

type State struct {
	Folder    string `json:"folder"`
	Game      bool   `json:"game"`
	Checking  bool   `json:"checking"`
	Busy      bool   `json:"busy"`
	Checked   string `json:"checked"`
	Error     string `json:"error"`
	Rows      []Row  `json:"rows"`
	Copies    []Copy `json:"copies"`
	Ask       *Ask   `json:"ask"`
	HasKey    bool   `json:"hasKey"`
	KeyError  string `json:"keyError"`
	KeyBusy   bool   `json:"keyBusy"`
	KeyFail   string `json:"keyFail"`
	AutoCheck bool   `json:"autoCheck"`
	Warn      bool   `json:"warn"`
	Autostart bool   `json:"autostart"`
	Auto      bool   `json:"auto"`

	Self  Launcher `json:"self"`
	Count Count    `json:"count"`
}

type job struct {
	phase, done, err string
	pct              float64
}

type App struct {
	mu       sync.Mutex
	data     string
	set      Settings
	addons   []Addon
	releases map[string][]Release
	fetched  time.Time
	checking bool
	checked  string
	err      string
	keyErr   string
	keyBusy  bool
	keyFail  string
	jobs     map[string]*job
	waits    map[string]wait
	busy     bool
	ask      *Ask
	answer   chan bool
	self     Launcher
	count    counter
	seen     string // settings.json as last read or written

	release, reclaim, quit func() // the single-window lock and the end of the program
}

// ---------------------------------------------------------------- settings

func newApp(data string) *App {
	a := &App{data: data, releases: map[string][]Release{}, jobs: map[string]*job{}, waits: map[string]wait{},
		answer: make(chan bool)}
	a.self.Version = version
	a.release, a.reclaim, a.quit = func() {}, func() {}, func() {}
	a.reload()
	if a.set.Installed == nil {
		a.set.Installed = map[string]string{}
	}
	if a.set.Enabled == nil {
		a.set.Enabled = map[string]bool{}
	}
	if a.set.Folder == "" || !isDir(filepath.Dir(a.set.Folder)) {
		a.set.Folder = findAddonsDir()
	}
	a.recall()
	a.recover()
	return a
}

// save writes the settings whole or not at all. Call it with the lock held.
func (a *App) save() {
	_ = os.MkdirAll(a.data, 0o700)
	if writeWhole(a.settingsFile(), a.set) == nil {
		a.seen = stamp(a.settingsFile())
	}
}

func isDir(p string) bool { s, err := os.Stat(p); return err == nil && s.IsDir() }

// addonsDirFrom accepts the WoW folder, the version's folder, Interface or AddOns.
func addonsDirFrom(p string) string {
	p = filepath.Clean(p)
	switch strings.ToLower(filepath.Base(p)) {
	case "addons":
		return p
	case "interface":
		return filepath.Join(p, "AddOns")
	}
	if isDir(filepath.Join(p, "Interface")) || isDir(filepath.Join(p, "WTF")) {
		return filepath.Join(p, "Interface", "AddOns")
	}
	if isDir(filepath.Join(p, "_forever_")) {
		return filepath.Join(p, "_forever_", "Interface", "AddOns")
	}
	return ""
}

// ---------------------------------------------------------------- GitHub

func (a *App) get(url, accept, key string) (*http.Response, error) {
	req, err := http.NewRequest("GET", url, nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("User-Agent", "BukLasu-Addons-PC")
	req.Header.Set("Accept", accept)
	if key != "" { // Go drops this header when a download moves to another host
		req.Header.Set("Authorization", "Bearer "+key)
	}
	res, err := ask(req)
	if err != nil {
		return nil, err
	}
	if res.StatusCode == 200 {
		return res, nil
	}
	res.Body.Close()
	switch {
	case res.StatusCode == 401:
		return nil, errors.New("GitHub nie przyjął klucza")
	case (res.StatusCode == 403 || res.StatusCode == 429) && res.Header.Get("X-RateLimit-Remaining") == "0":
		when := "najdalej za godzinę"
		if n, err := strconv.ParseInt(res.Header.Get("X-RateLimit-Reset"), 10, 64); err == nil {
			when = "po " + time.Unix(n+60, 0).Format("15:04")
		}
		return nil, errors.New("GitHub na chwilę ograniczył sprawdzanie. Spróbuj " + when)
	case res.StatusCode == 404 && key != "":
		return nil, errors.New("Ten klucz nie widzi prywatnych addonów")
	}
	return nil, fmt.Errorf("GitHub odpowiedział błędem %d", res.StatusCode)
}

func (a *App) getJSON(url, accept, key string, out any) error {
	res, err := a.get(url, accept, key)
	if err != nil {
		return err
	}
	defer res.Body.Close()
	b, err := io.ReadAll(io.LimitReader(res.Body, 20<<20))
	if err != nil {
		return errOffline
	}
	return json.Unmarshal(b, out)
}

// getPublic asks with the user's key when there is one: GitHub then allows 5000
// questions an hour instead of 60 for everybody behind the same address.
func (a *App) getPublic(url, key string, out any) error {
	const accept = "application/vnd.github+json"
	if key != "" {
		if err := a.getJSON(url, accept, key, out); err == nil || err == errOffline {
			return err
		}
	}
	return a.getJSON(url, accept, "", out)
}

type catalog struct{ Addons []Addon }

func (a *App) loadCatalog(key string) ([]Addon, error) {
	var c, p catalog
	var err error
	var wg sync.WaitGroup
	if key != "" {
		wg.Add(1)
		go func() {
			defer wg.Done()
			err = a.getJSON(apiBase+"/repos/"+privateRepo+"/contents/catalog.json", "application/vnd.github.raw+json", key, &p)
		}()
	}
	if a.getJSON(rawBase+"/"+storeRepo+"/main/catalog.json", "application/json", "", &c) != nil || len(c.Addons) == 0 {
		c = catalog{}
		_ = json.Unmarshal([]byte(bundledCatalog), &c)
	}
	wg.Wait()
	list := c.Addons
	if err == nil {
		for _, x := range p.Addons {
			x.Repo, x.Private = privateRepo, true
			list = append(list, x)
		}
	}
	return list, err
}

func notesOf(body string) []string {
	var out, plain []string
	for _, l := range strings.Split(restartRe.ReplaceAllString(body, ""), "\n") {
		l = strings.TrimSpace(l)
		if strings.HasPrefix(l, "- ") || strings.HasPrefix(l, "* ") {
			out = append(out, strings.TrimSpace(l[2:]))
		} else if l != "" && !strings.HasPrefix(l, "#") {
			for _, p := range strings.Split(titleRe.ReplaceAllString(l, ""), "; ") {
				if r := []rune(strings.TrimSpace(p)); len(r) > 0 {
					plain = append(plain, strings.ToUpper(string(r[:1]))+string(r[1:]))
				}
			}
		}
	}
	if out == nil { // not a list, just "0.3.0: what is new"
		return plain
	}
	return out
}

func (a *App) loadReleases(x Addon, key string) ([]Release, error) {
	var raw []struct {
		Tag    string `json:"tag_name"`
		Date   string `json:"published_at"`
		Body   string `json:"body"`
		Draft  bool   `json:"draft"`
		Assets []struct {
			Name string `json:"name"`
			URL  string `json:"url"`
			Web  string `json:"browser_download_url"`
		} `json:"assets"`
	}
	url := apiBase + "/repos/" + x.Repo + "/releases?per_page=50"
	var err error
	if x.Private {
		err = a.getJSON(url, "application/vnd.github+json", key, &raw)
	} else {
		err = a.getPublic(url, key, &raw)
	}
	if err != nil {
		return nil, err
	}
	var out []Release
	for _, r := range raw {
		if r.Draft {
			continue
		}
		for _, s := range r.Assets {
			if !strings.HasPrefix(s.Name, x.Prefix+"-") || !strings.HasSuffix(s.Name, ".zip") || strings.Contains(s.Name, "Decky") {
				continue
			}
			url := s.Web
			if x.Private {
				url = s.URL
			}
			m := restartRe.FindStringSubmatch(r.Body)
			out = append(out, Release{r.Tag, strings.Split(r.Date, "T")[0], url, m != nil && m[1] == "yes", notesOf(r.Body)})
			break
		}
	}
	return out, nil
}

// check asks GitHub what is new.
func (a *App) check(force bool) {
	a.mu.Lock()
	if a.checking || a.busy || (!force && time.Since(a.fetched) < cacheFor) {
		a.mu.Unlock()
		return
	}
	a.reload()
	a.checking, a.err = true, ""
	key := unprotect(a.set.Key)
	a.mu.Unlock()

	list, keyErr := a.loadCatalog(key)
	found := map[string][]Release{}
	var failed error
	var wg sync.WaitGroup
	var m sync.Mutex
	ask := list
	if keyErr == errOffline { // no point in asking about each addon as well
		ask, failed = nil, errOffline
	}
	for _, x := range ask {
		wg.Add(1)
		go func() {
			defer wg.Done()
			r, err := a.loadReleases(x, key)
			m.Lock()
			defer m.Unlock()
			if err != nil {
				failed = err
				return
			}
			found[x.ID] = r
		}()
	}
	var selfErr error
	if keyErr != errOffline {
		selfErr = a.checkLauncher(key)
	}
	wg.Wait()
	if failed == nil {
		failed = selfErr
	}

	a.mu.Lock()
	defer a.mu.Unlock()
	a.checking, a.fetched = false, time.Now()
	a.keyErr = ""
	if keyErr != nil {
		a.keyErr = keyErr.Error()
	}
	if keyErr == errOffline { // the private ones did not come this time, keep what is known
		for _, x := range a.addons {
			if x.Private {
				list = append(list, x)
			}
		}
	}
	sort.SliceStable(list, func(i, j int) bool { return rank(list[i]) < rank(list[j]) })
	a.addons = list
	a.waits = map[string]wait{}
	for id, r := range found {
		a.releases[id] = r
	}
	if failed != nil {
		a.err = failed.Error()
	} else {
		a.checked = time.Now().Format("15:04")
		if keyErr == nil {
			a.keep()
		}
	}
}

func rank(x Addon) int {
	switch {
	case x.ID == "portalshop-buklasu":
		return 0
	case x.Private:
		return 1
	case deckOnly(x):
		return 3
	}
	return 2
}

func deckOnly(x Addon) bool { return x.ID == "consoleport-edited" }

// ---------------------------------------------------------------- files

func (x Addon) owns(folder string) bool {
	for _, f := range x.Folders {
		if folder == f || (x.Match == "prefix" && strings.HasPrefix(folder, f)) {
			return true
		}
	}
	return false
}

func (x Addon) dirsIn(dir string) []string {
	var out []string
	list, _ := os.ReadDir(dir)
	for _, e := range list {
		if x.owns(e.Name()) && isDir(filepath.Join(dir, e.Name())) {
			out = append(out, e.Name())
		}
	}
	return out
}

// hashes reads every file of the addon; line endings do not count in text files.
func hashes(base string, dirs []string) (map[string]string, error) {
	out := map[string]string{}
	for _, d := range dirs {
		err := filepath.WalkDir(filepath.Join(base, d), func(p string, e fs.DirEntry, err error) error {
			if err != nil {
				return err
			}
			if e.Name() == ".git" {
				if e.IsDir() {
					return filepath.SkipDir
				}
				return nil
			}
			if e.IsDir() {
				return nil
			}
			b, err := os.ReadFile(p)
			if err != nil {
				return err
			}
			if textRe.MatchString(p) {
				b = bytes.ReplaceAll(b, []byte("\r\n"), []byte("\n"))
			}
			rel, _ := filepath.Rel(base, p)
			if filepath.ToSlash(rel) == ownFile {
				return nil
			}
			h := sha1.Sum(b)
			out[filepath.ToSlash(rel)] = hex.EncodeToString(h[:])
			return nil
		})
		if err != nil {
			return nil, err
		}
	}
	return out, nil
}

func diff(a, b map[string]string) []string {
	var out []string
	for f, h := range a {
		if b[f] != h {
			out = append(out, f)
		}
	}
	for f := range b {
		if _, ok := a[f]; !ok {
			out = append(out, f)
		}
	}
	sort.Strings(out)
	return out
}

func needsRestart(old, new map[string]string) bool {
	if len(old) == 0 {
		return true
	}
	for f, h := range new {
		was, ok := old[f]
		if !ok || (strings.HasSuffix(strings.ToLower(f), ".toc") && was != h) {
			return true
		}
	}
	return false
}

func (a *App) manifest(id string) string { return filepath.Join(a.data, "manifests", id+".json") }

func (a *App) readManifest(id string) map[string]string {
	var m map[string]string
	if b, err := os.ReadFile(a.manifest(id)); err == nil {
		_ = json.Unmarshal(b, &m)
	}
	return m
}

func (a *App) writeManifest(id string, m map[string]string) {
	_ = os.MkdirAll(filepath.Dir(a.manifest(id)), 0o700)
	b, _ := json.Marshal(m)
	_ = os.WriteFile(a.manifest(id), b, 0o600)
}

func unzip(x Addon, file, dst string, step func(float64)) ([]string, error) {
	z, err := zip.OpenReader(file)
	if err != nil {
		return nil, errors.New("Pobrany plik jest uszkodzony, spróbuj jeszcze raz")
	}
	defer z.Close()
	tops := map[string]bool{}
	var total uint64
	for _, f := range z.File {
		n := strings.ReplaceAll(f.Name, "\\", "/")
		c := path.Clean(n)
		if strings.HasPrefix(n, "/") || strings.Contains(n, ":") || c == ".." || strings.HasPrefix(c, "../") {
			return nil, errors.New("Niebezpieczna ścieżka w paczce: " + f.Name)
		}
		top := strings.SplitN(c, "/", 2)[0]
		if !x.owns(top) {
			return nil, errors.New("Nieoczekiwany folder w paczce: " + top)
		}
		if f.Mode()&fs.ModeSymlink != 0 {
			return nil, errors.New("Paczka ma w środku skrót, nie rozpakuję jej")
		}
		tops[top] = true
		total += f.UncompressedSize64
	}
	if len(tops) == 0 || total > maxUnpacked {
		return nil, errors.New("Paczka jest pusta albo za duża")
	}
	for i, f := range z.File {
		p := filepath.Join(dst, filepath.FromSlash(path.Clean(strings.ReplaceAll(f.Name, "\\", "/"))))
		if strings.HasSuffix(f.Name, "/") || strings.HasSuffix(f.Name, "\\") {
			if err := os.MkdirAll(p, 0o755); err != nil {
				return nil, err
			}
			continue
		}
		if err := os.MkdirAll(filepath.Dir(p), 0o755); err != nil {
			return nil, err
		}
		r, err := f.Open()
		if err != nil {
			return nil, err
		}
		w, err := os.Create(p)
		if err == nil {
			_, err = io.Copy(w, io.LimitReader(r, maxUnpacked))
			if e := w.Close(); err == nil {
				err = e
			}
		}
		r.Close()
		if err != nil {
			return nil, err
		}
		step(float64(i+1) / float64(len(z.File)))
	}
	var out []string
	for t := range tops {
		out = append(out, t)
	}
	sort.Strings(out)
	return out, nil
}

func copyTree(src, dst string) error {
	return filepath.WalkDir(src, func(p string, e fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if e.Name() == ".git" {
			if e.IsDir() {
				return filepath.SkipDir
			}
			return nil
		}
		rel, _ := filepath.Rel(src, p)
		to := filepath.Join(dst, rel)
		if e.IsDir() {
			return os.MkdirAll(to, 0o755)
		}
		r, err := os.Open(p)
		if err != nil {
			return err
		}
		defer r.Close()
		w, err := os.Create(to)
		if err != nil {
			return err
		}
		_, err = io.Copy(w, r)
		if e := w.Close(); err == nil {
			err = e
		}
		return err
	})
}

// work is beside AddOns, so that folders are moved within one disk.
func (a *App) work() string { return filepath.Join(filepath.Dir(a.set.Folder), "BukLasuAddons.tmp") }

// recover puts folders back if the program was cut off in the middle of a swap.
func (a *App) recover() {
	if a.set.Folder == "" {
		return
	}
	old := filepath.Join(a.work(), "old")
	list, _ := os.ReadDir(old)
	for _, e := range list {
		if to := filepath.Join(a.set.Folder, e.Name()); !isDir(to) {
			_ = os.Rename(filepath.Join(old, e.Name()), to)
		}
	}
	_ = os.RemoveAll(a.work())
}

// swap replaces the addon's folders with those in src, or leaves all as it was.
func (a *App) swap(x Addon, src string, dirs []string) error {
	to, old := a.set.Folder, filepath.Join(a.work(), "old")
	was := x.dirsIn(to)
	for _, d := range was {
		if s, err := os.Lstat(filepath.Join(to, d)); err != nil || !s.IsDir() || s.Mode()&(fs.ModeSymlink|fs.ModeIrregular) != 0 {
			return errors.New("Folder " + d + " jest skrótem do innego miejsca, więc go nie ruszam")
		}
	}
	if err := os.MkdirAll(old, 0o755); err != nil {
		return err
	}
	var out, in []string
	undo := func() {
		for _, d := range in {
			_ = os.Rename(filepath.Join(to, d, ".git"), filepath.Join(old, d, ".git"))
			_ = os.RemoveAll(filepath.Join(to, d))
		}
		for _, d := range out {
			_ = os.Rename(filepath.Join(old, d), filepath.Join(to, d))
		}
	}
	locked := errors.New("Windows trzyma pliki addonu. Zamknij grę i okna z tym folderem, potem spróbuj ponownie")
	for _, d := range was {
		if err := os.Rename(filepath.Join(to, d), filepath.Join(old, d)); err != nil {
			undo()
			return locked
		}
		out = append(out, d)
	}
	for _, d := range dirs {
		if err := os.Rename(filepath.Join(src, d), filepath.Join(to, d)); err != nil {
			undo()
			return locked
		}
		in = append(in, d)
	}
	// Your own git history stays with the folder.
	for _, d := range in {
		if g := filepath.Join(old, d, ".git"); exists(g) {
			if err := os.Rename(g, filepath.Join(to, d, ".git")); err != nil {
				undo()
				return locked
			}
		}
	}
	_ = os.RemoveAll(old)
	return nil
}

func exists(p string) bool { _, err := os.Lstat(p); return err == nil }

// ---------------------------------------------------------------- copies

func (a *App) copiesDir(id string) string { return filepath.Join(a.data, "copies", id) }

func (a *App) copies() []Copy {
	out := []Copy{}
	files, _ := filepath.Glob(filepath.Join(a.data, "copies", "*", "*", "copy.json"))
	for _, f := range files {
		var c Copy
		if b, err := os.ReadFile(f); err == nil && json.Unmarshal(b, &c) == nil {
			c.Dir = filepath.Base(filepath.Dir(f))
			out = append(out, c)
		}
	}
	sort.Slice(out, func(i, j int) bool { return out[i].Dir > out[j].Dir })
	return out
}

// backup keeps the current files. One plain copy per addon is enough; copies
// with your own changes stay until you delete them.
func (a *App) backup(x Addon, tag string, mine bool) error {
	dirs := x.dirsIn(a.set.Folder)
	if len(dirs) == 0 {
		return nil
	}
	now := time.Now()
	name := now.Format("20060102-150405.000")
	base := filepath.Join(a.copiesDir(x.ID), name)
	fail := func(err error) error {
		_ = os.RemoveAll(base)
		return fmt.Errorf("Nie udało się zrobić kopii, więc nic nie zmieniam (%w)", err)
	}
	for _, d := range dirs {
		if err := copyTree(filepath.Join(a.set.Folder, d), filepath.Join(base, "files", d)); err != nil {
			return fail(err)
		}
	}
	b, _ := json.Marshal(Copy{ID: x.ID, Name: showName(x), Tag: tag, Date: now.Format("02.01.2006, 15:04"), Mine: mine})
	if err := os.WriteFile(filepath.Join(base, "copy.json"), b, 0o600); err != nil {
		return fail(err)
	}
	if !mine {
		for _, c := range a.copies() {
			if c.ID == x.ID && !c.Mine && c.Dir != name {
				_ = os.RemoveAll(filepath.Join(a.copiesDir(x.ID), c.Dir))
			}
		}
	}
	return nil
}

// ---------------------------------------------------------------- jobs

func (a *App) addon(id string) (Addon, bool) {
	for _, x := range a.addons {
		if x.ID == id {
			return x, true
		}
	}
	return Addon{}, false
}

func (a *App) step(id, phase string, pct float64) {
	a.mu.Lock()
	defer a.mu.Unlock()
	a.jobs[id] = &job{phase: phase, pct: pct}
}

// start runs the work for some addons one after another, never two at once.
func (a *App) start(ids []string, do func(Addon) (string, error)) error {
	a.mu.Lock()
	defer a.mu.Unlock()
	if a.busy {
		return errors.New("Poczekaj, aż skończy się poprzednia aktualizacja")
	}
	if a.set.Folder == "" {
		return errors.New("Najpierw wskaż folder z grą w Ustawieniach")
	}
	a.busy = true
	for _, id := range ids {
		a.jobs[id] = &job{phase: "czeka"}
	}
	go func() {
		for _, id := range ids {
			a.mu.Lock()
			x, ok := a.addon(id)
			a.mu.Unlock()
			if !ok {
				continue
			}
			done, err := do(x)
			_ = os.RemoveAll(a.work())
			a.mu.Lock()
			j := &job{done: done}
			if err != nil {
				j.err = err.Error()
			}
			a.jobs[id] = j
			a.mu.Unlock()
		}
		a.mu.Lock()
		a.busy = false
		a.mu.Unlock()
	}()
	return nil
}

// confirm shows the question in the window and waits for a click.
func (a *App) confirm(q *Ask) bool {
	if n := len(q.Files); n > 6 {
		q.Files, q.More = q.Files[:6], n-6
	}
	a.mu.Lock()
	a.ask = q
	a.mu.Unlock()
	return <-a.answer
}

func (a *App) download(x Addon, rel Release, to string) error {
	key := ""
	if x.Private {
		a.mu.Lock()
		key = unprotect(a.set.Key)
		a.mu.Unlock()
	}
	res, err := a.get(rel.URL, "application/octet-stream", key)
	if err != nil {
		return err
	}
	defer res.Body.Close()
	w, err := os.Create(to)
	if err != nil {
		return err
	}
	defer w.Close()
	var got int64
	buf := make([]byte, 64<<10)
	for {
		n, err := res.Body.Read(buf)
		if n > 0 {
			if _, e := w.Write(buf[:n]); e != nil {
				return e
			}
			if got += int64(n); got > maxZip {
				return errors.New("Paczka jest za duża")
			}
			if res.ContentLength > 0 {
				a.step(x.ID, "Pobieram", 70*float64(got)/float64(res.ContentLength))
			}
		}
		if err == io.EOF {
			return nil
		}
		if err != nil {
			return errors.New("Pobieranie się przerwało, spróbuj jeszcze raz")
		}
	}
}

func (a *App) install(x Addon, tag string, auto bool) (string, error) {
	a.mu.Lock()
	var rel *Release
	for i, r := range a.releases[x.ID] {
		if r.Tag == tag || (tag == "" && i == 0) {
			rel = &a.releases[x.ID][i]
			break
		}
	}
	installed, warn := a.set.Installed[x.ID], !a.set.NoWarn
	a.mu.Unlock()
	if rel == nil {
		return "", errors.New("Nie ma takiej wersji na GitHubie")
	}
	a.step(x.ID, "Pobieram", 0)
	_ = os.RemoveAll(a.work())
	staging := filepath.Join(a.work(), "new")
	if err := os.MkdirAll(staging, 0o755); err != nil {
		return "", errors.New("Nie mogę pisać w folderze gry. Sprawdź folder w Ustawieniach")
	}
	if err := os.MkdirAll(a.set.Folder, 0o755); err != nil {
		return "", err
	}
	file := filepath.Join(a.work(), "addon.zip")
	if err := a.download(x, *rel, file); err != nil {
		return "", err
	}
	dirs, err := unzip(x, file, staging, func(p float64) { a.step(x.ID, "Rozpakowuję", 70+15*p) })
	if err != nil {
		return "", err
	}
	next, err := hashes(staging, dirs)
	if err != nil {
		return "", err
	}
	now, err := hashes(a.set.Folder, x.dirsIn(a.set.Folder))
	if err != nil {
		return "", err
	}

	mine := false
	if len(now) > 0 {
		if len(diff(now, next)) == 0 { // already these very files
			a.remember(x.ID, rel.Tag, next)
			if auto {
				return "", nil
			}
			return "same", nil
		}
		known := a.readManifest(x.ID)
		changed := diff(now, next)
		if known != nil {
			changed = diff(now, known)
		}
		mine = len(changed) > 0
		if auto && mine {
			return a.later(x.ID, rel.Tag, "mine")
		}
		if mine && warn && !a.confirm(&Ask{ID: x.ID, Name: showName(x), Files: changed, Unknown: known == nil}) {
			return "", nil
		}
		a.step(x.ID, "Robię kopię", 88)
		if err := a.backup(x, installed, mine); err != nil {
			return "", err
		}
	}
	a.step(x.ID, "Wgrywam", 95)
	if err := a.swap(x, staging, dirs); err != nil {
		return "", err
	}
	a.remember(x.ID, rel.Tag, next)
	if auto && !gameRunning() {
		return "", nil
	}
	if needsRestart(now, next) {
		return "restart", nil
	}
	return "reload", nil
}

// later leaves the addon as it is and lets the window say why.
func (a *App) later(id, tag, why string) (string, error) {
	a.mu.Lock()
	defer a.mu.Unlock()
	a.waits[id] = wait{tag, why}
	return "", nil
}

func (a *App) remember(id, tag string, files map[string]string) {
	a.writeManifest(id, files)
	a.mu.Lock()
	defer a.mu.Unlock()
	a.set.Installed[id] = tag
	a.save()
	a.forgetManual(id)
}

func (a *App) restore(x Addon, dir string) (string, error) {
	var c *Copy
	for _, k := range a.copies() {
		if k.ID == x.ID && k.Dir == dir {
			c = &k
			break
		}
	}
	if c == nil {
		return "", errors.New("Nie ma już tej kopii")
	}
	a.step(x.ID, "Przywracam", 20)
	_ = os.RemoveAll(a.work())
	src, staging := filepath.Join(a.copiesDir(x.ID), dir, "files"), filepath.Join(a.work(), "new")
	dirs := x.dirsIn(src)
	if len(dirs) == 0 {
		return "", errors.New("Ta kopia jest pusta")
	}
	for _, d := range dirs {
		if err := copyTree(filepath.Join(src, d), filepath.Join(staging, d)); err != nil {
			return "", err
		}
	}
	next, err := hashes(staging, dirs)
	if err != nil {
		return "", err
	}
	now, err := hashes(a.set.Folder, x.dirsIn(a.set.Folder))
	if err != nil {
		return "", err
	}
	a.mu.Lock()
	installed := a.set.Installed[x.ID]
	a.mu.Unlock()
	known := a.readManifest(x.ID)
	a.step(x.ID, "Robię kopię", 60)
	if err := a.backup(x, installed, known == nil || len(diff(now, known)) > 0); err != nil {
		return "", err
	}
	a.step(x.ID, "Przywracam", 90)
	if err := a.swap(x, staging, dirs); err != nil {
		return "", err
	}
	if c.Mine { // your files, not a release: the next update asks again
		_ = os.Remove(a.manifest(x.ID))
		a.mu.Lock()
		a.set.Installed[x.ID] = c.Tag
		a.save()
		a.forgetManual(x.ID)
		a.mu.Unlock()
	} else {
		a.remember(x.ID, c.Tag, next)
	}
	if needsRestart(now, next) {
		return "restart", nil
	}
	return "reload", nil
}

// ---------------------------------------------------------------- what the window shows

func showName(x Addon) string {
	switch x.ID {
	case "portalshop-buklasu":
		return "Taxi Portal BukLasu"
	case "consoleport-edited":
		return "Console Port BukLasu"
	case "buklasu-windows":
		return "Windows BukLasu"
	}
	return colorRe.ReplaceAllString(x.Name, "")
}

func short(tag string) string {
	if i := strings.LastIndex(tag, "-buklasu"); i >= 0 {
		return tag[i+1:]
	}
	return strings.TrimPrefix(tag, "v")
}

func (a *App) state() State {
	a.mu.Lock()
	defer a.mu.Unlock()
	if !a.busy {
		a.reload()
	}
	manual := a.manuals()
	s := State{Folder: a.set.Folder, Game: gameRunning(), Checking: a.checking, Busy: a.busy, Checked: a.checked, Error: a.err,
		Rows: []Row{}, Copies: a.copies(), Ask: a.ask, HasKey: a.set.Key != "", KeyError: a.keyErr, KeyBusy: a.keyBusy, KeyFail: a.keyFail,
		AutoCheck: !a.set.NoCheck, Warn: !a.set.NoWarn, Autostart: autostart(), Auto: !a.set.NoAuto, Self: a.self, Count: a.countState()}
	for i := range s.Copies {
		s.Copies[i].Tag = short(s.Copies[i].Tag)
	}
	for _, x := range a.addons {
		r := Row{ID: x.ID, Name: showName(x), Desc: strings.TrimSuffix(strings.TrimSuffix(x.Desc, " PC i Steam Deck."), "."), Private: x.Private, Log: []string{}, Tags: []string{}}
		r.Installed = a.set.Folder != "" && len(x.dirsIn(a.set.Folder)) > 0
		tag := a.set.Installed[x.ID]
		if !r.Installed {
			tag = ""
		}
		r.Have = short(tag)
		if m := manual[x.ID]; tag != "" && m.Version == tag {
			r.Manual = strings.TrimSuffix("Wgrany ręcznie, "+manualTime(m.At), ", ")
		}
		r.Off = deckOnly(x) && !r.Installed && !a.set.Enabled[x.ID]
		rels := a.releases[x.ID]
		for i, l := range rels {
			if i < 12 {
				r.Tags = append(r.Tags, l.Tag)
			}
		}
		if len(rels) > 0 {
			r.Last = short(rels[0].Tag)
			r.Update = !r.Off && tag != rels[0].Tag
			if r.Manual != "" && build(tag) > build(rels[0].Tag) {
				r.Update = false // put in by hand before its release came out
			}
			if w := a.waits[x.ID]; r.Update && w.tag == rels[0].Tag {
				r.Wait = w.why
			} else if r.Update && a.set.Held[x.ID] == rels[0].Tag {
				r.Wait = "held"
			}
			at := -1
			for i, l := range rels {
				if l.Tag == tag {
					at = i
					break
				}
			}
			upto := at
			if at <= 0 {
				upto = 1
			}
			r.Restart = at < 0
			for _, l := range rels[:upto] {
				r.Restart = r.Restart || (at != 0 && l.Restart)
				for _, n := range l.Notes {
					if len(r.Log) < 9 {
						r.Log = append(r.Log, n)
					}
				}
			}
		}
		if j := a.jobs[x.ID]; j != nil {
			r.Phase, r.Pct, r.Done, r.Error = j.phase, j.pct, j.done, j.err
		}
		for _, c := range s.Copies {
			if c.ID == x.ID {
				r.Prev, r.PrevDir = c.Tag, c.Dir
				if r.Prev == "" {
					r.Prev = "poprzedniej"
				}
				break
			}
		}
		s.Rows = append(s.Rows, r)
	}
	return s
}

// ---------------------------------------------------------------- calls from the window

type Args struct {
	ID    string `json:"id"`
	Tag   string `json:"tag"`
	Dir   string `json:"dir"`
	Value string `json:"value"`
	On    bool   `json:"on"`
}

func (a *App) call(method string, in Args) (any, error) {
	a.mu.Lock()
	if !a.busy {
		a.reload()
	}
	a.mu.Unlock()
	switch method {
	case "state":
		return a.state(), nil
	case "check":
		go a.refresh(true)
	case "open": // the window is up
		a.windowUp()
		a.mu.Lock()
		quiet := a.set.NoCheck
		a.mu.Unlock()
		if quiet {
			a.mu.Lock()
			if len(a.addons) == 0 {
				var c catalog
				_ = json.Unmarshal([]byte(bundledCatalog), &c)
				a.addons = c.Addons
			}
			a.mu.Unlock()
		} else {
			go a.refresh(false)
		}
		ticking.Do(func() { go a.keepFresh() })
	case "launcher":
		return nil, a.updateLauncher()
	case "install":
		return nil, a.start([]string{in.ID}, func(x Addon) (string, error) {
			done, err := a.install(x, in.Tag, false)
			if err == nil && done != "" {
				a.hold(x.ID, in.Tag)
			}
			return done, err
		})
	case "all":
		var ids []string
		for _, r := range a.state().Rows {
			if r.Update && (r.Installed || a.wanted(r)) {
				ids = append(ids, r.ID)
			}
		}
		if len(ids) == 0 {
			return nil, nil
		}
		return nil, a.start(ids, func(x Addon) (string, error) {
			done, err := a.install(x, "", false)
			if err == nil && done != "" {
				a.hold(x.ID, "")
			}
			return done, err
		})
	case "restore":
		return nil, a.start([]string{in.ID}, func(x Addon) (string, error) {
			done, err := a.restore(x, in.Dir)
			if err == nil {
				a.mu.Lock()
				tag := a.set.Installed[x.ID]
				a.mu.Unlock()
				if tag == "" {
					tag = "?"
				}
				a.hold(x.ID, tag)
			}
			return done, err
		})
	case "forget":
		for _, c := range a.copies() { // only a copy that is really there
			if c.ID == in.ID && c.Dir == in.Dir {
				return nil, os.RemoveAll(filepath.Join(a.copiesDir(c.ID), c.Dir))
			}
		}
	case "answer":
		a.mu.Lock()
		waiting := a.ask != nil
		a.ask = nil
		a.mu.Unlock()
		if waiting {
			a.answer <- in.On
		}
	case "enable":
		a.mu.Lock()
		a.set.Enabled[in.ID] = in.On
		a.save()
		a.mu.Unlock()
	case "option":
		a.mu.Lock()
		defer a.mu.Unlock()
		switch in.ID {
		case "check":
			a.set.NoCheck = !in.On
		case "warn":
			a.set.NoWarn = !in.On
		case "count":
			a.set.NoCount = !in.On
		case "auto":
			a.set.NoAuto = !in.On
		case "autostart":
			return nil, setAutostart(in.On)
		}
		a.save()
	case "key":
		a.mu.Lock()
		if !a.keyBusy {
			a.keyBusy, a.keyFail = true, ""
			go func() { // asks GitHub, so the window must not wait for it
				err := a.setKey(strings.TrimSpace(in.Value))
				a.mu.Lock()
				a.keyBusy = false
				if err != nil {
					a.keyFail = err.Error()
				}
				a.mu.Unlock()
			}()
		}
		a.mu.Unlock()
	case "folder":
		return nil, a.setFolder(in.Value)
	default:
		return nil, errors.New("nieznane polecenie")
	}
	return nil, nil
}

// wanted: "update all" installs new addons only when you turned them on yourself.
func (a *App) wanted(r Row) bool {
	a.mu.Lock()
	defer a.mu.Unlock()
	return a.set.Enabled[r.ID]
}

func (a *App) setKey(key string) error {
	if key != "" {
		if !keyRe.MatchString(key) {
			return errors.New("To nie wygląda na klucz GitHuba")
		}
		var any struct{}
		if err := a.getJSON(apiBase+"/repos/"+privateRepo, "application/vnd.github+json", key, &any); err != nil {
			return err
		}
	}
	safe := ""
	if key != "" {
		var err error
		if safe, err = protect(key); err != nil {
			return errors.New("Windows nie pozwolił zapisać klucza")
		}
	}
	a.mu.Lock()
	a.set.Key = safe
	a.save()
	a.mu.Unlock()
	go a.check(true)
	return nil
}

func (a *App) setFolder(p string) error {
	dir := addonsDirFrom(p)
	if dir == "" {
		return errors.New("Tu nie ma World of Warcraft. Wskaż folder _forever_")
	}
	a.mu.Lock()
	defer a.mu.Unlock()
	if a.busy {
		return errors.New("Poczekaj, aż skończy się aktualizacja")
	}
	a.set.Folder = dir
	a.save()
	return nil
}
