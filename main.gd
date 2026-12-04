extends Node2D

const W := 480
const H := 270
const GY := 196
const MIX := 22050

var F: Font
var CLS := {
	"knight": {"n": "Воин", "hp": 60, "atk": 6, "sk": "Удар щитом", "c0": "#9aa7b8", "c1": "#d94b4b"},
	"rogue": {"n": "Плут", "hp": 40, "atk": 9, "sk": "Серия", "c0": "#3b3b55", "c1": "#7fd35a"},
	"mage": {"n": "Маг", "hp": 32, "atk": 13, "sk": "Огн. шар", "c0": "#6b4bd6", "c1": "#f4d23c"},
	"healer": {"n": "Жрец", "hp": 38, "atk": 4, "sk": "Исцеление", "c0": "#f2f2f2", "c1": "#46b8e8"},
}
var LOC := [
	{"n": "Пивной погреб", "bg": ["#2b2040", "#2f2346"], "fl": ["#3a2a52", "#52407a"], "tc": "#ff9a2e", "e": ["#5fcf5a", "#4a3a6a", "#e8e4d8"], "b": "Бочковой Огр"},
	{"n": "Грибная пещера", "bg": ["#1f2a2e", "#243236"], "fl": ["#2c4a3a", "#3f6b52"], "tc": "#c86bff", "e": ["#c86bff", "#6a3a7a", "#e8d0f0"], "b": "Король Спор"},
	{"n": "Ледяные шахты", "bg": ["#1c2a44", "#223455"], "fl": ["#34527a", "#6f9bd1"], "tc": "#8fe8ff", "e": ["#7fd8ff", "#3a5a9a", "#f0f8ff"], "b": "Ледяной Голем"},
	{"n": "Вулкан", "bg": ["#3a1a1a", "#441f1f"], "fl": ["#5a2a1a", "#a8461c"], "tc": "#ff5a1e", "e": ["#ff7a3c", "#5a2a2a", "#d8b8a0"], "b": "Лавовый Дракон"},
	{"n": "Логово воров", "bg": ["#2a1a14", "#33211a"], "fl": ["#4a3020", "#7a5232"], "tc": "#ffd23c", "e": ["#6fcf4a", "#fff2b0", "#3a2a5a"], "b": "Хмельной Рыцарь", "fb": "Король Воров"},
]
var WN := ["Меч", "Кинжал", "Посох", "Булава", "Топор"]
var AN := ["Куртка", "Кираса", "Мантия", "Щит", "Шлем"]
var RN := ["Ржавый", "Крепкий", "Редкий", "Эпический"]
var RC := ["#cfcfcf", "#5fcf5a", "#6fb0ff", "#c86bff"]
var M := {
	"t": {"n": [262, 330, 392, 330, 294, 392, 440, 392, 349, 440, 523, 440, 392, 330, 294, 262], "w": "square", "ms": 260, "v": 0.02, "d": 0.2},
	"d0": {"n": [220, 262, 330, 262, 196, 247, 294, 247], "w": "tri", "ms": 230, "v": 0.03, "d": 0.18},
	"d1": {"n": [330, 392, 494, 392, 440, 370, 330, 294, 330, 392, 523, 392], "w": "tri", "ms": 190, "v": 0.03, "d": 0.16},
	"d2": {"n": [523, 659, 784, 659, 587, 698, 880, 698], "w": "sine", "ms": 330, "v": 0.04, "d": 0.3},
	"d3": {"n": [110, 110, 165, 110, 131, 131, 196, 147], "w": "saw", "ms": 170, "v": 0.02, "d": 0.15},
	"b0": {"n": [98, 98, 147, 98, 110, 110, 165, 110, 98, 98, 147, 98, 131, 123, 110, 98], "l": [49, 49, 55, 49], "w": "square", "ms": 150, "v": 0.03, "d": 0.12},
	"b1": {"n": [392, 415, 392, 330, 349, 370, 349, 294, 330, 349, 330, 262, 294, 311, 294, 247], "l": [98, 110, 98, 87], "w": "tri", "ms": 140, "v": 0.04, "d": 0.12},
	"b2": {"n": [523, 659, 622, 523, 587, 740, 698, 587, 523, 659, 622, 494, 466, 587, 554, 466], "l": [65, 65, 73, 62], "w": "sine", "ms": 210, "v": 0.045, "d": 0.2},
	"b3": {"n": [220, 262, 330, 440, 392, 330, 262, 220, 208, 247, 311, 415, 370, 311, 247, 208], "l": [55, 55, 65, 73], "w": "saw", "ms": 110, "v": 0.022, "d": 0.09},
	"d4": {"n": [196, 233, 196, 262, 247, 196, 233, 175], "l": [98, 98, 87, 98], "w": "square", "ms": 200, "v": 0.025, "d": 0.06},
	"b4": {"n": [262, 330, 392, 330, 262, 349, 440, 349, 294, 370, 440, 370, 330, 392, 523, 392], "l": [65, 87, 73, 98], "w": "tri", "ms": 150, "v": 0.04, "d": 0.14},
	"b5": {"n": [165, 196, 247, 330, 247, 196, 165, 147, 175, 208, 262, 349, 262, 208, 175, 156], "l": [41, 41, 46, 49], "w": "saw", "ms": 100, "v": 0.026, "d": 0.09},
}

var S := {}
var D := {}
var view := "menu"
var opt_from := "menu"
var O := {"vol": 1.0, "mus": 1.0, "sfx": 1.0, "q": 2, "full": false}
var T := 0.0
var TI := 0.0
var OY := 0.0
var FT := []
var BUB := []
var btns := []
var sliders := []
var scroll := 0.0
var max_scroll := 0.0
var pressing := false
var dragging := false
var press_pos := Vector2.ZERO
var drag_scroll := 0.0
var active_slider := ""
var mute := false
var mode := ""
var mt := 0.0
var mi := 0
var players: Array = []
var cache := {}
var vig: GradientTexture2D
var story_key := ""
var story_i := 0
var story_t := 0.0
var story_ret := "town"
var story_pending := ""
var STORY := {
	"intro": [
		{"s": 0, "t": "Таверна «Шипучий Бочонок» гордилась лучшим пивом во всём королевстве. Каждый вечер здесь было не протолкнуться."},
		{"s": 1, "t": "Но прошлой ночью воры пробрались в погреб. Они утащили все бочки и скрылись в подземелье под таверной."},
		{"s": 2, "t": "Утром хозяин нашёл лишь пустые бочки и лужи пены. Без пива таверне конец."},
		{"s": 3, "t": "Следы ведут вниз: через погреб, грибные пещеры, ледяные шахты и вулкан, к самому логову воров."},
		{"s": 4, "t": "Наймите отряд, спуститесь в подземелье и верните каждую каплю пива!"},
	],
	"ending": [
		{"s": 5, "t": "Король Воров повержен! Его логово завалено бочками, и все они полны до краёв."},
		{"s": 6, "t": "Пиво возвращается в таверну. Завтра здесь снова будет не протолкнуться."},
		{"s": 6, "t": "Но подземелье глубоко, и в нём хватит приключений. Спускайтесь дальше!"},
	],
}

func _ready() -> void:
	var sf := SystemFont.new()
	sf.font_names = PackedStringArray(["Segoe UI", "Arial", "Roboto", "Noto Sans", "DejaVu Sans", "sans-serif"])
	sf.font_weight = 700
	F = sf
	if ResourceLoader.exists("res://font.ttf"):
		F = load("res://font.ttf")
	for i in 14:
		var p := AudioStreamPlayer.new()
		add_child(p)
		players.append(p)
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.45, 1.0])
	g.colors = PackedColorArray([Color(0, 0, 0, 0), Color(0, 0, 0, 0.6)])
	vig = GradientTexture2D.new()
	vig.gradient = g
	vig.fill = GradientTexture2D.FILL_RADIAL
	vig.fill_from = Vector2(0.5, 0.5)
	vig.fill_to = Vector2(1.0, 0.5)
	vig.width = 128
	vig.height = 72
	load_opts()
	import_save()
	if has_save():
		load_game()
	else:
		new_state()
	apply_opts()
	show_menu()

# ---------------------------------------------------------------- helpers
func K(s: String) -> Color:
	return Color(s)

func R(x: float, y: float, w: float, h: float, c: Color) -> void:
	draw_rect(Rect2(roundf(x), roundf(y + OY), w, h), c)

func txt(s: String, x: float, y: float, col: Color, size: int = 8, center: bool = false) -> void:
	if center:
		draw_string(F, Vector2(x - 200.0, y + OY), s, HORIZONTAL_ALIGNMENT_CENTER, 400.0, size, col)
	else:
		draw_string(F, Vector2(x, y + OY), s, HORIZONTAL_ALIGNMENT_LEFT, -1.0, size, col)

func btn(r: Rect2, label: String, id: String, a: int = 0, en: bool = true, col: String = "#ffb347", fs: int = 8) -> void:
	if r.end.y < 0.0 or r.position.y > H:
		return
	var c := K(col)
	if not en:
		c = c.darkened(0.6)
	draw_rect(r.grow(1.0), K("#fff4d6") if en else K("#555555"))
	draw_rect(r, c)
	draw_string(F, Vector2(r.position.x, r.position.y + r.size.y * 0.5 + fs * 0.36), label, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, fs, K("#1c1428"))
	if en:
		btns.append({"r": r, "id": id, "a": a})

func panel(y: float, h: float) -> void:
	draw_rect(Rect2(6, y, 468, h), K("#2b2040"))
	draw_rect(Rect2(6, y, 468, h), K("#52407a"), false, 1.0)

func head(y: float, s: String) -> float:
	txt(s, 8, y + 10, K("#8fe35a"), 10)
	return y + 16.0

func note(y: float, s: String) -> float:
	var sz := F.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, 456.0, 8)
	var h := sz.y + 8.0
	panel(y, h)
	draw_multiline_string(F, Vector2(12, y + 11), s, HORIZONTAL_ALIGNMENT_LEFT, 456.0, 8, -1, K("#fff4d6"))
	return y + h + 4.0

func itext(t: Dictionary) -> String:
	return "%s %s" % [t.n, ("+%d атк" % int(t.p)) if t.s == "w" else ("+%d HP" % (int(t.p) * 4))]

func li(f: int) -> int:
	return floori((f - 1) / 20.0) % 5

func big(t: int) -> bool:
	return t == 3 or t >= 7

func hpf(el: int) -> float:
	return 20.0 * pow(1.1, mini(el, 80) - 1) * pow(1.07, maxi(0, el - 80))

func atkf(el: int) -> float:
	return 4.0 * pow(1.06, mini(el, 80) - 1) * pow(1.04, maxi(0, el - 80))

func boss_name() -> String:
	if D.loc == 4 and D.room == 100:
		return str(LOC[4].fb)
	return str(LOC[D.loc].b)

func item_kind(t: Dictionary) -> int:
	if t.has("k"):
		return int(t.k)
	var pool: Array = WN if t.s == "w" else AN
	for i in pool.size():
		if str(t.n).ends_with(str(pool[i])):
			return i
	return 0

func hx(i: int) -> float:
	return 150.0 - i * 38.0

# ---------------------------------------------------------------- audio
func _make(f: float, d: float, wave: String, slide: float) -> AudioStreamWAV:
	var key := "%d_%s_%s_%s" % [int(f), str(snappedf(d, 0.01)), wave, str(snappedf(slide, 0.01))]
	if cache.has(key):
		return cache[key]
	var n := int(MIX * d)
	var data := PackedByteArray()
	data.resize(n * 2)
	var ph := 0.0
	for i in n:
		var p := float(i) / n
		ph += f * pow(slide, p) / MIX
		var ph1 := fmod(ph, 1.0)
		var s := 0.0
		match wave:
			"square":
				s = 1.0 if ph1 < 0.5 else -1.0
			"saw":
				s = 2.0 * ph1 - 1.0
			"tri":
				s = 4.0 * absf(ph1 - 0.5) - 1.0
			"sine":
				s = sin(TAU * ph)
			_:
				s = randf() * 2.0 - 1.0
		var env := pow(1.0 - p, 2.0)
		data.encode_s16(i * 2, int(clampf(s * env * 0.9, -1.0, 1.0) * 32767.0))
	var st := AudioStreamWAV.new()
	st.format = AudioStreamWAV.FORMAT_16_BITS
	st.mix_rate = MIX
	st.stereo = false
	st.data = data
	cache[key] = st
	return st

func tone(f: float, d: float, wave: String = "square", v: float = 0.06, slide: float = 1.0, ch: float = -1.0) -> void:
	if mute:
		return
	var vol: float = v * float(O.vol) * (float(O.sfx) if ch < 0.0 else ch)
	if vol < 0.0002:
		return
	for pl in players:
		if not pl.playing:
			pl.stream = _make(f, d, wave, slide)
			pl.volume_db = linear_to_db(vol * 1.5)
			pl.play()
			return

func seq(arr: Array, d: float, wave: String) -> void:
	for i in arr.size():
		var f: float = arr[i]
		get_tree().create_timer(i * d * 0.8).timeout.connect(func(): tone(f, d, wave, 0.06))

func sfx(n: String) -> void:
	match n:
		"hit": tone(220, 0.08, "square", 0.06, 0.5)
		"crit": tone(520, 0.14, "saw", 0.08, 0.4)
		"hurt": tone(140, 0.12, "saw", 0.07, 0.5)
		"coin": seq([880, 1320], 0.08, "square")
		"fizz":
			tone(0, 0.6, "noise", 0.12)
			tone(900, 0.3, "sine", 0.04, 1.8)
		"die": tone(260, 0.5, "tri", 0.09, 0.25)
		"boss": tone(90, 0.7, "saw", 0.1, 0.6)
		"click": tone(600, 0.05)
		"skill": tone(300, 0.25, "square", 0.07, 3.0)
		"heal": seq([660, 990], 0.1, "sine")
		"loot": seq([660, 880, 1100], 0.07, "tri")
		"equip":
			tone(180, 0.06, "square", 0.08, 0.5)
			get_tree().create_timer(0.06).timeout.connect(func(): tone(420, 0.08, "square", 0.06))
		"sell": seq([600, 420], 0.08, "square")
		"up": seq([392, 494, 587, 784], 0.09, "tri")
		"win": seq([392, 523, 659, 784, 1047], 0.12, "square")
		"bad": tone(110, 0.2, "square", 0.06)

func music(m: String) -> void:
	if m == mode:
		return
	mode = m
	mt = 0.0

func music_tick() -> void:
	var x: Dictionary = M[mode]
	var i := mi
	mi += 1
	var n: Array = x.n
	tone(float(n[i % n.size()]), float(x.d), str(x.w), float(x.v), 1.0, float(O.mus))
	if x.has("l") and i % 4 == 0:
		var l: Array = x.l
		tone(float(l[(i / 4) % l.size()]), float(x.d) * 3.0, "saw", float(x.v) * 1.2, 1.0, float(O.mus))

# ---------------------------------------------------------------- save / options
func load_opts() -> void:
	var f := FileAccess.open("user://opts.json", FileAccess.READ)
	if f:
		var d = JSON.parse_string(f.get_as_text())
		if typeof(d) == TYPE_DICTIONARY:
			for k in ["vol", "mus", "sfx"]:
				O[k] = float(d.get(k, 1.0))
			O.q = int(d.get("q", 2))
			O.full = bool(d.get("full", false))

func save_opts() -> void:
	var f := FileAccess.open("user://opts.json", FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(O))

func apply_opts() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if O.full else DisplayServer.WINDOW_MODE_WINDOWED)

func has_save() -> bool:
	return FileAccess.file_exists("user://save.json")

func import_save() -> void:
	if not FileAccess.file_exists("user://import.json"):
		return
	var f := FileAccess.open("user://import.json", FileAccess.READ)
	var d = JSON.parse_string(f.get_as_text())
	f = null
	if typeof(d) == TYPE_DICTIONARY:
		var o := FileAccess.open("user://save.json", FileAccess.WRITE)
		o.store_string(JSON.stringify(d))
	DirAccess.remove_absolute(ProjectSettings.globalize_path("user://import.json"))

func save_game() -> void:
	var f := FileAccess.open("user://save.json", FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify({"gold": S.gold, "soda": S.soda, "best": S.best, "auto": S.auto, "cls": S.cls, "heroes": S.heroes, "inv": S.inv, "shop": S.shop, "won": S.get("won", false)}))

func fix_item(it: Dictionary) -> void:
	it.p = int(it.p)
	it.r = int(it.r)
	it.v = int(it.v)
	it.k = item_kind(it)

func mkhero(c: String, lv: int) -> Dictionary:
	var h := {"c": c, "lv": lv, "hp": 1, "w": null, "a": null, "cd": 0.0, "at": 0.0, "lg": 0.0, "fl": 0.0, "sk": randi() % 4}
	h.hp = mh(h)
	return h

func new_state() -> void:
	S = {"gold": 120, "soda": 3, "best": 1, "auto": true, "cls": {"knight": 1, "rogue": 1, "mage": 1, "healer": 1}, "heroes": [], "inv": [], "shop": [], "msg": "", "offers": [], "won": false}
	S.heroes.append(mkhero("knight", 1))
	stock()
	offers()

func load_game() -> void:
	var f := FileAccess.open("user://save.json", FileAccess.READ)
	var d = null
	if f:
		d = JSON.parse_string(f.get_as_text())
	if typeof(d) != TYPE_DICTIONARY:
		new_state()
		return
	S = d
	S.gold = int(S.get("gold", 120))
	S.soda = int(S.get("soda", 3))
	S.best = int(S.get("best", 1))
	S.auto = bool(S.get("auto", true))
	S.won = bool(S.get("won", false))
	if not S.has("cls"):
		S.cls = {"knight": 1, "rogue": 1, "mage": 1, "healer": 1}
	for k in S.cls.keys():
		S.cls[k] = int(S.cls[k])
	if not S.has("heroes"):
		S.heroes = []
	if not S.has("inv"):
		S.inv = []
	for h in S.heroes:
		h.lv = int(h.lv)
		h.hp = int(h.hp)
		h.cd = 0.0
		h.at = 0.0
		h.lg = 0.0
		h.fl = 0.0
		if not h.has("sk"):
			h.sk = randi() % 4
		for key in ["w", "a"]:
			if h.get(key) != null:
				fix_item(h[key])
			else:
				h[key] = null
	for t in S.inv:
		fix_item(t)
	if not S.has("shop") or S.shop == null or S.shop.is_empty():
		S.shop = []
		stock()
	else:
		for t in S.shop:
			fix_item(t)
	S.msg = ""
	offers()

# ---------------------------------------------------------------- game rules
func mh(h: Dictionary) -> int:
	var base := roundi(float(CLS[h.c].hp) * (1.0 + 0.3 * (int(h.lv) - 1)))
	if h.a != null:
		base += int(h.a.p) * 4
	return base

func atk(h: Dictionary) -> float:
	var v: float = float(CLS[h.c].atk) * (1.0 + 0.28 * (int(h.lv) - 1))
	if h.w != null:
		v += float(h.w.p)
	return v

func uc(lv: int) -> int:
	return roundi(18.0 * pow(float(lv), 1.55))

func gen(lv: int) -> Dictionary:
	var s := "w" if randf() < 0.5 else "a"
	var q := randf()
	var r := 3 if q < 0.05 else (2 if q < 0.2 else (1 if q < 0.5 else 0))
	var mult: float = [1.0, 1.4, 1.9, 2.6][r]
	var p := maxi(1, roundi((1.5 + lv * 0.9) * mult * randf_range(0.9, 1.15)))
	var pool: Array = WN if s == "w" else AN
	var idx := randi() % pool.size()
	return {"n": str(RN[r]) + " " + str(pool[idx]), "s": s, "p": p, "r": r, "v": p * (14 if s == "w" else 10), "k": idx}

func stock() -> void:
	S.shop = []
	for i in 5:
		S.shop.append(gen(int(S.best) + 2))

func offers() -> void:
	S.offers = []
	for i in 3:
		S.offers.append(CLS.keys().pick_random())

func alive_idx() -> Array:
	var a := []
	for i in S.heroes.size():
		if S.heroes[i].hp > 0:
			a.append(i)
	return a

func front() -> Dictionary:
	for e in D.en:
		if e.hp > 0:
			return e
	return {}

func rc() -> int:
	var s := 0
	for h in S.heroes:
		var m := mh(h)
		if h.hp < m:
			s += ceili(4.0 * h.lv * (1.0 - float(h.hp) / m)) + (4 if h.hp == 0 else 0)
	return s

func hcost(k: String) -> int:
	if S.heroes.is_empty():
		return 0
	var base: int = [0, 50, 120, 250][S.heroes.size()]
	return base + (int(S.cls[k]) - 1) * 25

func hc() -> int:
	var m := 999999
	for k in S.offers:
		m = mini(m, hcost(k))
	return m

func setcl(k: String, l: int) -> void:
	S.cls[k] = l
	for h in S.heroes:
		if h.c == k:
			var o := mh(h)
			h.lv = l
			if h.hp > 0:
				h.hp += mh(h) - o

func gs(g: Dictionary) -> String:
	var parts := PackedStringArray()
	for k in g.keys():
		parts.append("%s +%d" % [CLS[k].n, g[k]])
	return ", ".join(parts)

func grow(P: Array) -> Dictionary:
	if P.is_empty():
		for h in S.heroes:
			if not P.has(h.c):
				P.append(h.c)
	var rs: int = ceili(rc() * 1.3) + 5 + (hc() if S.heroes.size() < 4 else 0)
	var n := 0
	var sp := 0
	var g := {}
	while n < 300 and not P.is_empty():
		var k: String = P[0]
		for q in P:
			if uc(int(S.cls[q])) < uc(int(S.cls[k])):
				k = q
		var c := uc(int(S.cls[k]))
		if S.gold - c < rs:
			break
		S.gold -= c
		sp += c
		setcl(k, int(S.cls[k]) + 1)
		g[k] = int(g.get(k, 0)) + 1
		n += 1
	if n > 0:
		sfx("up")
	return {"n": n, "sp": sp, "g": g}

func perma(died: bool, fl: int) -> void:
	var P := []
	var dead := []
	for h in S.heroes:
		if not P.has(h.c):
			P.append(h.c)
		if h.hp <= 0:
			dead.append(h)
	var keep := []
	for h in S.heroes:
		if h.hp > 0:
			keep.append(h)
	for h in dead:
		if h.w != null:
			S.inv.append(h.w)
		if h.a != null:
			S.inv.append(h.a)
	S.heroes = keep
	S.msg = ("Отряд пал" if died else "Вы отступили") + " на этаже %d." % fl
	if not dead.is_empty():
		var names := PackedStringArray()
		for h in dead:
			names.append("%s ур.%d" % [CLS[h.c].n, h.lv])
		S.msg += " Погибли навсегда: " + ", ".join(names) + ". Наймите замену в таверне: класс сохранит уровень."
	if not S.auto or not (died or not dead.is_empty()):
		return
	var g := grow(P)
	if g.n > 0:
		S.msg += " Автопрокачка классов отряда: " + gs(g.g) + " (-%d золота)." % g.sp
	else:
		S.msg += " Автопрокачка: не хватило золота."
	if not S.heroes.is_empty():
		var r := rc()
		if S.gold >= r:
			S.gold -= r
			for h in S.heroes:
				h.hp = mh(h)
		else:
			for h in S.heroes:
				h.hp = maxi(h.hp, ceili(mh(h) * 0.4))
		S.msg += " Выжившие отдохнули."

func spawn() -> Array:
	var el: int = D.room
	var loc: int = D.loc
	var r := []
	if D.room % 5 == 0:
		var t := 3
		var mult := 4.5
		if loc == 4:
			t = 8 if D.room == 100 else 7
			mult = 11.0 if D.room == 100 else 5.0
		var hp := roundi(hpf(el) * mult)
		r.append({"t": t, "hp": float(hp), "m": float(hp), "a": atkf(el) * (2.2 if t == 8 else 1.75), "ct": 1.3 if t == 8 else 1.5, "cd": 1.5, "fl": 0.0, "lg": 0.0, "dn": false, "i": 0})
		return r
	var n := 1 + randi() % 3
	var hp2 := roundi(hpf(el))
	for i in n:
		var ty := randi() % 3
		if loc == 4:
			ty = 4 + randi() % 3
		r.append({"t": ty, "hp": float(hp2), "m": float(hp2), "a": atkf(el), "ct": 1.4, "cd": randf_range(0.6, 1.4), "fl": 0.0, "lg": 0.0, "dn": false, "i": i})
	return r

func ft(x: float, y: float, t: String, c: Color) -> void:
	FT.append({"x": x, "y": y, "t": t, "c": c, "l": 1.2})

func run(f: int) -> void:
	if S.heroes.is_empty():
		S.msg = "Сначала наймите героев в таверне."
		return
	if alive_idx().is_empty():
		return
	for h in S.heroes:
		h.cd = 0.0
		h.at = randf_range(0.3, 0.9)
		h.lg = 0.0
		h.fl = 0.0
	var l := li(f)
	D = {"loc": l, "room": f - 1, "st": "walk", "wt": 1.0, "sc": 0.0, "en": [], "t": 0.0, "wl": 0.0, "bn_t": 2.5, "bn_x": LOC[l].n, "ex": 0.0}
	S.msg = ""
	FT.clear()
	view = "dungeon"
	music("d%d" % l)
	save_game()

func end_run(died: bool) -> void:
	var fl: int = D.room
	D = {}
	FT.clear()
	stock()
	offers()
	perma(died, fl)
	save_game()
	view = "town"
	scroll = 0.0
	TI = 0.0
	music("t")

func dmg(e: Dictionary, d: int, cr: bool) -> void:
	e.hp -= d
	e.fl = 0.12
	ft(300.0 + e.i * 52, GY - 60, "%d%s" % [d, "!" if cr else ""], K("#ffd23c") if cr else Color.WHITE)
	sfx("crit" if cr else "hit")

func rogue_hit(h: Dictionary) -> void:
	if view == "dungeon" and not D.is_empty():
		var x := front()
		if not x.is_empty():
			dmg(x, roundi(atk(h) * 1.2), false)

func skill(i: int) -> void:
	if D.is_empty() or D.st != "fight" or i < 0 or i >= S.heroes.size():
		return
	var h = S.heroes[i]
	if h.hp <= 0 or h.cd > 0.0:
		return
	var e := front()
	if e.is_empty():
		return
	h.cd = 7.0
	h.lg = 0.25
	sfx("skill")
	match h.c:
		"knight":
			dmg(e, roundi(atk(h) * 3.0), true)
		"rogue":
			for k in 3:
				get_tree().create_timer(k * 0.13).timeout.connect(rogue_hit.bind(h))
		"mage":
			for x in D.en:
				if x.hp > 0:
					dmg(x, roundi(atk(h) * 1.8), true)
		_:
			for j in S.heroes.size():
				var x = S.heroes[j]
				if x.hp > 0:
					var a := ceili(mh(x) * 0.4)
					x.hp = mini(mh(x), x.hp + a)
					ft(hx(j), GY - 50, "+%d" % a, K("#5be37d"))
			sfx("heal")

func drink() -> void:
	if D.is_empty() or S.soda < 1:
		return
	S.soda -= 1
	for i in S.heroes.size():
		var h = S.heroes[i]
		var m := mh(h)
		if h.hp > 0:
			h.hp = mini(m, h.hp + ceili(m * 0.5))
		else:
			h.hp = ceili(m * 0.3)
		ft(hx(i), GY - 50, "ШШШ", K("#7fe8ff"))
	sfx("fizz")

func start_room() -> void:
	D.room += 1
	if D.room > S.best:
		S.best = D.room
	var l := li(D.room)
	if l != D.loc:
		D.loc = l
		D.bn_t = 3.0
		D.bn_x = LOC[l].n
		sfx("win")
		ft(240, GY - 120, "Новая локация!", K("#8fe35a"))
	var bs: bool = D.room % 5 == 0
	var mus := "d%d" % D.loc
	if bs:
		if D.loc == 4:
			mus = "b5" if D.room == 100 else "b4"
		else:
			mus = "b%d" % D.loc
	music(mus)
	D.en = spawn()
	D.st = "fight"
	if bs:
		sfx("boss")
		if D.bn_t <= 0.0:
			D.bn_t = 2.5
			D.bn_x = boss_name()

func step(dt: float) -> void:
	D.t += dt
	if D.bn_t > 0.0:
		D.bn_t -= dt
	if D.ex > 0.0:
		D.ex -= dt
	if D.st == "walk":
		D.sc += dt * 70.0
		D.wl += dt
		D.wt -= dt
		if D.wt <= 0.0:
			start_room()
		return
	for h in S.heroes:
		if h.hp <= 0:
			continue
		h.cd = maxf(0.0, h.cd - dt)
		h.lg = maxf(0.0, h.lg - dt)
		h.fl = maxf(0.0, h.fl - dt)
		h.at -= dt
		var e := front()
		if h.at <= 0.0 and not e.is_empty():
			h.at = 0.75 if h.c == "rogue" else 1.0
			h.lg = 0.2
			var d := atk(h) * randf_range(0.85, 1.15)
			var cr: bool = h.c == "rogue" and randf() < 0.25
			if cr:
				d *= 2.0
			dmg(e, maxi(1, roundi(d)), cr)
	if not front().is_empty():
		for e in D.en:
			if e.hp <= 0:
				continue
			e.cd -= dt
			e.fl = maxf(0.0, e.fl - dt)
			e.lg = maxf(0.0, e.lg - dt)
			var al := alive_idx()
			if e.cd <= 0.0 and not al.is_empty():
				e.cd = e.ct
				var j: int = al.pick_random()
				var v = S.heroes[j]
				var d2 := maxi(1, roundi(float(e.a) * randf_range(0.85, 1.15)))
				v.hp = maxi(0, v.hp - d2)
				v.fl = 0.15
				e.lg = 0.2
				ft(hx(j), GY - 50, "-%d" % d2, K("#ff6b6b"))
				sfx("hurt" if v.hp > 0 else "die")
	for e in D.en:
		if e.hp <= 0 and not e.dn:
			e.dn = true
			var b: bool = big(int(e.t))
			var g := roundi((4.0 + D.room * 2) * (4.0 if b else 1.0))
			S.gold += g
			ft(330, GY - 90, "+%d" % g, K("#ffd23c"))
			sfx("coin")
			if b or randf() < 0.12:
				S.soda += 1
				ft(330, GY - 110, "+газировка", K("#7fe8ff"))
			if b or randf() < 0.1:
				var it := gen(D.room)
				S.inv.append(it)
				ft(290, GY - 130, it.n, K(RC[it.r]))
				sfx("loot")
			if b:
				sfx("win")
			if int(e.t) == 8 and not bool(S.get("won", false)):
				S.won = true
				story_pending = "ending"
	if story_pending != "":
		var sk := story_pending
		story_pending = ""
		start_story(sk, "dungeon")
		return
	if alive_idx().is_empty():
		end_run(true)
		return
	if front().is_empty():
		D.st = "walk"
		D.wt = 1.1
		D.en = []
		save_game()

# ---------------------------------------------------------------- town actions
func enter_town() -> void:
	view = "town"
	scroll = 0.0
	TI = 0.0
	music("t")

func show_menu() -> void:
	if view == "town":
		save_game()
	view = "menu"
	TI = 0.0
	music("t")

func do_new() -> void:
	new_state()
	S.msg = "Добро пожаловать в таверну! Наймите отряд и идите в подземелье."
	save_game()
	start_story("intro", "town")

func up(i: int) -> void:
	var h = S.heroes[i]
	var c := uc(int(h.lv))
	if S.gold < c:
		sfx("bad")
		return
	S.gold -= c
	setcl(h.c, int(h.lv) + 1)
	sfx("up")
	save_game()

func fire(i: int) -> void:
	if S.heroes.size() < 2:
		return
	var h = S.heroes[i]
	if h.w != null:
		S.inv.append(h.w)
	if h.a != null:
		S.inv.append(h.a)
	S.heroes.remove_at(i)
	sfx("sell")
	save_game()

func hire(i: int) -> void:
	var k: String = S.offers[i]
	var c := hcost(k)
	if S.gold < c or S.heroes.size() >= 4:
		sfx("bad")
		return
	S.gold -= c
	S.heroes.append(mkhero(k, int(S.cls[k])))
	sfx("coin")
	offers()
	if S.auto:
		var g := grow([])
		if g.n > 0:
			S.msg = "Автопрокачка классов: " + gs(g.g) + " (-%d золота)." % g.sp
	save_game()

func rest() -> void:
	var c := rc()
	if c == 0:
		return
	if S.gold >= c:
		S.gold -= c
		for h in S.heroes:
			h.hp = mh(h)
	else:
		for h in S.heroes:
			h.hp = maxi(h.hp, ceili(mh(h) * 0.4))
	sfx("heal")
	save_game()

func buy_soda() -> void:
	if S.gold < 25:
		sfx("bad")
		return
	S.gold -= 25
	S.soda += 1
	sfx("fizz")
	save_game()

func buy_item(i: int) -> void:
	var t = S.shop[i]
	if S.gold < int(t.v):
		sfx("bad")
		return
	S.gold -= int(t.v)
	S.inv.append(t)
	S.shop.remove_at(i)
	sfx("coin")
	save_game()

func sell_item(i: int) -> void:
	S.gold += roundi(int(S.inv[i].v) * 0.4)
	S.inv.remove_at(i)
	sfx("sell")
	save_game()

func sell_all() -> void:
	for t in S.inv:
		S.gold += roundi(int(t.v) * 0.4)
	S.inv = []
	sfx("sell")
	save_game()

func equip(code: int) -> void:
	var i := code / 10
	var j := code % 10
	var t = S.inv[i]
	var h = S.heroes[j]
	var o = h[t.s]
	var m := mh(h)
	h[t.s] = t
	S.inv.remove_at(i)
	if o != null:
		S.inv.append(o)
	if h.hp > 0:
		h.hp = maxi(1, mini(mh(h), h.hp + maxi(0, mh(h) - m)))
	sfx("equip")
	save_game()

func unequip(j: int, s: String) -> void:
	var h = S.heroes[j]
	if h[s] == null:
		return
	S.inv.append(h[s])
	h[s] = null
	h.hp = mini(h.hp, mh(h))
	if h.hp <= 0:
		h.hp = 1
	sfx("equip")
	save_game()

func act(id: String, a: int) -> void:
	match id:
		"cont":
			if has_save():
				enter_town()
		"new":
			if has_save():
				view = "confirm_new"
			else:
				do_new()
		"new_yes": do_new()
		"back_menu": show_menu()
		"opts":
			opt_from = view
			view = "opts"
		"quit": view = "confirm_quit"
		"quit_yes":
			save_game()
			get_tree().quit()
		"optback":
			save_opts()
			if opt_from == "town":
				enter_town()
			else:
				show_menu()
		"q":
			O.q = a
			save_opts()
		"full":
			O.full = not O.full
			apply_opts()
			save_opts()
		"mute": mute = not mute
		"menu": show_menu()
		"run": run(a)
		"skill": skill(a)
		"drink": drink()
		"exit":
			if D.ex > 0.0:
				end_run(false)
			else:
				D.ex = 2.0
				ft(445, 205, "ещё раз!", K("#ff8a8a"))
		"story_next": story_advance()
		"story_skip": end_story()
		"up": up(a)
		"fire": fire(a)
		"unw": unequip(a, "w")
		"una": unequip(a, "a")
		"hire": hire(a)
		"rest": rest()
		"soda": buy_soda()
		"auto":
			S.auto = not S.auto
			save_game()
		"bi": buy_item(a)
		"sl": sell_item(a)
		"sa": sell_all()
		"eq": equip(a)

# ---------------------------------------------------------------- input
func click(p: Vector2) -> void:
	for i in range(btns.size() - 1, -1, -1):
		if btns[i].r.has_point(p):
			if btns[i].id != "skill":
				sfx("click")
			act(btns[i].id, btns[i].a)
			return

func set_slider(x: float) -> void:
	for s in sliders:
		if s.k == active_slider:
			O[active_slider] = clampf((x - s.r.position.x) / s.r.size.x, 0.0, 1.0)

func _input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.pressed and not ev.echo:
		match ev.keycode:
			KEY_M: mute = not mute
			KEY_F, KEY_F11:
				O.full = not O.full
				apply_opts()
				save_opts()
			KEY_SPACE, KEY_ENTER:
				if view == "dungeon" and ev.keycode == KEY_SPACE:
					drink()
				elif view == "story":
					story_advance()
			KEY_ESCAPE:
				if view == "dungeon":
					act("exit", 0)
				elif view == "opts":
					act("optback", 0)
				elif view == "town":
					show_menu()
				elif view == "story":
					end_story()
			_:
				if view == "dungeon" and ev.keycode >= KEY_1 and ev.keycode <= KEY_4:
					skill(ev.keycode - KEY_1)
	elif ev is InputEventMouseButton:
		var p := get_global_mouse_position()
		if ev.button_index == MOUSE_BUTTON_LEFT:
			if ev.pressed:
				pressing = true
				dragging = false
				press_pos = p
				drag_scroll = scroll
				for s in sliders:
					if s.r.grow(6.0).has_point(p):
						active_slider = s.k
						set_slider(p.x)
			else:
				pressing = false
				if active_slider != "":
					active_slider = ""
					save_opts()
					sfx("coin")
				elif not dragging:
					click(press_pos)
		elif ev.button_index == MOUSE_BUTTON_WHEEL_UP and ev.pressed:
			scroll = clampf(scroll - 30.0, 0.0, max_scroll)
		elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN and ev.pressed:
			scroll = clampf(scroll + 30.0, 0.0, max_scroll)
	elif ev is InputEventMouseMotion and pressing:
		var p2 := get_global_mouse_position()
		if active_slider != "":
			set_slider(p2.x)
		elif view == "town" and (dragging or absf(p2.y - press_pos.y) > 6.0):
			dragging = true
			scroll = clampf(drag_scroll - (p2.y - press_pos.y), 0.0, max_scroll)

func _process(delta: float) -> void:
	T += delta
	TI += delta
	if view == "story":
		story_t += delta
	if mode != "" and not mute:
		mt -= delta
		if mt <= 0.0:
			mt = float(M[mode].ms) / 1000.0
			music_tick()
	var lim: int = [0, 8, 18][int(O.q)]
	if BUB.size() < lim and randf() < 0.2:
		BUB.append({"x": randf_range(0.0, W), "y": float(H if view == "dungeon" else 110), "s": 2 if randf() < 0.5 else 4, "v": randf_range(15.0, 40.0)})
	for b in BUB:
		b.y -= b.v * delta
	BUB = BUB.filter(func(b): return b.y > -6)
	for f in FT:
		f.y -= 20.0 * delta
		f.l -= delta
	FT = FT.filter(func(f): return f.l > 0.0)
	if view == "dungeon" and not D.is_empty():
		step(delta)
	queue_redraw()

# ---------------------------------------------------------------- drawing: sprites
func hero(x: float, y: float, h: Dictionary, i: int, wk: bool, ph: float, ar: bool) -> void:
	var cn: String = h.c
	var c0 := K(CLS[cn].c0)
	var c1 := K(CLS[cn].c1)
	var b := sin(ph * 12.0 + i) * 1.5 if wk else 0.0
	var l := sin(ph * 12.0 + i) * 3.0 if wk else 0.0
	var skins := ["#f1c9a0", "#d9a066", "#8d5a3b", "#f7d7c0"]
	var skin := K(skins[int(h.get("sk", 0)) % 4])
	var fl: bool = h.fl > 0.0
	if O.q > 0:
		R(x - 12, y - 2, 24, 4, Color(0, 0, 0, 0.35))
	if h.hp <= 0:
		R(x - 14, y - 8, 28, 8, c0.darkened(0.5))
		R(x - 14, y - 10, 28, 2, c1.darkened(0.4))
		R(x + 10, y - 13, 9, 9, skin.darkened(0.3))
		return
	if h.lg > 0.0:
		x += 8.0
	match cn:
		"knight":
			var steel := Color.WHITE if fl else c0
			R(x - 6, y - 8, 5, 8 - l, K("#5b6b80"))
			R(x + 1, y - 8, 5, 8 + l, K("#5b6b80"))
			R(x - 9, y - 23 + b, 18, 16, K("#1c1428"))
			R(x - 8, y - 22 + b, 16, 14, steel)
			R(x - 2, y - 22 + b, 4, 14, c1)
			R(x - 8, y - 11 + b, 16, 2, K("#6b4426"))
			R(x - 12, y - 25 + b, 6, 7, K("#b8c4d2"))
			R(x + 6, y - 25 + b, 6, 7, K("#b8c4d2"))
			R(x - 7, y - 37 + b, 14, 14, K("#b8c4d2"))
			R(x - 7, y - 37 + b, 14, 3, K("#dfe6ee"))
			R(x - 5, y - 31 + b, 10, 3, K("#1c1428"))
			R(x - 1, y - 44 + b, 3, 8, c1)
		"rogue":
			var lea := Color.WHITE if fl else K("#2d5a2d")
			R(x - 9, y - 24 + b, 4, 18, K("#1f3d1f"))
			R(x - 4, y - 9, 3, 9 - l, K("#2a2a3a"))
			R(x + 1, y - 9, 3, 9 + l, K("#2a2a3a"))
			R(x - 5, y - 23 + b, 10, 14, lea)
			R(x - 5, y - 12 + b, 10, 2, K("#6b4426"))
			R(x - 6, y - 26 + b, 12, 4, K("#d94b4b"))
			R(x - 5, y - 35 + b, 10, 11, skin)
			R(x - 6, y - 38 + b, 12, 6, K("#2d5a2d"))
			R(x - 6, y - 35 + b, 2, 9, K("#2d5a2d"))
			R(x - 5, y - 30 + b, 10, 3, K("#1c1428"))
			R(x + 1, y - 33 + b, 2, 2, K("#ffd23c"))
		"mage":
			var rb := Color.WHITE if fl else c0
			R(x - 6, y - 26 + b, 12, 6, rb)
			R(x - 8, y - 20 + b, 16, 8, rb)
			R(x - 10, y - 12 + b, 20, 10, rb.darkened(0.15))
			R(x - 10, y - 4 + b, 20, 2, c1)
			R(x - 3, y - 15 + b, 2, 2, c1)
			R(x + 3, y - 9 + b, 2, 2, c1)
			R(x - 5, y - 35 + b, 10, 10, skin)
			R(x - 5, y - 28 + b, 10, 7, K("#eeeeee"))
			R(x - 3, y - 32 + b, 2, 2, K("#222222"))
			R(x + 1, y - 32 + b, 2, 2, K("#222222"))
			R(x - 10, y - 37 + b, 20, 3, K("#4a2f9a"))
			R(x - 7, y - 43 + b, 14, 6, K("#4a2f9a"))
			R(x - 4, y - 49 + b, 8, 6, K("#4a2f9a"))
			R(x - 1, y - 53 + b, 3, 4, c1)
		_:
			var rb2 := Color.WHITE if fl else c0
			R(x - 8, y - 25 + b, 16, 20, rb2)
			R(x - 9, y - 7 + b, 18, 3, K("#cfe9f7"))
			R(x - 8, y - 16 + b, 16, 3, c1)
			R(x - 1, y - 24 + b, 2, 7, c1)
			R(x - 3, y - 22 + b, 6, 2, c1)
			R(x - 8, y - 36 + b, 16, 11, rb2)
			R(x - 5, y - 33 + b, 10, 9, skin)
			R(x - 3, y - 31 + b, 2, 2, K("#222222"))
			R(x + 1, y - 31 + b, 2, 2, K("#222222"))
			R(x - 6, y - 41 + b, 12, 2, K("#ffe27a"))
			R(x - 7, y - 40 + b, 1, 2, K("#ffe27a"))
			R(x + 6, y - 40 + b, 1, 2, K("#ffe27a"))
	if h.a != null:
		var at2 := K(RC[h.a.r])
		match item_kind(h.a):
			0:
				R(x - 6, y - 20 + b, 12, 10, Color(0.54, 0.35, 0.17, 0.85))
				R(x - 1, y - 20 + b, 2, 10, at2)
			1:
				R(x - 6, y - 21 + b, 12, 11, Color(0.6, 0.65, 0.72, 0.9))
				R(x - 1, y - 21 + b, 2, 11, at2)
			2:
				R(x - 8, y - 14 + b, 16, 10, Color(0.42, 0.29, 0.84, 0.85))
				R(x - 8, y - 6 + b, 16, 2, at2)
			3:
				R(x - 16, y - 24 + b, 8, 14, K("#5b6b80"))
				R(x - 15, y - 22 + b, 6, 10, at2)
			_:
				R(x - 7, y - 38 + b, 14, 5, K("#9aa7b8"))
				R(x - 1, y - 43 + b, 3, 5, at2)
	if ar:
		var kind := 0
		var tint := c1
		match cn:
			"rogue":
				kind = 1
			"mage":
				kind = 2
			"healer":
				kind = 3
		if h.w != null:
			kind = item_kind(h.w)
			tint = K(RC[h.w.r])
		draw_weapon(kind, x + 2.0, y - 37.0 + b, 1.5, tint)
		if cn == "knight" and (h.a == null or item_kind(h.a) != 3):
			R(x - 16, y - 24 + b, 8, 14, K("#5b6b80"))
			R(x - 15, y - 22 + b, 6, 10, c1)

func boss(x: float, y: float, f: bool, t: float) -> void:
	var w := Color.WHITE
	match int(D.loc):
		0:
			var c := w if f else K("#b3402a")
			R(x - 20, y - 50, 40, 40, c)
			R(x - 14, y - 70, 28, 20, c)
			R(x - 18, y - 76, 6, 10, K("#eeeeee"))
			R(x + 12, y - 76, 6, 10, K("#eeeeee"))
			R(x - 8, y - 62, 5, 5, K("#ffff00"))
			R(x + 3, y - 62, 5, 5, K("#ffff00"))
			R(x - 20, y - 10, 14, 10, K("#7a2a1a"))
			R(x + 6, y - 10, 14, 10, K("#7a2a1a"))
			R(x - 14, y - 40, 28, 4, K("#6b4426"))
		1:
			var c := w if f else K("#8a3aa8")
			R(x - 26, y - 76, 52, 22, c)
			R(x - 16, y - 70, 8, 8, K("#ffffff"))
			R(x + 6, y - 66, 6, 6, K("#ffffff"))
			R(x - 14, y - 54, 28, 44, w if f else K("#e8d0f0"))
			R(x - 8, y - 44, 5, 5, K("#222222"))
			R(x + 3, y - 44, 5, 5, K("#222222"))
			R(x - 16, y - 10, 12, 10, K("#6a3a7a"))
			R(x + 4, y - 10, 12, 10, K("#6a3a7a"))
		2:
			var c := w if f else K("#6fb0e8")
			R(x - 22, y - 56, 44, 46, c)
			R(x - 14, y - 78, 28, 22, w if f else K("#9fd0f0"))
			R(x - 8, y - 70, 5, 5, K("#00ffff"))
			R(x + 3, y - 70, 5, 5, K("#00ffff"))
			R(x - 34, y - 52, 12, 34, c)
			R(x + 22, y - 52, 12, 34, c)
			R(x - 18, y - 10, 14, 10, K("#3a6a9a"))
			R(x + 4, y - 10, 14, 10, K("#3a6a9a"))
		_:
			var c := w if f else K("#e04a1a")
			R(x - 28, y - 64, 16, 30, K("#7a1a0a"))
			R(x - 24, y - 40, 44, 30, c)
			R(x + 8, y - 62, 24, 22, c)
			R(x + 26, y - 54, 10, 8, c)
			R(x + 10, y - 70, 4, 10, K("#eeeeee"))
			R(x + 22, y - 70, 4, 10, K("#eeeeee"))
			R(x + 18, y - 58, 4, 4, K("#ffd23c"))
			R(x - 40, y - 16, 18, 6, c)
			R(x + 36, y - 52 + sin(t * 3.0) * 2.0, 8, 6, K("#ffd23c"))
			R(x - 16, y - 10, 10, 10, K("#a83a14"))
			R(x + 8, y - 10, 10, 10, K("#a83a14"))

func enemy(x: float, y: float, e: Dictionary, i: int) -> void:
	var f: bool = e.fl > 0.0
	var t: float = D.t * 4.0 + i
	var b := sin(t)
	var P: Array = LOC[D.loc].e
	if e.lg > 0.0:
		x -= 8.0
	if e.hp <= 0:
		return
	if O.q > 0:
		R(x - 14, y - 2, 28, 4, Color(0, 0, 0, 0.35))
	var wh := Color.WHITE
	match int(e.t):
		0:
			var g := wh if f else K(P[0])
			R(x - 15, y - 7, 30, 7, K("#1c1428"))
			R(x - 14, y - 6, 28, 6, g)
			R(x - 11, y - 12 - b, 22, 6, g)
			R(x - 8, y - 17 - b, 16, 5, g)
			R(x - 12, y - 6, 24, 2, Color(0, 0, 0, 0.2))
			R(x - 6, y - 12, 3, 3, K("#112233"))
			R(x + 2, y - 12, 3, 3, K("#112233"))
		1:
			var c := wh if f else K(P[1])
			var fl := sin(t * 3.0) * 5.0
			R(x - 5, y - 34, 10, 10, c)
			R(x - 18, y - 36 + fl, 13, 4, c)
			R(x + 5, y - 36 + fl, 13, 4, c)
			R(x - 4, y - 31, 2, 2, K("#ffff44"))
			R(x + 2, y - 31, 2, 2, K("#ffff44"))
		2:
			var c := wh if f else K(P[2])
			R(x - 6, y - 38, 12, 10, c)
			R(x - 4, y - 35, 3, 3, K("#222222"))
			R(x + 1, y - 35, 3, 3, K("#222222"))
			R(x - 5, y - 26, 10, 12, c)
			R(x - 5, y - 23, 10, 2, K("#222222"))
			R(x - 4, y - 14, 3, 14, c)
			R(x + 1, y - 14, 3, 14, c)
		4:
			var gc := wh if f else K(P[0])
			R(x - 6, y - 8, 4, 8, gc)
			R(x + 2, y - 8, 4, 8, gc)
			R(x - 10, y - 27, 20, 20, K("#1c1428"))
			R(x - 9, y - 26, 18, 18, wh if f else K("#8a5a2b"))
			R(x - 9, y - 21, 18, 2, K("#5a3a1a"))
			R(x - 9, y - 13, 18, 2, K("#5a3a1a"))
			R(x - 7, y - 39, 14, 13, gc)
			R(x - 12, y - 35, 5, 3, gc)
			R(x + 7, y - 35, 5, 3, gc)
			R(x - 4, y - 35, 3, 3, K("#ff3333"))
			R(x + 1, y - 35, 3, 3, K("#ff3333"))
			R(x - 3, y - 29, 6, 2, K("#1c1428"))
		5:
			var gh := wh if f else K(P[1])
			var fy := b * 3.0
			R(x - 10, y - 38 + fy, 20, 24, gh)
			R(x - 12, y - 32 + fy, 24, 14, gh)
			R(x - 12, y - 16 + fy, 6, 6, gh)
			R(x - 3, y - 14 + fy, 6, 8, gh)
			R(x + 6, y - 16 + fy, 6, 6, gh)
			R(x - 5, y - 30 + fy, 3, 5, K("#222222"))
			R(x + 2, y - 30 + fy, 3, 5, K("#222222"))
			R(x - 3, y - 22 + fy, 6, 3, K("#222222"))
			R(x - 8, y - 42 + fy, 5, 5, K("#ffffff"))
			R(x + 1, y - 44 + fy, 6, 6, K("#ffffff"))
			R(x + 7, y - 40 + fy, 4, 4, K("#ffffff"))
		6:
			var cl := wh if f else K(P[2])
			R(x - 5, y - 8, 4, 8, K("#1c1428"))
			R(x + 1, y - 8, 4, 8, K("#1c1428"))
			R(x - 8, y - 27, 16, 20, cl)
			R(x - 13, y - 22, 7, 10, K("#c9a227"))
			R(x - 5, y - 38, 10, 11, K("#e0b088"))
			R(x - 6, y - 40, 12, 5, cl)
			R(x - 5, y - 34, 10, 3, K("#111111"))
			R(x - 3, y - 33, 2, 1, K("#ffff44"))
			R(x + 1, y - 33, 2, 1, K("#ffff44"))
			R(x + 8, y - 26, 2, 10, K("#dfe6ee"))
			R(x + 7, y - 17, 4, 2, K("#8a5a2b"))
		7:
			mid_boss(x, y, f, t)
		8:
			king(x, y, f, t)
		_:
			boss(x, y, f, t)
	var bg := big(int(e.t))
	var bw := 48.0 if bg else 30.0
	var yy := y - 44.0
	match int(e.t):
		3:
			yy = y - (74.0 if D.loc == 3 else 86.0)
		7:
			yy = y - 92.0
		8:
			yy = y - 106.0
	R(x - bw / 2.0, yy, bw, 4, K("#111111"))
	R(x - bw / 2.0, yy, bw * float(e.hp) / float(e.m), 4, K("#ff5c8a"))

func draw_tavern(oy: float) -> void:
	OY = oy
	R(0, 0, 480, 110, K("#3a2418"))
	for i in 6:
		R(0, i * 14, 480, 2, K("#2a1a10"))
	R(0, 84, 480, 26, K("#5a3a22"))
	R(0, 84, 480, 3, K("#7a5232"))
	for i in 12:
		R(i * 44, 92 + (i % 2) * 8, 2, 10, K("#4a2e1a"))
	R(14, 30, 56, 64, K("#555555"))
	R(22, 44, 40, 50, K("#111111"))
	var f := sin(T * 9.0) * 3.0
	R(30, 70 - f, 8, 24 + f, K("#ff9a2e"))
	R(42, 64 - f, 8, 30 + f, K("#ff6a1e"))
	R(34, 80, 4, 14, K("#ffe08a"))
	R(160, 8, 160, 18, K("#6b4426"))
	R(162, 10, 156, 14, K("#8a5a2b"))
	txt("ТАВЕРНА", 240, 22, K("#fff4d6"), 10, true)
	draw_tavern_icon(176.0, 22.0)
	draw_tavern_icon(304.0, 22.0)
	draw_merchant(415.0, 54.0)
	R(350, 56, 130, 38, K("#6b4426"))
	R(350, 52, 130, 6, K("#8a5a2b"))
	R(364, 40, 8, 12, K("#ffd23c"))
	R(370, 42, 3, 8, K("#ffffff"))
	R(400, 40, 8, 12, K("#ffd23c"))
	R(440, 38, 10, 14, K("#7fe8ff"))
	R(332, 60, 14, 34, K("#7a4a22"))
	R(332, 70, 14, 3, K("#333333"))
	for b in BUB:
		if b.y < 110:
			R(b.x, b.y, b.s, b.s, Color(1, 0.9, 0.63, 0.45))
	for i in S.heroes.size():
		var h = S.heroes[i]
		var xt := 120.0 + i * 50.0
		var xx := minf(xt, -30.0 + TI * 110.0 - i * 40.0)
		var mv := xx < xt
		hero(xx, 96.0, h, i, mv, T, false)
		if not mv and h.hp > 0:
			R(xx + 10, 70 + sin(T * 3.0 + i), 7, 8, K("#ffd23c"))
			R(xx + 11, 68 + sin(T * 3.0 + i), 5, 2, K("#ffffff"))
	if view == "menu":
		R(50, 34, 380, 44, Color(0, 0, 0, 0.6))
		txt("FIZZ DUNGEON", 240, 66, K("#ffb347"), 24, true)
	if O.q > 0:
		draw_texture_rect(vig, Rect2(0, oy, 480, 110), false)
	OY = 0.0

# ---------------------------------------------------------------- drawing: screens
func _draw() -> void:
	OY = 0.0
	match view:
		"dungeon": draw_dungeon()
		"town": draw_town()
		"opts": draw_opts()
		"confirm_new", "confirm_quit": draw_confirm()
		"story": draw_story()
		_: draw_menu()

func draw_menu() -> void:
	btns.clear()
	sliders.clear()
	draw_rect(Rect2(0, 0, W, H), K("#1c1428"))
	draw_tavern(0.0)
	var info := "Сохранения нет"
	if has_save():
		info = "Рекорд: этаж %d · героев: %d · золото: %d" % [S.best, S.heroes.size(), S.gold]
	txt(info, 240, 128, K("#a998c9"), 8, true)
	btn(Rect2(140, 136, 200, 24), "ПРОДОЛЖИТЬ", "cont", 0, has_save(), "#8fe35a", 9)
	btn(Rect2(140, 164, 200, 24), "НОВАЯ ИГРА", "new", 0, true, "#ffb347", 9)
	btn(Rect2(140, 192, 200, 24), "ОПЦИИ", "opts", 0, true, "#ffb347", 9)
	btn(Rect2(140, 220, 200, 24), "ВЫХОД", "quit", 0, true, "#ff8a8a", 9)

func draw_confirm() -> void:
	btns.clear()
	draw_rect(Rect2(0, 0, W, H), K("#1c1428"))
	if view == "confirm_new":
		txt("НОВАЯ ИГРА?", 240, 80, K("#ffb347"), 16, true)
		txt("Текущий прогресс будет удалён.", 240, 110, K("#fff4d6"), 9, true)
		btn(Rect2(90, 150, 140, 26), "ДА, ЗАНОВО", "new_yes", 0, true, "#ff8a8a", 9)
	else:
		txt("ВЫЙТИ ИЗ ИГРЫ?", 240, 80, K("#ffb347"), 16, true)
		txt("Прогресс сохранится.", 240, 110, K("#fff4d6"), 9, true)
		btn(Rect2(90, 150, 140, 26), "ВЫЙТИ", "quit_yes", 0, true, "#ff8a8a", 9)
	btn(Rect2(250, 150, 140, 26), "ОТМЕНА", "back_menu", 0, true, "#8fe35a", 9)

func draw_opts() -> void:
	btns.clear()
	sliders.clear()
	draw_rect(Rect2(0, 0, W, H), K("#1c1428"))
	txt("ОПЦИИ", 240, 24, K("#ffb347"), 16, true)
	var rows := [["vol", "Общая громкость"], ["mus", "Музыка"], ["sfx", "Эффекты"]]
	for i in 3:
		var y := 56.0 + i * 28.0
		var k: String = rows[i][0]
		txt(rows[i][1], 20, y + 6, K("#fff4d6"), 9)
		var r := Rect2(190, y, 200, 10)
		draw_rect(r, K("#111111"))
		draw_rect(Rect2(r.position, Vector2(r.size.x * float(O[k]), r.size.y)), K("#ffb347"))
		txt("%d%%" % roundi(float(O[k]) * 100.0), 400, y + 9, K("#fff4d6"), 9)
		sliders.append({"r": r, "k": k})
	txt("Качество эффектов", 20, 162, K("#fff4d6"), 9)
	var names := ["НИЗК.", "СРЕД.", "ВЫС."]
	for i in 3:
		btn(Rect2(190 + i * 68, 150, 64, 18), names[i], "q", i, true, "#8fe35a" if int(O.q) == i else "#ffb347", 8)
	btn(Rect2(20, 180, 220, 22), "ПОЛНЫЙ ЭКРАН: " + ("ВКЛ" if O.full else "ВЫКЛ"), "full", 0, true, "#ffb347", 9)
	btn(Rect2(140, 226, 200, 26), "НАЗАД", "optback", 0, true, "#8fe35a", 9)

func draw_town() -> void:
	btns.clear()
	sliders.clear()
	draw_rect(Rect2(0, 0, W, H), K("#1c1428"))
	var y := -scroll
	draw_tavern(y)
	y += 116.0
	panel(y, 22.0)
	draw_tavern_icon(18.0, y + 14.0)
	draw_coin(46.0, y + 11.0)
	txt("%d" % S.gold, 55, y + 14, K("#ffd23c"), 9)
	draw_soda(116.0, y + 11.0)
	txt("%d" % S.soda, 124, y + 14, K("#7fe8ff"), 9)
	txt("Рекорд: этаж %d" % S.best, 170, y + 14, K("#fff4d6"), 9)
	btn(Rect2(396, y + 3, 36, 16), "МЕНЮ", "menu", 0, true, "#ffb347", 7)
	btn(Rect2(436, y + 3, 34, 16), "ТИХО" if mute else "ЗВУК", "mute", 0, true, "#ffb347", 7)
	y += 28.0
	if S.msg != "":
		y = note(y, S.msg)
	y = head(y, "ПОДЗЕМЕЛЬЯ")
	for i in LOC.size():
		var s0 := i * 20 + 1
		var ok: bool = S.best >= s0
		panel(y, 24.0)
		txt(str(LOC[i].n) if ok else "??? закрыто", 12, y + 11, K("#fff4d6"), 8)
		var sub := "этажи %d-%d" % [s0, s0 + 19]
		if ok:
			sub += " · босс: " + str(LOC[i].b)
			if LOC[i].has("fb"):
				sub += " · финал: " + str(LOC[i].fb)
		txt(sub, 12, y + 21, K("#a998c9"), 7)
		if ok:
			btn(Rect2(380, y + 4, 88, 16), "ЭТАЖ %d" % s0, "run", s0, true, "#8fe35a", 8)
		y += 28.0
	var cp := floori((S.best - 1) / 5.0) * 5 + 1
	btn(Rect2(6, y, 468, 20), "ПРОДОЛЖИТЬ С ЭТАЖА %d" % cp, "run", cp, true, "#8fe35a", 9)
	y += 26.0
	y = note(y, "После каждого 20-го этажа отряд сам переходит в новую локацию.")
	y = head(y, "ОТРЯД")
	var parts := PackedStringArray()
	for k in CLS.keys():
		var on := false
		for h in S.heroes:
			if h.c == k:
				on = true
		parts.append(("[в отряде] " if on else "") + str(CLS[k].n) + " " + str(S.cls[k]))
	y = note(y, "Павшие герои не возвращаются, но уровень класса сохраняется и растёт после смерти у классов отряда. Уровни: " + " · ".join(parts))
	for i in S.heroes.size():
		var h = S.heroes[i]
		var m := mh(h)
		panel(y, 44.0)
		txt("%s ур.%d" % [CLS[h.c].n, h.lv], 12, y + 12, K("#fff4d6"), 9)
		txt("%d/%d HP · атака %d" % [h.hp, m, roundi(atk(h))], 12, y + 23, K("#a998c9"), 7)
		R(12, y + 28, 120, 5, K("#111111"))
		R(12, y + 28, 120.0 * h.hp / m, 5, K("#5be37d"))
		if h.w != null:
			draw_item_icon(h.w, 140.0, y + 2.0, 0.75)
			txt(itext(h.w), 156, y + 12, K(RC[h.w.r]), 7)
			btn(Rect2(318, y + 3, 40, 12), "снять", "unw", i, true, "#ffb347", 7)
		else:
			txt("Оружие: нет", 140, y + 12, K("#776a90"), 7)
		if h.a != null:
			draw_item_icon(h.a, 140.0, y + 22.0, 0.75)
			txt(itext(h.a), 156, y + 31, K(RC[h.a.r]), 7)
			btn(Rect2(318, y + 22, 40, 12), "снять", "una", i, true, "#ffb347", 7)
		else:
			txt("Броня: нет", 140, y + 31, K("#776a90"), 7)
		btn(Rect2(366, y + 3, 102, 17), "УР+ %d" % uc(int(h.lv)), "up", i, S.gold >= uc(int(h.lv)), "#8fe35a", 8)
		if S.heroes.size() > 1:
			btn(Rect2(366, y + 24, 102, 14), "Уволить", "fire", i, true, "#ff8a8a", 7)
		y += 48.0
	if S.heroes.is_empty():
		y = note(y, "Отряд пуст. Первый найм бесплатный.")
	if S.heroes.size() < 4:
		for i in 3:
			var k: String = S.offers[i]
			var cost := hcost(k)
			btn(Rect2(6 + i * 157, y, 154, 20), "Нанять: %s ур.%d (%d)" % [CLS[k].n, S.cls[k], cost], "hire", i, S.gold >= cost, "#ffb347", 7)
		y += 26.0
	else:
		y = note(y, "Отряд полон. Уволите героя, чтобы нанять нового.")
	btn(Rect2(6, y, 150, 20), "ОТДОХНУТЬ" + ((" (%d)" % rc()) if rc() > 0 else ""), "rest", 0, true, "#ffb347", 8)
	btn(Rect2(160, y, 150, 20), "ГАЗИРОВКА 25", "soda", 0, S.gold >= 25, "#ffb347", 8)
	btn(Rect2(314, y, 160, 20), "АВТОПРОКАЧКА: " + ("ВКЛ" if S.auto else "ВЫКЛ"), "auto", 0, true, "#ffb347", 7)
	y += 28.0
	y = head(y, "ЛАВКА ТАВЕРНЫ")
	panel(y, 40.0)
	draw_merchant(34.0, y + 38.0)
	txt("Торговец Бормоч: «Лучшие вещи в округе!»", 62, y + 16, K("#fff4d6"), 8)
	txt("Скупаю ненужное за 40% цены.", 62, y + 29, K("#a998c9"), 7)
	y += 44.0
	for i in S.shop.size():
		var t = S.shop[i]
		panel(y, 24.0)
		draw_item_icon(t, 10.0, y + 4.0, 1.0)
		txt(itext(t), 34, y + 15, K(RC[t.r]), 8)
		draw_coin(386.0, y + 12.0)
		btn(Rect2(396, y + 4, 74, 16), "%d" % int(t.v), "bi", i, S.gold >= int(t.v), "#ffb347", 8)
		y += 28.0
	if S.shop.is_empty():
		y = note(y, "Пусто. Новый товар появится после вылазки.")
	y = head(y, "РЮКЗАК (%d)" % S.inv.size())
	for i in S.inv.size():
		var t = S.inv[i]
		panel(y, 38.0)
		draw_item_icon(t, 10.0, y + 3.0, 1.0)
		txt(itext(t), 34, y + 14, K(RC[t.r]), 8)
		btn(Rect2(396, y + 3, 74, 13), "Продать %d" % roundi(int(t.v) * 0.4), "sl", i, true, "#ffb347", 7)
		for j in S.heroes.size():
			btn(Rect2(34 + j * 76, y + 21, 72, 12), "> " + str(CLS[S.heroes[j].c].n), "eq", i * 10 + j, true, "#8fe35a", 7)
		y += 42.0
	if S.inv.is_empty():
		y = note(y, "Пусто. Вещи падают с монстров и боссов.")
	else:
		btn(Rect2(6, y, 468, 18), "ПРОДАТЬ ВСЁ", "sa", 0, true, "#ffb347", 8)
		y += 24.0
	y = note(y, "Колесо мыши или перетаскивание прокручивают страницу. M: звук, F: полный экран.")
	max_scroll = maxf(0.0, y + scroll - H + 6.0)
	scroll = clampf(scroll, 0.0, max_scroll)

func draw_dungeon() -> void:
	btns.clear()
	sliders.clear()
	var L: Dictionary = LOC[D.loc]
	R(0, 0, W, H, K("#140e1e"))
	if O.q > 1:
		for k in 5:
			R(k * 110.0 - fmod(D.sc * 0.4, 110.0) - 20.0, 50, 26, GY - 50, Color(0, 0, 0, 0.25))
	for r in 8:
		var o := (r % 2) * 24.0
		var x := -fmod(D.sc, 48.0) + o - 48.0
		while x < W:
			R(x + 1, r * 24.0 + 1, 46, 22, K(L.bg[0]) if r % 2 == 1 else K(L.bg[1]))
			x += 48.0
	for k in 4:
		var tx2 := 80.0 + k * 160.0 - fmod(D.sc, 160.0)
		var fl := sin(D.t * 9.0 + k) * 2.0
		R(tx2 - 2, 90, 4, 16, K("#6b4426"))
		R(tx2 - 5, 78 + fl, 10, 12, K(L.tc))
		R(tx2 - 2, 82 + fl, 4, 6, K("#fff4d6"))
		if O.q > 1:
			R(tx2 - 30, 70, 60, 60, Color(1, 0.78, 0.47, 0.06))
	R(0, GY, W, H - GY, K(L.fl[0]))
	R(0, GY, W, 3, K(L.fl[1]))
	for k in 10:
		R(fposmod(k * 60.0 - D.sc, 480.0), GY + 12 + (k % 3) * 8.0, 14, 2, K(L.fl[1]))
	for b in BUB:
		R(b.x, b.y, b.s, b.s, Color(0.5, 0.91, 1, 0.5))
	for i in S.heroes.size():
		hero(hx(i), GY + 14.0, S.heroes[i], i, D.st == "walk", D.wl, D.st == "fight")
	for i in D.en.size():
		enemy(300.0 + i * 52, GY + 14.0, D.en[i], i)
	for f in FT:
		txt(f.t, f.x, f.y, f.c, 8, true)
	if O.q > 0:
		draw_texture_rect(vig, Rect2(0, 0, W, H), false)
	if D.bn_t > 0.0:
		R(0, 90, W, 34, Color(0, 0, 0, 0.6))
		txt(str(D.bn_x), 240, 113, K("#ffb347"), 14, true)
	var title := "%s · %d" % [L.n, D.room]
	if D.room % 5 == 0:
		title += " · " + boss_name()
	txt(title, 8, 16, K("#ffb347"), 8)
	draw_coin(404.0, 12.0)
	txt("%d" % S.gold, 412, 16, K("#ffd23c"), 9)
	for i in S.heroes.size():
		var h = S.heroes[i]
		var x := 6.0 + i * 86.0
		var y := 218.0
		var m := mh(h)
		var rd: bool = h.hp > 0 and h.cd <= 0.0 and D.st == "fight"
		R(x, y, 82, 48, K("#2b2040") if h.hp > 0 else K("#3a2020"))
		R(x, y, 82, 2, K("#52407a"))
		txt("%s %d" % [CLS[h.c].n, h.lv], x + 4, y + 11, K("#fff4d6"), 7)
		R(x + 4, y + 14, 74, 5, K("#111111"))
		R(x + 4, y + 14, 74.0 * h.hp / m, 5, K("#5be37d"))
		R(x + 3, y + 23, 76, 22, K("#8fe35a") if rd else K("#3a2c58"))
		R(x + 4, y + 24, 74, 20, K("#2f5a1d") if rd else K("#241a3a"))
		txt("%d: %s" % [i + 1, CLS[h.c].sk], x + 41, y + 35, K("#d8ffb0") if rd else K("#776a90"), 6, true)
		R(x + 6, y + 39, 70, 3, K("#111111"))
		R(x + 6, y + 39, 70.0 * (1.0 - h.cd / 7.0), 3, K("#ffb347"))
		btns.append({"r": Rect2(x + 3, y + 23, 76, 22), "id": "skill", "a": i})
	R(352, 218, 60, 48, K("#2b2040"))
	R(352, 218, 60, 2, K("#52407a"))
	draw_soda(370.0, 233.0)
	txt("%d" % S.soda, 380, 238, K("#7fe8ff"), 9)
	txt("ПРОБЕЛ", 382, 256, K("#a998c9"), 6, true)
	btns.append({"r": Rect2(352, 218, 60, 48), "id": "drink", "a": 0})
	R(416, 218, 58, 48, K("#2b2040"))
	R(416, 218, 58, 2, K("#52407a"))
	txt("ЕЩЁ РАЗ?" if D.ex > 0.0 else "ВЫХОД", 445, 246, K("#ffffff") if D.ex > 0.0 else K("#ff8a8a"), 7 if D.ex > 0.0 else 8, true)
	btns.append({"r": Rect2(416, 218, 58, 48), "id": "exit", "a": 0})

# ---------------------------------------------------------------- icons and items
func px(x: float, y: float, sc: float, a: float, b: float, w: float, h: float, c: Color) -> void:
	R(x + a * sc, y + b * sc, w * sc, h * sc, c)

func draw_coin(x: float, y: float) -> void:
	R(x - 5, y - 3, 10, 6, K("#a8761a"))
	R(x - 3, y - 5, 6, 10, K("#a8761a"))
	R(x - 4, y - 4, 8, 8, K("#a8761a"))
	R(x - 4, y - 2, 8, 4, K("#ffd23c"))
	R(x - 2, y - 4, 4, 8, K("#ffd23c"))
	R(x - 3, y - 3, 6, 6, K("#ffd23c"))
	R(x - 2, y - 3, 2, 2, K("#fff2a8"))
	R(x, y - 2, 1, 4, K("#c9962a"))

func draw_soda(x: float, y: float) -> void:
	R(x - 3, y - 4, 6, 10, K("#46b8e8"))
	R(x - 1, y - 8, 2, 4, K("#46b8e8"))
	R(x - 2, y - 10, 4, 2, K("#d94b4b"))
	R(x - 2, y - 2, 1, 5, K("#bfeaff"))
	R(x + 1, y + 1, 1, 1, K("#ffffff"))

func draw_tavern_icon(x: float, y: float) -> void:
	R(x - 8, y - 2, 16, 2, K("#c0392b"))
	R(x - 6, y - 4, 12, 2, K("#c0392b"))
	R(x - 4, y - 6, 8, 2, K("#c0392b"))
	R(x - 2, y - 8, 4, 2, K("#c0392b"))
	R(x - 6, y, 12, 8, K("#8a5a2b"))
	R(x - 1, y + 3, 3, 5, K("#3a2418"))
	R(x + 3, y + 1, 3, 3, K("#ffd23c"))
	R(x - 5, y + 1, 3, 3, K("#ffd23c"))

func draw_weapon(k: int, x: float, y: float, sc: float, tint: Color) -> void:
	match k:
		0:
			px(x, y, sc, 7, 0, 2, 10, K("#dfe6ee"))
			px(x, y, sc, 7, 0, 1, 10, K("#ffffff"))
			px(x, y, sc, 4, 10, 8, 2, tint)
			px(x, y, sc, 7, 12, 2, 3, K("#6b4426"))
			px(x, y, sc, 6, 15, 4, 1, tint)
		1:
			px(x, y, sc, 7, 3, 2, 7, K("#dfe6ee"))
			px(x, y, sc, 7, 3, 1, 7, K("#ffffff"))
			px(x, y, sc, 5, 10, 6, 1, tint)
			px(x, y, sc, 7, 11, 2, 3, K("#6b4426"))
			px(x, y, sc, 7, 14, 2, 1, tint)
		2:
			px(x, y, sc, 7, 4, 2, 12, K("#8a5a2b"))
			px(x, y, sc, 5, 0, 6, 5, tint)
			px(x, y, sc, 6, 1, 2, 2, K("#ffffff"))
		3:
			px(x, y, sc, 7, 6, 2, 10, K("#8a5a2b"))
			px(x, y, sc, 4, 1, 8, 6, K("#9aa7b8"))
			px(x, y, sc, 3, 3, 1, 2, K("#9aa7b8"))
			px(x, y, sc, 12, 3, 1, 2, K("#9aa7b8"))
			px(x, y, sc, 5, 2, 6, 1, tint)
		_:
			px(x, y, sc, 7, 2, 2, 14, K("#8a5a2b"))
			px(x, y, sc, 9, 2, 6, 7, K("#c8d2de"))
			px(x, y, sc, 9, 2, 6, 1, K("#ffffff"))
			px(x, y, sc, 5, 5, 2, 3, tint)

func draw_armor(k: int, x: float, y: float, sc: float, tint: Color) -> void:
	match k:
		0:
			px(x, y, sc, 3, 3, 10, 10, K("#8a5a2b"))
			px(x, y, sc, 1, 3, 3, 8, K("#6b4426"))
			px(x, y, sc, 12, 3, 3, 8, K("#6b4426"))
			px(x, y, sc, 7, 3, 2, 10, tint)
		1:
			px(x, y, sc, 3, 2, 10, 11, K("#9aa7b8"))
			px(x, y, sc, 3, 2, 10, 2, K("#dfe6ee"))
			px(x, y, sc, 1, 3, 3, 4, K("#b8c4d2"))
			px(x, y, sc, 12, 3, 3, 4, K("#b8c4d2"))
			px(x, y, sc, 7, 4, 2, 9, tint)
		2:
			px(x, y, sc, 5, 2, 6, 3, K("#6b4bd6"))
			px(x, y, sc, 4, 5, 8, 4, K("#6b4bd6"))
			px(x, y, sc, 3, 9, 10, 4, K("#5a3ac0"))
			px(x, y, sc, 2, 13, 12, 2, tint)
			px(x, y, sc, 7, 6, 2, 2, K("#ffd23c"))
		3:
			px(x, y, sc, 3, 1, 10, 11, K("#5b6b80"))
			px(x, y, sc, 4, 2, 8, 9, tint)
			px(x, y, sc, 6, 12, 4, 2, K("#5b6b80"))
			px(x, y, sc, 7, 4, 2, 5, K("#dfe6ee"))
		_:
			px(x, y, sc, 3, 4, 10, 6, K("#9aa7b8"))
			px(x, y, sc, 4, 3, 8, 1, K("#dfe6ee"))
			px(x, y, sc, 3, 8, 10, 2, K("#5b6b80"))
			px(x, y, sc, 5, 7, 6, 2, K("#1c1428"))
			px(x, y, sc, 7, 0, 2, 4, tint)

func draw_item_icon(t: Dictionary, x: float, y: float, sc: float) -> void:
	var rc := K(RC[t.r])
	R(x - 1, y - 1, 16.0 * sc + 2.0, 16.0 * sc + 2.0, rc)
	R(x, y, 16.0 * sc, 16.0 * sc, K("#1c1428"))
	if int(t.r) >= 2:
		R(x, y, 16.0 * sc, 16.0 * sc, Color(rc.r, rc.g, rc.b, 0.2))
	if t.s == "w":
		draw_weapon(item_kind(t), x, y, sc, rc)
	else:
		draw_armor(item_kind(t), x, y, sc, rc)

func draw_merchant(x: float, y: float) -> void:
	var t := T * 2.0
	R(x - 12, y - 16, 24, 16, K("#6b4426"))
	R(x - 10, y - 14, 20, 14, K("#c9b27a"))
	R(x - 8, y - 14, 16, 3, K("#8a5a2b"))
	R(x - 17, y - 14 + sin(t) * 2.0, 6, 12, K("#6b4426"))
	R(x + 11, y - 14 - sin(t) * 2.0, 6, 12, K("#6b4426"))
	R(x - 6, y - 30, 12, 15, K("#e0b088"))
	R(x - 7, y - 33, 14, 5, K("#b03a2e"))
	R(x - 5, y - 26, 3, 2, K("#222222"))
	R(x + 2, y - 26, 3, 2, K("#222222"))
	R(x - 1, y - 24, 2, 3, K("#c98f6a"))
	R(x - 6, y - 21, 12, 3, K("#7a4a22"))
	R(x - 4, y - 18, 8, 4, K("#8a5a2b"))

func mid_boss(x: float, y: float, f: bool, t: float) -> void:
	var w := Color.WHITE
	var st := w if f else K("#7a8aa0")
	var b := sin(t) * 2.0
	R(x - 16, y - 16, 12, 16, st)
	R(x + 4, y - 16, 12, 16, st)
	R(x - 22, y - 54, 44, 40, st)
	R(x - 22, y - 54, 44, 4, w if f else K("#b8c4d2"))
	R(x - 6, y - 50, 12, 34, w if f else K("#d94b4b"))
	R(x - 28, y - 56, 10, 10, st)
	R(x + 18, y - 56, 10, 10, st)
	R(x - 15, y - 76, 30, 22, w if f else K("#8a9ab0"))
	R(x - 11, y - 68, 22, 4, K("#1c1428"))
	R(x - 7, y - 67, 4, 2, K("#ff4444"))
	R(x + 3, y - 67, 4, 2, K("#ff4444"))
	R(x - 3, y - 86, 6, 12, K("#d94b4b"))
	R(x + 24, y - 62 + b, 18, 26, K("#ffd23c"))
	R(x + 42, y - 56 + b, 6, 14, K("#c9a227"))
	R(x + 24, y - 66 + b, 18, 6, K("#fff6d0"))
	R(x + 27, y - 58 + b, 4, 18, Color(1, 1, 1, 0.35))

func king(x: float, y: float, f: bool, t: float) -> void:
	var w := Color.WHITE
	var cl := w if f else K("#4a1a3a")
	R(x - 28, y - 62, 56, 54, cl)
	R(x - 28, y - 62, 6, 54, K("#2a0a20"))
	R(x + 22, y - 62, 6, 54, K("#2a0a20"))
	R(x - 12, y - 84, 24, 22, w if f else K("#d8a878"))
	R(x - 14, y - 94, 28, 10, K("#ffd23c"))
	for i in 4:
		R(x - 14 + i * 9, y - 100, 5, 7, K("#ffd23c"))
	R(x - 8, y - 76, 5, 4, K("#ff3030"))
	R(x + 3, y - 76, 5, 4, K("#ff3030"))
	R(x - 10, y - 66, 20, 4, K("#222222"))
	R(x + 14, y - 80 + sin(t) * 1.5, 24, 28, K("#8a5a2b"))
	R(x + 14, y - 72 + sin(t) * 1.5, 24, 3, K("#5a3a1a"))
	R(x + 14, y - 60 + sin(t) * 1.5, 24, 3, K("#5a3a1a"))
	R(x + 15, y - 85 + sin(t) * 1.5, 22, 6, K("#fff6d0"))
	R(x - 36, y - 6, 10, 5, K("#ffd23c"))
	R(x + 28, y - 4, 12, 4, K("#ffd23c"))
	R(x - 18, y - 10, 14, 10, K("#2a0a20"))
	R(x + 4, y - 10, 14, 10, K("#2a0a20"))

# ---------------------------------------------------------------- story
func start_story(key: String, ret: String) -> void:
	story_key = key
	story_i = 0
	story_t = 0.0
	story_ret = ret
	view = "story"
	music("t")

func story_advance() -> void:
	var pages: Array = STORY[story_key]
	var full: String = pages[story_i].t
	if story_t * 38.0 < full.length():
		story_t = 999.0
		return
	story_i += 1
	story_t = 0.0
	if story_i >= pages.size():
		end_story()

func end_story() -> void:
	if story_ret == "dungeon" and not D.is_empty():
		view = "dungeon"
		music("d%d" % D.loc)
		save_game()
	else:
		enter_town()

func barrel(x: float, y: float, full: bool) -> void:
	R(x - 12, y - 26, 24, 26, K("#8a5a2b"))
	R(x - 12, y - 20, 24, 3, K("#5a3a1a"))
	R(x - 12, y - 8, 24, 3, K("#5a3a1a"))
	R(x - 12, y - 26, 3, 26, K("#a8733a"))
	if full:
		R(x - 10, y - 30, 20, 5, K("#f4c542"))
		R(x - 9, y - 33, 18, 4, K("#fff6d0"))
	else:
		R(x - 10, y - 28, 20, 3, K("#2a1a10"))

func story_scene(k: int) -> void:
	var night := k == 1
	var wall := K("#3a2418")
	if night:
		wall = K("#0e1230")
	elif k == 5:
		wall = K("#2a1a14")
	elif k == 3 or k == 4:
		wall = K("#150e22")
	R(0, 0, W, 150, wall)
	R(0, 114, W, 36, K("#16182e") if night else K("#5a3a22"))
	if not night and k != 3 and k != 4:
		for i in 5:
			R(0, i * 22, W, 2, K("#2a1a10"))
	match k:
		0:
			for i in 6:
				barrel(70.0 + i * 62.0, 114.0, true)
			draw_merchant(440.0, 114.0)
			R(236, 0, 2, 22, K("#6b4426"))
			R(228, 22, 18, 10, K("#ffd23c"))
		1:
			R(380, 18, 22, 22, K("#f4f1c8"))
			for i in 12:
				R(fposmod(i * 53.0, 480.0), 10.0 + (i * 17) % 60, 2, 2, K("#ffffff"))
			for i in 2:
				barrel(90.0 + i * 62.0, 114.0, true)
			var tx := fposmod(T * 45.0, 620.0) - 70.0
			R(tx - 6, 82, 12, 24, K("#05050a"))
			R(tx - 4, 72, 8, 10, K("#05050a"))
			R(tx + 1, 76, 2, 2, K("#ffd23c"))
			R(tx - 16, 84, 10, 14, K("#15152a"))
			R(tx - 5, 106, 4, 8, K("#05050a"))
			R(tx + 1, 106, 4, 8, K("#05050a"))
		2:
			for i in 6:
				barrel(70.0 + i * 62.0, 114.0, false)
				R(70.0 + i * 62.0 - 14, 114, 28, 3, K("#fff6d0"))
			draw_merchant(240.0, 114.0)
		3:
			for i in 7:
				R(150.0 + i * 10, 30.0 + i * 14, 180.0 - i * 20, 12, K("#4a3a6a") if i % 2 == 0 else K("#3a2c58"))
			for tx2 in [60.0, 420.0]:
				var fl := sin(T * 9.0 + tx2) * 2.0
				R(tx2 - 2, 70, 4, 24, K("#6b4426"))
				R(tx2 - 6, 56 + fl, 12, 14, K("#ff9a2e"))
				R(tx2 - 2, 60 + fl, 4, 7, K("#fff4d6"))
		4:
			R(170, 20, 140, 100, K("#08040f"))
			R(160, 16, 10, 104, K("#52407a"))
			R(310, 16, 10, 104, K("#52407a"))
			R(160, 10, 160, 8, K("#52407a"))
			R(176, 26, 128, 88, Color(1, 0.6, 0.2, 0.08))
			var hh: Dictionary = mkhero("knight", 1)
			if not S.heroes.is_empty():
				hh = S.heroes[0]
			hero(240.0, 122.0, hh, 0, false, T, true)
		5:
			for i in 8:
				barrel(40.0 + i * 58.0, 114.0, true)
			for i in 5:
				R(30.0 + i * 90.0, 106, 30, 8, K("#ffd23c"))
				R(36.0 + i * 90.0, 102, 18, 4, K("#ffe27a"))
		_:
			for i in 6:
				barrel(70.0 + i * 62.0, 114.0, true)
			for i in S.heroes.size():
				hero(120.0 + i * 70.0, 122.0, S.heroes[i], i, false, T, false)
				R(120.0 + i * 70.0 + 10, 96, 7, 8, K("#ffd23c"))
				R(120.0 + i * 70.0 + 11, 94, 5, 2, K("#ffffff"))

func draw_story() -> void:
	btns.clear()
	sliders.clear()
	btns.append({"r": Rect2(0, 0, W, H), "id": "story_next", "a": 0})
	draw_rect(Rect2(0, 0, W, H), K("#1c1428"))
	var pages: Array = STORY[story_key]
	var pg: Dictionary = pages[story_i]
	story_scene(int(pg.s))
	draw_rect(Rect2(0, 150, W, 120), K("#1c1428"))
	draw_rect(Rect2(0, 150, W, 3), K("#52407a"))
	var full: String = pg.t
	var n := mini(full.length(), int(story_t * 38.0))
	draw_multiline_string(F, Vector2(16, 178), full.substr(0, n), HORIZONTAL_ALIGNMENT_LEFT, 448.0, 11, -1, K("#fff4d6"))
	if n >= full.length() and fmod(T, 1.0) < 0.6:
		txt("нажмите, чтобы продолжить", 240, 258, K("#a998c9"), 8, true)
	txt("%d/%d" % [story_i + 1, pages.size()], 16, 164, K("#776a90"), 8)
	btn(Rect2(398, 238, 74, 16), "ПРОПУСТИТЬ", "story_skip", 0, true, "#ffb347", 7)
