package main

import (
	"encoding/base64"
	"fmt"
	"log"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"
	"unsafe"

	"golang.org/x/sys/windows"
	"golang.org/x/sys/windows/registry"
)

const (
	runKey      = `Software\Microsoft\Windows\CurrentVersion\Run`
	approvedKey = `Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run`
)

func blob(b []byte) *windows.DataBlob {
	if len(b) == 0 {
		return &windows.DataBlob{}
	}
	return &windows.DataBlob{Size: uint32(len(b)), Data: &b[0]}
}

func taken(b windows.DataBlob) []byte {
	out := append([]byte{}, unsafe.Slice(b.Data, b.Size)...)
	_, _ = windows.LocalFree(windows.Handle(unsafe.Pointer(b.Data)))
	return out
}

// protect encrypts the key so that only this Windows account can read it.
func protect(s string) (string, error) {
	var out windows.DataBlob
	if err := windows.CryptProtectData(blob([]byte(s)), nil, nil, 0, nil, windows.CRYPTPROTECT_UI_FORBIDDEN, &out); err != nil {
		return "", err
	}
	return base64.StdEncoding.EncodeToString(taken(out)), nil
}

func unprotect(s string) string {
	b, err := base64.StdEncoding.DecodeString(s)
	if err != nil || len(b) == 0 {
		return ""
	}
	var out windows.DataBlob
	if windows.CryptUnprotectData(blob(b), nil, nil, 0, nil, windows.CRYPTPROTECT_UI_FORBIDDEN, &out) != nil {
		return ""
	}
	return string(taken(out))
}

var game struct {
	sync.Mutex
	at   time.Time
	on   bool
	what string
}

var withWindow map[uint32]bool // filled by eachWindow, under the lock of game

var eachWindow = windows.NewCallback(func(hwnd, _ uintptr) uintptr {
	if on, _, _ := user32.NewProc("IsWindowVisible").Call(hwnd); on != 0 {
		var pid uint32
		_, _ = windows.GetWindowThreadProcessId(windows.HWND(hwnd), &pid)
		withWindow[pid] = true
	}
	return 1
})

func gameRunning() bool {
	game.Lock()
	defer game.Unlock()
	if time.Since(game.at) < 2*time.Second {
		return game.on
	}
	game.at, game.on = time.Now(), false
	snap, err := windows.CreateToolhelp32Snapshot(windows.TH32CS_SNAPPROCESS, 0)
	if err != nil {
		return false
	}
	defer windows.CloseHandle(snap)
	e := windows.ProcessEntry32{Size: uint32(unsafe.Sizeof(windows.ProcessEntry32{}))}
	found := map[uint32]string{}
	for err = windows.Process32First(snap, &e); err == nil; err = windows.Process32Next(snap, &e) {
		n := strings.ToLower(windows.UTF16ToString(e.ExeFile[:]))
		if strings.HasPrefix(n, "wow") && strings.HasSuffix(n, ".exe") && !strings.Contains(n, "voice") && !strings.Contains(n, "up") {
			found[e.ProcessID] = n
		}
	}
	// Helpers and leftovers of the game have no window, the game always has one.
	what := ""
	if len(found) > 0 {
		withWindow = map[uint32]bool{}
		user32.NewProc("EnumWindows").Call(eachWindow, 0)
		for pid, n := range found {
			what += fmt.Sprintf(" %s window=%v", n, withWindow[pid])
			game.on = game.on || withWindow[pid]
		}
	}
	if what != game.what {
		game.what = what
		log.Println("game:", game.on, what)
	}
	return game.on
}

func findAddonsDir() string {
	var roots []string
	for _, k := range []string{`SOFTWARE\WOW6432Node\Blizzard Entertainment\World of Warcraft`, `SOFTWARE\Blizzard Entertainment\World of Warcraft`} {
		if r, err := registry.OpenKey(registry.LOCAL_MACHINE, k, registry.QUERY_VALUE); err == nil {
			if v, _, err := r.GetStringValue("InstallPath"); err == nil {
				v = filepath.Clean(v)
				if strings.HasPrefix(filepath.Base(v), "_") {
					v = filepath.Dir(v)
				}
				roots = append(roots, v)
			}
			r.Close()
		}
	}
	mask, _ := windows.GetLogicalDrives()
	for i := 0; i < 26; i++ {
		d := string(rune('A'+i)) + `:\`
		p, _ := windows.UTF16PtrFromString(d)
		if mask&(1<<i) == 0 || windows.GetDriveType(p) != windows.DRIVE_FIXED {
			continue
		}
		for _, s := range []string{"", "Program Files (x86)", "Program Files", "Games", "Gry", "Blizzard", "Battle.net"} {
			roots = append(roots, filepath.Join(d, s, "World of Warcraft"))
		}
	}
	for _, r := range roots {
		if isDir(filepath.Join(r, "_forever_")) {
			return filepath.Join(r, "_forever_", "Interface", "AddOns")
		}
	}
	return ""
}

func autostart() bool {
	k, err := registry.OpenKey(registry.CURRENT_USER, runKey, registry.QUERY_VALUE)
	if err != nil {
		return false
	}
	defer k.Close()
	if _, _, err = k.GetStringValue(appName); err != nil {
		return false
	}
	// Turned off in the Task Manager: Windows keeps the line but does not start it.
	if s, err := registry.OpenKey(registry.CURRENT_USER, approvedKey, registry.QUERY_VALUE); err == nil {
		defer s.Close()
		if b, _, err := s.GetBinaryValue(appName); err == nil && len(b) > 0 && b[0]&1 == 1 {
			return false
		}
	}
	return true
}

func setAutostart(on bool) error {
	k, _, err := registry.CreateKey(registry.CURRENT_USER, runKey, registry.SET_VALUE)
	if err != nil {
		return err
	}
	defer k.Close()
	if !on {
		if err := k.DeleteValue(appName); err != registry.ErrNotExist {
			return err
		}
		return nil
	}
	exe, err := os.Executable()
	if err != nil {
		return err
	}
	return startWithWindows(exe)
}

// startWithWindows writes the line and lifts a ban from the Task Manager, as the user has just asked for it.
func startWithWindows(exe string) error {
	k, _, err := registry.CreateKey(registry.CURRENT_USER, runKey, registry.SET_VALUE)
	if err != nil {
		return err
	}
	defer k.Close()
	if s, err := registry.OpenKey(registry.CURRENT_USER, approvedKey, registry.SET_VALUE); err == nil {
		_ = s.DeleteValue(appName)
		s.Close()
	}
	return k.SetStringValue(appName, `"`+exe+`" --quiet`)
}
