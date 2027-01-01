package main

// The program is its own installer: started from anywhere else, it puts itself in
// one lasting place, with shortcuts, a line among the installed apps and the start
// with Windows. Everything belongs to this user only, so no admin is asked for.

import (
	"errors"
	"io"
	"log"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"time"
	"unsafe"

	"golang.org/x/sys/windows"
	"golang.org/x/sys/windows/registry"
)

const (
	installedFlag = "--installed"
	uninstallFlag = "--uninstall"
	uninstallKey  = `Software\Microsoft\Windows\CurrentVersion\Uninstall\` + title
)

func homeDir() string {
	dir, err := windows.KnownFolderPath(windows.FOLDERID_UserProgramFiles, windows.KF_FLAG_CREATE)
	if err != nil || dir == "" {
		base, _ := os.UserCacheDir()
		dir = filepath.Join(base, "Programs")
	}
	return filepath.Join(dir, title)
}

func homeExe() string { return filepath.Join(homeDir(), title+".exe") }

func atHome() bool {
	exe, err := os.Executable()
	return err == nil && strings.EqualFold(filepath.Clean(exe), filepath.Clean(homeExe()))
}

func agree(text string) bool {
	r, _, _ := user32.NewProc("MessageBoxW").Call(0, ptr(text), ptr(title), 0x4|0x20|0x10000)
	return r == 6
}

func (a *App) markHome() {
	if atHome() {
		_ = os.WriteFile(filepath.Join(homeDir(), "version.txt"), []byte(version), 0o600)
	}
}

// settle gives true when the installed program took over and this one should leave.
func settle(quiet bool) bool {
	if atHome() {
		return false
	}
	there := exists(homeExe())
	if there {
		b, _ := os.ReadFile(filepath.Join(homeDir(), "version.txt"))
		if v := strings.TrimSpace(string(b)); v != "" && !newer(version, v) {
			if quiet {
				return run(homeExe(), quietFlag)
			}
			return run(homeExe())
		}
	}
	if !quiet && !agree("Zainstalować BukLasu Addons "+version+"?\n\nProgram dostanie stałe miejsce, skrót na pulpicie i w menu Start, i będzie się sam włączał razem z Windowsem. Ustawienia zostają.") {
		return false
	}
	if err := install(there); err != nil {
		log.Println("install:", err)
		if !quiet {
			message(err.Error())
		}
		return false
	}
	if quiet {
		return run(homeExe(), quietFlag)
	}
	return run(homeExe(), installedFlag)
}

func run(exe string, args ...string) bool {
	cmd := exec.Command(exe, args...)
	cmd.Dir = filepath.Dir(exe)
	if err := cmd.Start(); err != nil {
		log.Println("run:", err)
		return false
	}
	return true
}

func install(again bool) error {
	if err := stopOther(); err != nil {
		return err
	}
	defer letGo()
	from, err := os.Executable()
	if err != nil {
		return errors.New("Nie wiem, gdzie leży plik programu")
	}
	if err := os.MkdirAll(homeDir(), 0o755); err != nil {
		return errors.New("Nie mogę utworzyć folderu programu")
	}
	tmp := homeExe() + ".new"
	if err := copyExe(from, tmp); err != nil {
		_ = os.Remove(tmp)
		return errors.New("Nie mogę zapisać programu. Sprawdź miejsce na dysku")
	}
	for i := 0; ; i++ { // one that has just been closed can hold its file for a moment
		if err = os.Rename(tmp, homeExe()); err == nil {
			break
		}
		if i == 50 {
			_ = os.Remove(tmp)
			return errors.New("Windows trzyma stary plik programu. Zamknij go i spróbuj jeszcze raz")
		}
		time.Sleep(100 * time.Millisecond)
	}
	_ = os.WriteFile(filepath.Join(homeDir(), "version.txt"), []byte(version), 0o600)
	for _, s := range shortcuts() {
		if again && !exists(s) {
			continue // thrown away by the user
		}
		if err := shortcut(s, homeExe()); err != nil {
			log.Println("shortcut:", s, err)
		}
	}
	if k, _, err := registry.CreateKey(registry.CURRENT_USER, uninstallKey, registry.SET_VALUE); err == nil {
		for n, v := range map[string]string{"DisplayName": title, "DisplayVersion": version, "Publisher": "BukLasu", "DisplayIcon": homeExe(),
			"InstallLocation": homeDir(), "UninstallString": `"` + homeExe() + `" ` + uninstallFlag} {
			_ = k.SetStringValue(n, v)
		}
		_ = k.SetDWordValue("NoModify", 1)
		_ = k.SetDWordValue("NoRepair", 1)
		k.Close()
	}
	if !again || autostart() {
		if err := startWithWindows(homeExe()); err != nil {
			log.Println("autostart:", err)
		}
	}
	return nil
}

func copyExe(from, to string) error {
	r, err := os.Open(from)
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
}

func shortcuts() []string {
	var out []string
	for _, id := range []*windows.KNOWNFOLDERID{windows.FOLDERID_Desktop, windows.FOLDERID_Programs} {
		if dir, err := windows.KnownFolderPath(id, 0); err == nil {
			out = append(out, filepath.Join(dir, title+".lnk"))
		}
	}
	return out
}

func letGo() {
	if lock != 0 {
		_ = windows.CloseHandle(lock)
		lock = 0
	}
}

// stopOther closes a running launcher, an older one too, and takes its place.
func stopOther() error {
	if takeLock() {
		return nil
	}
	h, _, _ := user32.NewProc("FindWindowW").Call(ptr("BukLasuTray"), 0)
	said := uintptr(0)
	if h != 0 {
		user32.NewProc("SendMessageTimeoutW").Call(h, trayQuit, 0, 0, 2, 3000, uintptr(unsafe.Pointer(&said)))
	}
	if said == 2 {
		return errors.New("Launcher właśnie wgrywa addon. Poczekaj chwilę i spróbuj jeszcze raz")
	}
	for i := 0; i < 80; i++ {
		if takeLock() {
			return nil
		}
		if i == 20 && said == 0 { // a launcher from before 1.4 does not know the question
			endOld(h)
		}
		time.Sleep(100 * time.Millisecond)
	}
	return errors.New("Zamknij najpierw uruchomiony launcher: prawy klik na ikonkę przy zegarku, „Zamknij program”")
}

func endOld(h uintptr) {
	if h == 0 { // older still: only the window
		h, _, _ = user32.NewProc("FindWindowW").Call(0, ptr(title))
	}
	if h == 0 {
		return
	}
	var pid uint32
	user32.NewProc("GetWindowThreadProcessId").Call(h, uintptr(unsafe.Pointer(&pid)))
	p, err := windows.OpenProcess(windows.PROCESS_TERMINATE|windows.PROCESS_QUERY_LIMITED_INFORMATION, false, pid)
	if err != nil {
		return
	}
	defer windows.CloseHandle(p)
	_ = windows.TerminateProcess(p, 0)
}

// uninstall takes the program away; the addons and the settings stay.
func uninstall() {
	if !agree("Odinstalować BukLasu Addons?\n\nAddony w grze i kopie zapasowe zostają.") {
		return
	}
	if err := stopOther(); err != nil {
		message(err.Error())
		return
	}
	_ = setAutostart(false)
	for _, s := range shortcuts() {
		_ = os.Remove(s)
	}
	_ = registry.DeleteKey(registry.CURRENT_USER, uninstallKey)
	_ = os.Remove(filepath.Join(homeDir(), "version.txt"))
	// A running program cannot delete itself, so it goes to the temporary files.
	if atHome() {
		_ = os.Rename(homeExe(), filepath.Join(os.TempDir(), "BukLasu-Addons-"+time.Now().Format("150405")+".exe"))
	}
	_ = os.Remove(homeDir())
	message("Gotowe. BukLasu Addons jest odinstalowany.")
}

// shortcut writes a .lnk through the shell's own object.
func shortcut(at, exe string) error {
	ole32.NewProc("CoInitializeEx").Call(0, 2)
	defer ole32.NewProc("CoUninitialize").Call()
	class := windows.GUID{Data1: 0x00021401, Data4: [8]byte{0xC0, 0, 0, 0, 0, 0, 0, 0x46}}
	link := windows.GUID{Data1: 0x000214F9, Data4: [8]byte{0xC0, 0, 0, 0, 0, 0, 0, 0x46}}
	file := windows.GUID{Data1: 0x0000010B, Data4: [8]byte{0xC0, 0, 0, 0, 0, 0, 0, 0x46}}
	type object struct{ table *[32]uintptr }
	var l, f *object
	call := func(o *object, n int, args ...uintptr) error {
		r, _, _ := syscall.SyscallN(o.table[n], append([]uintptr{uintptr(unsafe.Pointer(o))}, args...)...)
		if int32(r) < 0 {
			return syscall.Errno(r)
		}
		return nil
	}
	if r, _, _ := ole32.NewProc("CoCreateInstance").Call(uintptr(unsafe.Pointer(&class)), 0, 1, uintptr(unsafe.Pointer(&link)), uintptr(unsafe.Pointer(&l))); int32(r) < 0 || l == nil {
		return syscall.Errno(r)
	}
	defer call(l, 2)
	if err := call(l, 20, ptr(exe)); err != nil { // SetPath
		return err
	}
	_ = call(l, 9, ptr(filepath.Dir(exe))) // SetWorkingDirectory
	_ = call(l, 17, ptr(exe), 0)           // SetIconLocation
	_ = call(l, 7, ptr("Addony BukLasu do WoW Forever"))
	if err := call(l, 0, uintptr(unsafe.Pointer(&file)), uintptr(unsafe.Pointer(&f))); err != nil {
		return err
	}
	defer call(f, 2)
	return call(f, 6, ptr(at), 1) // Save
}
