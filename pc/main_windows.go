package main

import (
	_ "embed"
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
	title  = "BukLasu Addons"
	width  = 1074
	height = 674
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
	if h, _, _ := user32.NewProc("FindWindowW").Call(0, ptr(title)); h != 0 {
		user32.NewProc("ShowWindow").Call(h, 9)
		user32.NewProc("SetForegroundWindow").Call(h)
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
	quiet := len(os.Args) > 1 && os.Args[1] == "--quiet"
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
	if alreadyOpen() {
		return
	}
	app := newApp(data)
	if len(os.Args) > 1 && os.Args[1] == "--selftest" {
		selftest(app)
		return
	}
	if quiet { // started with Windows: the window comes only when it needs the user
		app.refresh(true)
		for app.state().Busy {
			time.Sleep(200 * time.Millisecond)
		}
		news := app.state().Self.New != ""
		for _, r := range app.state().Rows {
			news = news || r.Update && r.Installed && r.Wait != "held"
		}
		if !news {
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
	hwnd := uintptr(w.Window())
	send := user32.NewProc("PostMessageW")
	// A sharp small icon for the taskbar.
	var module windows.Handle
	_ = windows.GetModuleHandleEx(0, nil, &module)
	for kind, size := range []float64{metric(49), metric(11)} {
		icon, _, _ := user32.NewProc("LoadImageW").Call(uintptr(module), 1, 1, uintptr(size), uintptr(size), 0)
		user32.NewProc("SendMessageW").Call(hwnd, 0x80, uintptr(kind), icon)
	}

	app.release = func() { _ = windows.CloseHandle(lock) }
	app.reclaim = func() { takeLock() }
	app.quit = func() { send.Call(hwnd, 0x10, 0, 0) }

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
				if app.state().Busy {
					return nil, nil // never in the middle of an update
				}
				send.Call(hwnd, 0x10, 0, 0)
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
