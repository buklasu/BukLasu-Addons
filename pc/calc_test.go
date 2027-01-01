package main

import (
	"os"
	"testing"
	"time"
)

// SV=saved file SIM=127.0.0.1:3399 [BUILD=frost] [OUT=Own.lua] go test -run Count -v
func TestCount(t *testing.T) {
	if os.Getenv("SV") == "" {
		t.Skip()
	}
	f, _ := os.ReadFile(os.Getenv("SV"))
	chars, err := readChars(string(f))
	if err != nil {
		t.Fatal(err)
	}
	d, err := loadSims()
	if err != nil {
		t.Fatal(err)
	}
	var out []ownChar
	for _, c := range chars {
		t.Log(c.Name, c.Class, c.Level, c.Race, c.Build, c.Sign)
		if c.Level < 60 {
			continue
		}
		r := ownChar{Key: c.Key, Name: c.Name, Sign: c.Sign, At: time.Now(), Builds: map[string]*ownBuild{}}
		for id, b := range d.Builds {
			if b.Class != c.Class || os.Getenv("BUILD") != "" && os.Getenv("BUILD") != id {
				continue
			}
			from := time.Now()
			s := &simmer{data: d, addr: os.Getenv("SIM"), target: 0.1}
			o, err := s.build(b, c)
			if err != nil {
				t.Fatal(id, err)
			}
			t.Log(id, o.Base, o.Full, o.Worn, *o.Held, s.done, time.Since(from))
			r.Builds[id] = o
		}
		out = append(out, r)
	}
	if p := os.Getenv("OUT"); p != "" {
		_ = os.WriteFile(p, []byte(ownLua(out)), 0o644)
	}
}
