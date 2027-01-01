package main

import (
	_ "embed"
	"fmt"
	"log"
	"os"
	"path/filepath"
	"runtime"
	"time"
	"unsafe"

	webview2 "github.com/jchv/go-webview2"
	"golang.org/x/sys/windows"
)

const (
	title     = "BukLasu Addons"
	quietFlag = "--quiet"
	width     = 1074
	height    = 674
)

var (
	user32  = windows.NewLazySystemDLL("user32")
	shell32 = windows.NewLazySystemDLL("shell32")
	ole32   = windows.NewLazySystemDLL("ole32")
)

// Windows only sees a number, so the texts are kept from being cleaned up.
var kept = map[string]*uint16{}

func ptr(s string) uintptr {
	if kept[s] == nil {
		kept[s], _ = windows.UTF16PtrFromString(s)
	}
	return uintptr(unsafe.Pointer(kept[s]))
}

var picked [1024]uint16

//go:embed WebView2Loader.dll
var loaderDLL []byte

func message(text string) { user32.NewProc("MessageBoxW").Call(0, ptr(text), ptr(title), 0x40) }

var lock windows.Handle

func takeLock() bool {
	name, _ := windows.UTF16PtrFromString(`Local\BukLasuAddons`)
	h, err := windows.CreateMutex(nil, false, name)
	if err == windows.ERROR_ALREADY_EXISTS {
		_ = windows.CloseHandle(h)
		return false
	}
	lock = h
	return true
}

// alreadyOpen brings the running window up instead of opening a second one.
func alreadyOpen() bool {
	if takeLock() {
		return false
	}
	if len(os.Args) > 1 && os.Args[1] == updatedFlag { // the old one is just leaving
		for i := 0; i < 100; i++ {
			time.Sleep(100 * time.Millisecond)
			if takeLock() {
				return false
			}
		}
	}
	if len(os.Args) > 1 && os.Args[1] == quietFlag {
		return true
	}
	if h, _, _ := user32.NewProc("FindWindowW").Call(ptr("BukLasuTray"), 0); h != 0 {
		user32.NewProc("AllowSetForegroundWindow").Call(uintptr(0xffffffff))
		user32.NewProc("PostMessageW").Call(h, trayCall, 0, 0)
	}
	return true
}

// pickFolder shows the usual Windows folder window on a thread of its own.
func pickFolder(owner uintptr) string {
	out := make(chan string)
	go func() {
		runtime.LockOSThread()
		ole32.NewProc("CoInitializeEx").Call(0, 2)
		defer ole32.NewProc("CoUninitialize").Call()
		picked = [1024]uint16{}
		buf := picked[:]
		text := ptr("Wskaż folder World of Warcraft albo _forever_")
		info := struct {
			Owner, Root     uintptr
			Display, Title  uintptr
			Flags           uint32
			Callback, Param uintptr
			Image           int32
		}{Owner: owner, Display: uintptr(unsafe.Pointer(&buf[0])), Title: text, Flags: 0x51}
		id, _, _ := shell32.NewProc("SHBrowseForFolderW").Call(uintptr(unsafe.Pointer(&info)))
		if id == 0 {
			out <- ""
			return
		}
		shell32.NewProc("SHGetPathFromIDListEx").Call(id, uintptr(unsafe.Pointer(&buf[0])), uintptr(len(buf)), 0)
		ole32.NewProc("CoTaskMemFree").Call(id)
		out <- windows.UTF16ToString(buf)
	}()
	return <-out
}

func main() {
	runtime.LockOSThread()
	quiet := len(os.Args) > 1 && os.Args[1] == quietFlag
	base, err := os.UserCacheDir()
	if err != nil {
		message("Nie mogę znaleźć folderu na ustawienia.")
		return
	}
	data := filepath.Join(base, appName)
	_ = os.MkdirAll(data, 0o700)
	if f, err := os.Create(filepath.Join(data, "log.txt")); err == nil {
		log.SetOutput(f)
	}
	log.Println("start", version, os.Args)
	flag := ""
	if len(os.Args) > 1 {
		flag = os.Args[1]
	}
	if flag == uninstallFlag {
		uninstall()
		return
	}
	if (flag == "" || flag == quietFlag) && settle(quiet) {
		return
	}
	if alreadyOpen() {
		return
	}
	app := newApp(data)
	if len(os.Args) > 1 && os.Args[1] == "--selftest" {
		selftest(app)
		return
	}
	app.startOnce()
	app.markHome()

	// The icon by the clock is always there; the window comes when it is called.
	wanted, leaving := !quiet, false
	var hwnd uintptr
	show := func() {
		wanted = true
		if hwnd != 0 {
			user32.NewProc("ShowWindow").Call(hwnd, 9)
			user32.NewProc("SetForegroundWindow").Call(hwnd)
		}
	}
	leave := func() bool {
		if app.state().Busy {
			return false // never in the middle of an update
		}
		leaving, closing = true, true
		if hwnd != 0 {
			user32.NewProc("PostMessageW").Call(hwnd, wmClose, 0, 0)
		}
		return true
	}
	icon := newTray(show, leave, func() []trayItem {
		count, start := app.state().Count.On, autostart()
		return []trayItem{
			{"Otwórz", false, show},
			{"Licz mój gear w tle", count, func() { _, _ = app.call("option", Args{ID: "count", On: !count}) }},
			{"Włączaj razem z Windowsem", start, func() { _ = setAutostart(!start) }},
			{"", false, nil},
			{"Zamknij program", false, func() { leave() }},
		}
	})
	defer icon.remove()
	go app.countLoop()
	go app.tellTray(icon)
	if flag == installedFlag {
		icon.say("Zainstalowany. Od teraz włącza się z Windowsem i czeka tutaj, przy zegarku.")
	}
	if quiet {
		go app.quietStart(icon)
		waitInTray(func() bool { return wanted || leaving })
		if leaving {
			return
		}
	}

	shell32.NewProc("SetCurrentProcessExplicitAppUserModelID").Call(ptr("BukLasu.Addons"))
	// Microsoft's loader, put beside the settings and loaded the ordinary way.
	loader := filepath.Join(data, "WebView2Loader.dll")
	if err := os.WriteFile(loader, loaderDLL, 0o600); err == nil {
		_, err = windows.LoadLibrary(loader)
		log.Println("loader", err)
	}
	os.Setenv("WEBVIEW2_DEFAULT_BACKGROUND_COLOR", "FF0C0A08")
	scale := 1.0
	if p := user32.NewProc("GetDpiForSystem"); p.Find() == nil {
		dpi, _, _ := p.Call()
		scale = float64(dpi) / 96
	}
	metric := func(i uintptr) float64 { v, _, _ := user32.NewProc("GetSystemMetrics").Call(i); return float64(v) }
	scale = min(scale, metric(0)*0.95/width, metric(1)*0.9/height)

	w := webview2.NewWithOptions(webview2.WebViewOptions{AutoFocus: true, DataPath: filepath.Join(data, "webview"),
		WindowOptions: webview2.WindowOptions{Title: title, Width: uint(width * scale), Height: uint(height * scale), IconId: 1, Center: true}})
	if w == nil {
		message("Brakuje składnika Microsoft Edge WebView2.\n\nZainstaluj \"WebView2 Runtime\" ze strony Microsoftu i uruchom program jeszcze raz.")
		return
	}
	defer w.Destroy()
	hwnd = uintptr(w.Window())
	keepWindow(hwnd)
	send := user32.NewProc("PostMessageW")
	// A sharp small icon for the taskbar.
	var module windows.Handle
	_ = windows.GetModuleHandleEx(0, nil, &module)
	for kind, size := range []float64{metric(49), metric(11)} {
		pic, _, _ := user32.NewProc("LoadImageW").Call(uintptr(module), 1, 1, uintptr(size), uintptr(size), 0)
		user32.NewProc("SendMessageW").Call(hwnd, 0x80, uintptr(kind), pic)
	}

	app.release = func() { _ = windows.CloseHandle(lock) }
	app.reclaim = func() { takeLock() }
	app.quit = func() { closing = true; send.Call(hwnd, wmClose, 0, 0) }

	picking := false
	err = w.Bind("rpc", func(method string, in Args) (any, error) {
		switch method {
		case "window":
			switch in.Value {
			case "drag":
				user32.NewProc("ReleaseCapture").Call()
				send.Call(hwnd, 0xA1, 2, 0) // WM_NCLBUTTONDOWN on the caption
			case "min":
				user32.NewProc("ShowWindow").Call(hwnd, 6)
			case "close":
				user32.NewProc("ShowWindow").Call(hwnd, 0) // to the icon by the clock
			}
			return nil, nil
		case "pick":
			if picking {
				return nil, nil
			}
			picking = true
			go func() {
				p := pickFolder(hwnd)
				w.Dispatch(func() {
					picking = false
					if p == "" {
						return
					}
					if err := app.setFolder(p); err != nil {
						message(err.Error())
					}
				})
			}()
			return nil, nil
		}
		return app.call(method, in)
	})
	if err != nil {
		log.Fatal(err)
	}
	w.SetHtml(string(page))
	w.Run()
}

// selftest tries the Windows parts that need no window and writes the answers to the log.
func selftest(app *App) {
	p, err := protect("tajne")
	log.Println("protect", err, p != "tajne", unprotect(p) == "tajne", unprotect("zle") == "")
	log.Println("folder", app.set.Folder)
	log.Println("game", gameRunning())
	log.Println("autostart", autostart(), setAutostart(true), autostart(), setAutostart(false), autostart(), setAutostart(false))
	for _, d := range []string{"BukLasuEllesmere"} {
		src := filepath.Join(app.work(), "new", d)
		_ = os.MkdirAll(src, 0o755)
		_ = os.WriteFile(filepath.Join(src, "a.lua"), []byte("nowe"), 0o644)
		x := Addon{ID: "t", Folders: []string{d}}
		log.Println("backup", app.backup(x, "v1", true), "swap", app.swap(x, filepath.Dir(src), []string{d}))
		b, _ := os.ReadFile(filepath.Join(app.set.Folder, d, "a.lua"))
		log.Println("content", string(b), len(app.copies()))
	}
}

// startOnce turns on starting with Windows the first time; later it is up to the user.
func (a *App) startOnce() {
	a.mu.Lock()
	first := !a.set.Trayed
	if first {
		a.set.Trayed = true
		a.save()
	}
	a.mu.Unlock()
	if (first || autostart()) && (atHome() || !exists(homeExe())) { // again also when the program lies somewhere else now
		if err := setAutostart(true); err != nil {
			log.Println("autostart:", err)
		}
	}
}

// quietStart looks for news without a window and says when something waits for the user.
func (a *App) quietStart(t *tray) {
	a.mu.Lock()
	greet := !a.set.Greeted
	if greet {
		a.set.Greeted = true
		a.save()
	}
	off := a.set.NoCheck
	a.mu.Unlock()
	if greet { // once, so that it is known where to look
		time.Sleep(5 * time.Second)
		t.say("Włączyłem się razem z Windowsem i czekam tutaj, przy zegarku.")
	}
	if !off {
		a.refresh(true)
		for a.state().Busy {
			time.Sleep(time.Second)
		}
		s, n := a.state(), 0
		for _, r := range s.Rows {
			if r.Update && r.Installed && r.Wait != "held" {
				n++
			}
		}
		if s.Self.New != "" {
			t.say("Jest nowa wersja launchera. Kliknij, żeby ją wgrać.")
		} else if n > 0 {
			t.say("Czeka aktualizacja addonu. Kliknij, żeby zobaczyć.")
		}
	}
	ticking.Do(func() { go a.keepFresh() })
}

// tellTray keeps the words over the icon true and says when new answers are ready.
func (a *App) tellTray(t *tray) {
	was, last := false, ""
	for ; ; time.Sleep(2 * time.Second) {
		a.mu.Lock()
		c := a.countState()
		a.mu.Unlock()
		text, name := title, ""
		for _, r := range c.Rows {
			if r.State == "now" {
				name = r.Name
			}
		}
		if name != "" {
			text = fmt.Sprintf("%s: %s, %s %.0f%%", title, name, c.Phase, c.Pct)
		}
		if text != last {
			t.tip(text)
			last = text
		}
		if was && name == "" && c.Error == "" && c.On && c.Path == "" {
			t.say("Twój gear policzony. Zrób /reload w grze.")
		}
		was = name != ""
	}
}
