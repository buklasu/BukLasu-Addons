package main

// Counts in the WoWSims Forever simulator (github.com/wowsims/forever, MIT) what every
// serious item would bring to the gear a character wears now. It needs no window and
// knows nothing of the launcher; sims.gz holds the fights, made from the addon's own work.

import (
	"bytes"
	"compress/gzip"
	_ "embed"
	"encoding/base64"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math"
	"net/http"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"
)

//go:embed sims.gz
var simsGz []byte

type simBuild struct {
	Class                    string
	Race                     int
	Unit                     float64
	Slots                    map[string][]int
	Hands                    map[string]map[string][]int
	Player, Party, Raid, Req []byte
}

type simData struct {
	Sim      string
	Builds   map[string]simBuild
	Items    map[string]string
	Enchants []byte
}

func loadSims() (*simData, error) {
	z, err := gzip.NewReader(bytes.NewReader(simsGz))
	if err != nil {
		return nil, err
	}
	d := &simData{}
	return d, json.NewDecoder(z).Decode(d)
}

// ---------------------------------------------------------------- the addon's saved file

// luaValue reads what the game writes: tables, strings, numbers, true and false.
type luaReader struct {
	s string
	i int
}

var errLua = errors.New("Plik z ustawieniami addonu jest niepełny")

func (r *luaReader) space() {
	for r.i < len(r.s) {
		if strings.HasPrefix(r.s[r.i:], "--") {
			n := strings.IndexByte(r.s[r.i:], '\n')
			if n < 0 {
				n = len(r.s) - r.i
			}
			r.i += n
		} else if strings.IndexByte(" \t\r\n,;", r.s[r.i]) >= 0 {
			r.i++
		} else {
			return
		}
	}
}

func (r *luaReader) value(deep int) (any, error) {
	r.space()
	if r.i >= len(r.s) || deep > 60 {
		return nil, errLua
	}
	switch c := r.s[r.i]; c {
	case '{':
		r.i++
		t, n := map[string]any{}, 0
		for {
			r.space()
			if r.i >= len(r.s) {
				return nil, errLua
			}
			if r.s[r.i] == '}' {
				r.i++
				return t, nil
			}
			key := ""
			if r.s[r.i] == '[' {
				r.i++
				k, err := r.value(deep + 1)
				if err != nil {
					return nil, err
				}
				r.space()
				if !strings.HasPrefix(r.s[r.i:], "]") {
					return nil, errLua
				}
				r.i++
				r.space()
				if !strings.HasPrefix(r.s[r.i:], "=") {
					return nil, errLua
				}
				r.i++
				key = fmt.Sprint(k)
			} else {
				n++
				key = strconv.Itoa(n)
			}
			v, err := r.value(deep + 1)
			if err != nil {
				return nil, err
			}
			t[key] = v
		}
	case '"':
		var b strings.Builder
		for r.i++; r.i < len(r.s); r.i++ {
			switch r.s[r.i] {
			case '"':
				r.i++
				return b.String(), nil
			case '\\':
				r.i++
				if r.i < len(r.s) {
					if r.s[r.i] == 'n' {
						b.WriteByte('\n')
					} else {
						b.WriteByte(r.s[r.i])
					}
				}
			default:
				b.WriteByte(r.s[r.i])
			}
		}
		return nil, errLua
	}
	from := r.i
	for r.i < len(r.s) && strings.IndexByte(" \t\r\n,;]}", r.s[r.i]) < 0 {
		r.i++
	}
	switch w := r.s[from:r.i]; w {
	case "true":
		return true, nil
	case "false":
		return false, nil
	case "nil":
		return nil, nil
	default:
		f, err := strconv.ParseFloat(w, 64)
		if err != nil {
			return nil, errLua
		}
		return f, nil
	}
}

type wornItem struct {
	ID, Ench int
	Stats    map[string]any // only for things with "of the ...", which the simulator does not know
}

type simChar struct {
	Key, Name, Class, Race, Build string
	Level                         int
	Worn                          map[int]wornItem
	Sign                          string // what is worn, to see that it has changed
}

func num(v any) int { f, _ := v.(float64); return int(f) }

var linkRe = regexp.MustCompile(`item:(\d+(?::[^|]*)?)`)

// readChars gives every character of the addon's saved file.
func readChars(file string) ([]simChar, error) {
	i := strings.Index(file, "BukLasuShoppingDB")
	if i < 0 {
		return nil, errLua
	}
	eq := strings.IndexByte(file[i:], '=')
	if eq < 0 {
		return nil, errLua
	}
	v, err := (&luaReader{s: file, i: i + eq + 1}).value(0)
	if err != nil {
		return nil, err
	}
	db, _ := v.(map[string]any)
	chars, _ := db["chars"].(map[string]any)
	var out []simChar
	for key, v := range chars {
		m, _ := v.(map[string]any)
		c := simChar{Key: key, Level: num(m["level"]), Worn: map[int]wornItem{}}
		c.Name, _ = m["name"].(string)
		c.Class, _ = m["class"].(string)
		c.Race, _ = m["race"].(string)
		c.Build, _ = m["build"].(string)
		worn, _ := m["worn"].(map[string]any)
		var sign []string
		for s, v := range worn {
			slot, _ := strconv.Atoi(s)
			w, _ := v.(map[string]any)
			it := wornItem{ID: num(w["id"]), Ench: num(w["ench"])}
			link, _ := w["link"].(string)
			if l := linkRe.FindStringSubmatch(link); l != nil {
				p := strings.Split(l[1], ":") // id, enchant, 4 gems, suffix, unique, level, spec, mask, context, bonuses
				if len(p) > 12 && p[12] != "" && p[12] != "0" || len(p) > 6 && p[6] != "" && p[6] != "0" {
					it.Stats, _ = w["stats"].(map[string]any)
				}
			}
			if it.ID > 0 {
				c.Worn[slot] = it
				sign = append(sign, fmt.Sprintf("%02d.%d.%d", slot, it.ID, it.Ench))
			}
		}
		sort.Strings(sign)
		c.Sign = strings.Join(sign, " ")
		out = append(out, c)
	}
	sort.Slice(out, func(i, j int) bool { return out[i].Key < out[j].Key })
	return out, nil
}

// ---------------------------------------------------------------- messages of the simulator

func field(n int, b []byte) []byte {
	out := binary.AppendUvarint(nil, uint64(n)<<3|2)
	out = binary.AppendUvarint(out, uint64(len(b)))
	return append(out, b...)
}

func number(n int, v int) []byte {
	return binary.AppendUvarint(binary.AppendUvarint(nil, uint64(n)<<3), uint64(v))
}

func double(n int, v float64) []byte {
	return binary.LittleEndian.AppendUint64(binary.AppendUvarint(nil, uint64(n)<<3|1), math.Float64bits(v))
}

// find gives the last field n of a message: the bytes of a text or message, or the 8 of a double.
func find(b []byte, n int) []byte {
	var out []byte
	for len(b) > 0 {
		tag, k := binary.Uvarint(b)
		if k <= 0 {
			return nil
		}
		b = b[k:]
		size := 0
		switch tag & 7 {
		case 0:
			_, size = binary.Uvarint(b)
		case 1:
			size = 8
		case 5:
			size = 4
		case 2:
			l, k := binary.Uvarint(b)
			if k <= 0 || l > uint64(len(b)-k) {
				return nil
			}
			b, size = b[k:], int(l)
		default:
			return nil
		}
		if size <= 0 && tag&7 != 2 || size > len(b) {
			return nil
		}
		if int(tag>>3) == n {
			out = b[:size:size]
			if out == nil {
				out = []byte{}
			}
		}
		b = b[size:]
	}
	return out
}

// ---------------------------------------------------------------- the counting

// Where the simulator keeps what is worn: place in the game -> place in its list.
var simPlace = map[int]int{1: 0, 2: 1, 3: 2, 15: 3, 5: 4, 9: 5, 10: 6, 6: 7, 7: 8, 8: 9, 11: 10, 12: 11, 13: 12, 14: 13, 16: 14, 17: 15, 18: 16}
var slotPlace = map[string]int{"s1": 0, "s2": 1, "s3": 2, "s16": 3, "s5": 4, "s9": 5, "s10": 6, "s6": 7, "s7": 8, "s8": 9, "s11": 10, "s12": 12, "ranged": 16}
var simRace = map[string]int{"BloodElf": 1, "Dwarf": 2, "Gnome": 3, "Human": 4, "NightElf": 5, "Orc": 6, "Tauren": 7, "Troll": 8, "Scourge": 9, "SkyborneAlliance": 10, "SkyborneHorde": 11}
var simStat = map[string][]int{"str": {0}, "agi": {1}, "sta": {2}, "int": {3}, "sp": {4, 5}, "heal": {4}, "arcane": {6}, "fire": {7}, "frost": {8}, "holy": {9}, "nature": {10}, "shadow": {11}, "spi": {13}, "ap": {14}, "rap": {15}, "mp5": {31}}

type gearSpot struct {
	id, ench int
	stats    map[string]any
}
type gearSet [17]gearSpot

type simmer struct {
	data   *simData
	addr   string
	target float64
	stop   func() bool
	step   func(done, all int)
	done   int
	all    int
	client http.Client
}

var errStopped = errors.New("stopped")

func (s *simmer) dps(b simBuild, race int, g gearSet) (float64, error) {
	if s.stop != nil && s.stop() {
		return 0, errStopped
	}
	var gear, db []byte
	bonus, any := make([]float64, 40), false
	for _, x := range g {
		var it []byte
		raw := s.data.Items[strconv.Itoa(x.id)]
		if x.id > 0 && raw != "" {
			it = number(1, x.id)
			b, err := base64.StdEncoding.DecodeString(raw)
			if err != nil {
				return 0, err
			}
			db = append(db, field(1, b)...)
		}
		if x.ench > 0 && it != nil {
			it = append(it, number(3, x.ench)...)
		}
		gear = append(gear, field(1, it)...)
		for k, v := range x.stats {
			f, _ := v.(float64)
			for _, i := range simStat[k] {
				bonus[i] += f
				any = true
			}
		}
	}
	db = append(db, s.data.Enchants...)
	p := append([]byte{}, b.Player...)
	p = append(p, number(1, race)...)
	p = append(p, field(3, gear)...)
	p = append(p, field(50, db)...)
	if any {
		var st []byte
		for _, f := range bonus {
			st = binary.LittleEndian.AppendUint64(st, math.Float64bits(f))
		}
		p = append(p, field(4, nil)...)
		p = append(p, field(5, append(field(1, st), number(3, 5)...))...)
	}
	party := append(field(1, p), b.Party...)
	raid := append(field(1, party), b.Raid...)
	req := append(field(1, raid), b.Req...)
	req = append(req, field(3, field(10, append(double(1, s.target), number(3, 100)...)))...)
	res, err := s.client.Post("http://"+s.addr+"/raidSim", "application/x-protobuf", bytes.NewReader(req))
	if err != nil {
		return 0, err
	}
	defer res.Body.Close()
	out, err := io.ReadAll(res.Body)
	if err != nil {
		return 0, err
	}
	if e := find(out, 5); len(e) > 0 {
		return 0, fmt.Errorf("simulator: %.200s", find(e, 2))
	}
	v := find(find(find(out, 1), 1), 1)
	if res.StatusCode != 200 || len(v) != 8 {
		return 0, fmt.Errorf("simulator answered %d", res.StatusCode)
	}
	s.done++
	if s.step != nil {
		s.step(s.done, s.all)
	}
	return math.Float64frombits(binary.LittleEndian.Uint64(v)), nil
}

// One build of one character; differences of damage a second against what is worn.
type ownBuild struct {
	Base, Unit float64
	Style      string
	Slots      map[string]map[int]float64
	Hands      map[string]map[string]map[int]float64
	Pair       map[string]float64
}

func (d *simData) two(id int) bool {
	b, _ := base64.StdEncoding.DecodeString(d.Items[strconv.Itoa(id)])
	return kind(b, 6) == 4
}

// kind reads a small number of a message, such as the kind of a weapon.
func kind(b []byte, n int) int {
	for len(b) > 0 {
		tag, k := binary.Uvarint(b)
		if k <= 0 {
			break
		}
		b = b[k:]
		v, k := binary.Uvarint(b)
		switch tag & 7 {
		case 0:
			if int(tag>>3) == n {
				return int(v)
			}
		case 1:
			k = 8
		case 5:
			k = 4
		case 2:
			k += int(v)
		default:
			return 0
		}
		if k <= 0 || k > len(b) {
			break
		}
		b = b[k:]
	}
	return 0
}

func heldStyle(d *simData, g gearSet) string {
	switch {
	case g[14].id == 0:
		return ""
	case d.two(g[14].id):
		return "2h"
	case g[15].id == 0:
		return "off"
	}
	b, _ := base64.StdEncoding.DecodeString(d.Items[strconv.Itoa(g[15].id)])
	switch kind(b, 5) {
	case 7:
		return "shield"
	case 5:
		return "off"
	}
	return "dual"
}

func (b simBuild) count() int {
	n := 8
	for _, l := range b.Slots {
		n += len(l)
	}
	for _, h := range b.Hands {
		for _, l := range h {
			n += len(l) + 1
		}
	}
	return n
}

func (s *simmer) build(b simBuild, c simChar) (*ownBuild, error) {
	var g gearSet
	for slot, w := range c.Worn {
		if i, ok := simPlace[slot]; ok {
			g[i] = gearSpot{w.ID, w.Ench, w.Stats}
		}
	}
	race := b.Race
	if r, ok := simRace[c.Race]; ok {
		race = r
	}
	o := &ownBuild{Unit: b.Unit, Slots: map[string]map[int]float64{}, Hands: map[string]map[string]map[int]float64{}, Pair: map[string]float64{}}
	run := func(g gearSet) (float64, error) { return s.dps(b, race, g) }
	base, err := run(g)
	if err != nil {
		return nil, err
	}
	o.Base = base
	round := func(f float64) float64 { return math.Round(f*10) / 10 }
	// Every place on its own, always without an enchant there, so that only the items are told apart.
	for _, k := range sortedKeys(b.Slots) {
		at, twin := slotPlace[k], -1
		if k == "s11" || k == "s12" {
			twin = at + 1
		}
		plain, m := g, map[int]float64{}
		plain[at].ench = 0
		now := base
		if g[at].ench > 0 {
			if now, err = run(plain); err != nil {
				return nil, err
			}
		}
		zero := now // what a value of 0 stands for
		if twin >= 0 {
			// Two of a kind: both are told against that place left empty, so that they share one measure.
			empty := g
			empty[at] = gearSpot{}
			if g[at].id > 0 {
				if zero, err = run(empty); err != nil {
					return nil, err
				}
			}
			if g[twin].id > 0 {
				empty = g
				empty[twin] = gearSpot{}
				rest, err := run(empty)
				if err != nil {
					return nil, err
				}
				m[g[twin].id] = round(base - rest)
			}
		}
		if g[at].id > 0 {
			m[g[at].id] = round(now - zero)
		}
		for _, id := range b.Slots[k] {
			if _, ok := m[id]; ok {
				continue
			}
			try := g
			try[at] = gearSpot{id: id}
			v, err := run(try)
			if err != nil {
				return nil, err
			}
			m[id] = round(v - zero)
		}
		o.Slots[k] = m
	}
	// The weapons: both hands without enchants, and every way to hold them with its best other hand.
	bare := g
	bare[14].ench, bare[15].ench = 0, 0
	zero := base
	if g[14].ench > 0 || g[15].ench > 0 {
		if zero, err = run(bare); err != nil {
			return nil, err
		}
	}
	held := heldStyle(s.data, g)
	o.Style = held
	for _, h := range sortedKeys(b.Hands) {
		lists, out := b.Hands[h], map[string]map[int]float64{}
		try := func(at int, ids []int, with gearSet) (map[int]float64, int, error) {
			m, best := map[int]float64{}, 0
			for _, id := range ids {
				if at >= 14 && id == with[29-at].id {
					continue
				}
				x := with
				x[at] = gearSpot{id: id}
				v, err := run(x)
				if err != nil {
					return nil, 0, err
				}
				m[id] = round(v - zero)
				if best == 0 || m[id] > m[best] {
					best = id
				}
			}
			return m, best, nil
		}
		switch {
		case h == "2h":
			x := bare
			x[15] = gearSpot{}
			if out["2h"], _, err = try(14, lists["2h"], x); err != nil {
				return nil, err
			}
			if held == h {
				out["2h"][g[14].id] = 0
			}
		case h == held:
			if out["main"], _, err = try(14, lists["main"], bare); err != nil {
				return nil, err
			}
			if out["off"], _, err = try(15, lists["off"], bare); err != nil {
				return nil, err
			}
			out["main"][g[14].id] = 0
			if g[15].id > 0 {
				out["off"][g[15].id] = 0
			}
		default:
			if len(lists["main"]) == 0 || len(lists["off"]) == 0 {
				continue
			}
			x := bare
			x[15] = gearSpot{id: lists["off"][0]}
			var mh, oh int
			if out["main"], mh, err = try(14, lists["main"], x); err != nil {
				return nil, err
			}
			x[14] = gearSpot{id: mh}
			if out["off"], oh, err = try(15, lists["off"], x); err != nil {
				return nil, err
			}
			if oh != lists["off"][0] {
				x[15] = gearSpot{id: oh}
				if out["main"], mh, err = try(14, lists["main"], x); err != nil {
					return nil, err
				}
			}
			o.Pair[h] = out["main"][mh]
		}
		o.Hands[h] = out
	}
	return o, nil
}

func sortedKeys[T any](m map[string]T) []string {
	var out []string
	for k := range m {
		out = append(out, k)
	}
	sort.Strings(out)
	return out
}

// ---------------------------------------------------------------- for the addon

type ownChar struct {
	Key, Name, Sign string
	Sim             string
	At              time.Time
	Builds          map[string]*ownBuild
}

func pairs(m map[int]float64) string {
	ids := make([]int, 0, len(m))
	for id := range m {
		ids = append(ids, id)
	}
	sort.Slice(ids, func(i, j int) bool {
		if m[ids[i]] != m[ids[j]] {
			return m[ids[i]] > m[ids[j]]
		}
		return ids[i] < ids[j]
	})
	var out []string
	for _, id := range ids {
		out = append(out, fmt.Sprintf("%d:%s", id, strconv.FormatFloat(m[id], 'f', -1, 64)))
	}
	return strings.Join(out, ",")
}

// ownLua writes the results the way the addon reads them.
func ownLua(chars []ownChar) string {
	var b strings.Builder
	b.WriteString("-- What every item would bring to the gear you wear, counted by the BukLasu Addons launcher on your computer.\nlocal _, ns = ...\nns.OWN = {\n")
	for _, c := range chars {
		fmt.Fprintf(&b, "\t[%q] = { at = %q, sign = %q, builds = {\n", c.Key, c.At.Format("02.01 15:04"), c.Sign)
		for _, id := range sortedKeys(c.Builds) {
			o := c.Builds[id]
			fmt.Fprintf(&b, "\t\t[%q] = { base = %.1f, unit = %g, style = %q,\n", id, o.Base, o.Unit, o.Style)
			for _, k := range sortedKeys(o.Slots) {
				fmt.Fprintf(&b, "\t\t\t[%q] = %q,\n", k, pairs(o.Slots[k]))
			}
			alt := ""
			for _, h := range sortedKeys(o.Hands) {
				line := ""
				for _, k := range sortedKeys(o.Hands[h]) {
					if h == o.Style {
						fmt.Fprintf(&b, "\t\t\t[%q] = %q,\n", k, pairs(o.Hands[h][k]))
					} else {
						line += fmt.Sprintf(", [%q] = %q", k, pairs(o.Hands[h][k]))
					}
				}
				if line != "" {
					alt += fmt.Sprintf("\t\t\t\t[%q] = { pair = %g%s },\n", h, o.Pair[h], line)
				}
			}
			if alt != "" {
				b.WriteString("\t\t\talt = {\n" + alt + "\t\t\t},\n")
			}
			b.WriteString("\t\t},\n")
		}
		b.WriteString("\t} },\n")
	}
	b.WriteString("}\n")
	return b.String()
}
