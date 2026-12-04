extends Node2D

const W := 480
const H := 270
const GY := 196
const MIX := 22050
const GAME_VERSION := "v1.1"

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
	"t": {"n":, "w": "square", "ms": 260, "v": 0.02, "d": 0.2},
	"d0": {"n":, "w": "tri", "ms": 230, "v": 0.03, "d": 0.18},
	"d1": {"n":, "w": "tri", "ms": 190, "v": 0.03, "d": 0.16},
	"d2": {"n":, "w": "sine", "ms": 330, "v": 0.04, "d": 0.3},
	"d3": {"n":, "w": "saw", "ms": 170, "v": 0.02, "d": 0.15},
	"b0": {"n":, "l":, "w": "square", "ms": 150, "v": 0.03, "d": 0.12},
	"b1": {"n":, "l":, "w": "tri", "ms": 140, "v": 0.04, "d": 0.12},
	"b2": {"n":, "l":, "w": "sine", "ms": 210, "v": 0.045, "d": 0.2},
	"b3": {"n":, "l":, "w": "saw", "ms": 110, "v": 0.022, "d": 0.09},
	"d4": {"n":, "l":, "w": "square", "ms": 200, "v": 0.025, "d": 0.06},
	"b4": {"n":, "l":, "w": "tri", "ms": 150, "v": 0.04, "d": 0.14},
	"b5": {"n":, "l":, "w": "saw", "ms": 100, "v": 0.026, "d": 0.09},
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
