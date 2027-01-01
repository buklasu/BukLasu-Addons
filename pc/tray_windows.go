package main

// The icon by the clock. It has a hidden window of its own, so the launcher can wait
// there without drawing anything until somebody calls it.

import (
	"log"
	"os/exec"
	"syscall"
	"time"
	"unsafe"

	"golang.org/x/sys/windows"
)

const (
	trayTitle = "BukLasu Addons Tray"
	trayClick = 0x8000 + 11 // WM_APP is taken by the web view
	trayCall  = 0x8000 + 12 // another copy was started: show yourself
	trayQuit  = 0x8000 + 13 // a newer one is being installed: 1 leaving, 2 busy
	wmClose   = 0x10
)

type notifyIcon struct {
	Size        uint32
	Hwnd        uintptr
	ID, Flags   uint32
	Message     uint32
	Icon        uintptr
	Tip         [128]uint16
	State, Mask uint32
	Info        [256]uint16
	Version     uint32
	InfoTitle   [64]uint16
	InfoFlags   uint32
	GUID        windows.GUID
	BalloonIcon uintptr
}

type tray struct {
	icon    notifyIcon
	created uint32 // the taskbar was made again, for example after Explorer crashed
	open    func()
	quit    func() bool
	menu    func() []trayItem
}

type trayItem struct {
	text string
	on   bool
	run  func()
}

func put(to []uint16, s string) {
	t, _ := windows.UTF16FromString(s)
	if len(t) > len(to) {
		t = append(t[:len(to)-1], 0)
	}
	copy(to, t)
}

func shellIcon(what uintptr, n *notifyIcon) bool {
	r, _, _ := shell32.NewProc("Shell_NotifyIconW").Call(what, uintptr(unsafe.Pointer(n)))
	return r != 0
}

var theTray *tray

var trayProc = windows.NewCallback(func(hwnd, msg, wp, lp uintptr) uintptr {
	t := theTray
	switch {
	case t == nil:
	case msg == trayClick:
		switch lp & 0xffff {
		case 0x202, 0x405: // left button up, click on the notice
			t.open()
		case 0x205: // right button up
			t.show(hwnd)
		}
		return 0
	case msg == trayQuit:
		if t.quit() {
			user32.NewProc("PostMessageW").Call(hwnd, 0, 0, 0) // wakes the loop that waits in the tray
			return 1
		}
		return 2
	case msg == trayCall:
		t.open()
		return 0
	case uint32(msg) == t.created && t.created != 0:
		shellIcon(0, &t.icon)
		return 0
	case msg == 0x11: // Windows is closing
		return 1
	}
	r, _, _ := user32.NewProc("DefWindowProcW").Call(hwnd, msg, wp, lp)
	return r
})

// newTray must be called on the thread that will read the messages.
func newTray(open func(), quit func() bool, menu func() []trayItem) *tray {
	var module windows.Handle
	_ = windows.GetModuleHandleEx(0, nil, &module)
	wc := struct {
		Size, Style                        uint32
		Proc                               uintptr
		ClsExtra, WndExtra                 int32
		Instance, Icon, Cursor, Background uintptr
		Menu, Name                         uintptr
		IconSm                             uintptr
	}{Proc: trayProc, Instance: uintptr(module), Name: ptr("BukLasuTray")}
	wc.Size = uint32(unsafe.Sizeof(wc))
	user32.NewProc("RegisterClassExW").Call(uintptr(unsafe.Pointer(&wc)))
	hwnd, _, _ := user32.NewProc("CreateWindowExW").Call(0, ptr("BukLasuTray"), ptr(trayTitle), 0, 0, 0, 0, 0, 0, 0, uintptr(module), 0)
	t := &tray{open: open, quit: quit, menu: menu}
	made, _, _ := user32.NewProc("RegisterWindowMessageW").Call(ptr("TaskbarCreated"))
	t.created = uint32(made)
	w, _, _ := user32.NewProc("GetSystemMetrics").Call(49)
	icon, _, _ := user32.NewProc("LoadImageW").Call(uintptr(module), 1, 1, w, w, 0)
	t.icon = notifyIcon{Hwnd: hwnd, ID: 1, Flags: 7, Message: trayClick, Icon: icon}
	t.icon.Size = uint32(unsafe.Sizeof(t.icon))
	put(t.icon.Tip[:], title)
	theTray = t
	if !shellIcon(0, &t.icon) {
		go func() { // right after the start of Windows the taskbar may not listen yet
			for i := 0; i < 150; i++ {
				time.Sleep(2 * time.Second)
				if shellIcon(1, &t.icon) || shellIcon(0, &t.icon) {
					log.Println("tray: on after", i+1)
					return
				}
			}
		}()
	}
	return t
}

// say shows a small Windows notice; a click on it opens the window.
func (t *tray) say(text string) {
	n := t.icon
	n.Flags, n.InfoFlags = 0x10, 1
	put(n.InfoTitle[:], title)
	put(n.Info[:], text)
	shellIcon(1, &n)
}

// tip changes what is written when the mouse stands on the icon.
func (t *tray) tip(text string) {
	n := t.icon
	n.Flags = 4
	put(n.Tip[:], text)
	copy(t.icon.Tip[:], n.Tip[:])
	shellIcon(1, &n)
}

func (t *tray) remove() { shellIcon(2, &t.icon) }

func (t *tray) show(hwnd uintptr) {
	items := t.menu()
	m, _, _ := user32.NewProc("CreatePopupMenu").Call()
	for i, it := range items {
		flags := uintptr(0)
		if it.on {
			flags = 8
		}
		if it.run == nil {
			flags |= 0x800 // a line between
		}
		user32.NewProc("AppendMenuW").Call(m, flags, uintptr(i+1), ptr(it.text))
	}
	var at struct{ X, Y int32 }
	user32.NewProc("GetCursorPos").Call(uintptr(unsafe.Pointer(&at)))
	user32.NewProc("SetForegroundWindow").Call(hwnd) // otherwise the menu stays after a click elsewhere
	n, _, _ := user32.NewProc("TrackPopupMenu").Call(m, 0x100|0x2, uintptr(at.X), uintptr(at.Y), 0, hwnd, 0)
	user32.NewProc("DestroyMenu").Call(m)
	if n > 0 && int(n) <= len(items) && items[n-1].run != nil {
		items[n-1].run()
	}
}

// waitInTray reads messages until stop says that it is time to go on.
func waitInTray(stop func() bool) {
	var msg struct {
		Hwnd           uintptr
		Message        uint32
		WParam, LParam uintptr
		Time           uint32
		X, Y           int32
		Private        uint32
	}
	for !stop() {
		r, _, _ := user32.NewProc("GetMessageW").Call(uintptr(unsafe.Pointer(&msg)), 0, 0, 0)
		if int32(r) <= 0 {
			return
		}
		user32.NewProc("TranslateMessage").Call(uintptr(unsafe.Pointer(&msg)))
		user32.NewProc("DispatchMessageW").Call(uintptr(unsafe.Pointer(&msg)))
	}
}

// keepWindow makes closing the window only hide it.
var oldProc uintptr
var closing bool

var hideProc = windows.NewCallback(func(hwnd, msg, wp, lp uintptr) uintptr {
	if msg == wmClose && !closing {
		user32.NewProc("ShowWindow").Call(hwnd, 0)
		return 0
	}
	r, _, _ := user32.NewProc("CallWindowProcW").Call(oldProc, hwnd, msg, wp, lp)
	return r
})

func keepWindow(hwnd uintptr) {
	proc := -4 // GWLP_WNDPROC
	oldProc, _, _ = user32.NewProc("SetWindowLongPtrW").Call(hwnd, uintptr(proc), hideProc)
}

// quietly: no black window, and only the time that nobody else needs.
func quietly(cmd *exec.Cmd) {
	cmd.SysProcAttr = &syscall.SysProcAttr{HideWindow: true, CreationFlags: windows.CREATE_NO_WINDOW | windows.IDLE_PRIORITY_CLASS}
}
