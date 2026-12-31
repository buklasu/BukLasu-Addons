//go:build !windows

package main

import (
	"os"
	"os/exec"
)

func protect(s string) (string, error) { return s, nil }
func unprotect(s string) string        { return s }
func gameRunning() bool                { _, err := os.Stat(os.Getenv("GAME")); return err == nil }
func findAddonsDir() string            { return addonsDirFrom(os.Getenv("WOW")) }
func autostart() bool                  { return false }
func setAutostart(bool) error          { return nil }

func quietly(*exec.Cmd) {}
