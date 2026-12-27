//go:build !windows

package main

import "os"

func protect(s string) (string, error) { return s, nil }
func unprotect(s string) string        { return s }
func gameRunning() bool                { return os.Getenv("GAME") != "" }
func findAddonsDir() string            { return addonsDirFrom(os.Getenv("WOW")) }
func autostart() bool                  { return false }
func setAutostart(bool) error          { return nil }
