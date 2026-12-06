extends RefCounted
# v0.90 THE CITY ROUND. One daily checklist across the three buildings you can walk into:
# finish a cafe quest at the Roastery, a run at the Police Training Range and a mall quest at Civic Mall
# on the same day for a bonus that grows with your login streak. A small chip under QUESTS shows today's round;
# tap it for the daily goals. Saved in the "round" section.

const PAY := 15000
const STREAK_PAY := 1000        # extra per day of login streak, up to 7
const XP := 300
const KINDS := ["cafe","range","mall"]
const NAMES := {"cafe":"Cafe","range":"Range","mall":"Mall"}
const TASK := {"cafe":"a cafe quest at the Roastery","range":"a run at the Police Training Range","mall":"a mall quest at Civic Mall"}
const WHERE := {"cafe":"Menu > GO > Cafe","range":"Menu > GO > Shooting range","mall":"Menu > GO > Mall"}

var g
var day := ""
var got := {}
var paid := false
var rounds := 0
var test_day := ""
var layer: CanvasLayer
var chip: Button
var shown := ""
var say := ""             # the round message waits a moment so the building's own message is read first
var say_t := 0.0

func _init(main) -> void:
	g = main

func live() -> bool:
	return test_day != "" or OS.get_cmdline_user_args().is_empty()

func today() -> String:
	return test_day if test_day != "" else Time.get_date_string_from_system()

func fresh() -> void:
	if day != today():
		day = today()
		got = {}
		paid = false

func count() -> int:
	var n := 0
	for k in KINDS:
		if bool(got.get(k,false)):
			n += 1
	return n

func bonus() -> int:
	var st := int(g.daily.streak) if g.daily != null else 0
	return PAY+STREAK_PAY*clampi(st,0,7)

func mark(kind: String) -> void:
	if not KINDS.has(kind) or not live():
		return
	fresh()
	if bool(got.get(kind,false)):
		return
	got[kind] = true
	var n := count()
	if n >= KINDS.size() and not paid:
		paid = true
		rounds += 1
		var pay := bonus()
		g.cash += pay
		if not g.legacy_rules:
			g.bonus_xp += XP
		g._play_coin()
		say = ("CITY ROUND DONE! Cafe, range and mall in one day: +%s and %d XP. A new round tomorrow." % [g._money(pay),XP])
		say_t = 3.5
		g._feed_add("Finished the City Round: cafe, range and mall in one day","")
	else:
		var left: Array = []
		for k in KINDS:
			if not bool(got.get(k,false)):
				left.append("%s (%s)" % [String(TASK[k]),String(WHERE[k])])
		say = ("CITY ROUND %d of 3. Still to do today: %s. All three pay +%s." % [n,"; ".join(PackedStringArray(left)),g._money(bonus())])
		say_t = 3.5
	g._refresh_hud()
	if test_day == "":
		g._save_progress()

func line() -> String:
	var parts: Array = []
	for k in KINDS:
		parts.append("%s %s" % [String(NAMES[k]),"✓" if bool(got.get(k,false)) else "·"])
	return "   ".join(PackedStringArray(parts))

func summary() -> String:
	fresh()
	var parts: Array = []
	for k in KINDS:
		parts.append("%s %s" % ["[x]" if bool(got.get(k,false)) else "[ ]",String(NAMES[k])])
	return "CITY ROUND:   %s\nA cafe quest, a range run and a mall quest in one day: +%s and %d XP %s" % ["    ".join(PackedStringArray(parts)),g._money(bonus()),XP,"(done!)" if paid else "(grows with your streak)"]

func indoors() -> bool:
	return (g.cafe_in != null and g.cafe_in.inside()) or (g.range_in != null and g.range_in.inside()) or (g.mall_in != null and g.mall_in.inside())

func tick(_delta: float) -> void:
	if g.player == null:
		return
	if layer == null:
		build()
	if say_t > 0.0:
		say_t -= _delta
		if say_t <= 0.0 and say != "":
			g._show_toast(say)
			say = ""
	if day != today() and test_day == "":
		fresh()
	var see: bool = not g.paused and not g.driving and not indoors() and int(g.seat_id) < 0 and not (g.my_world != null and g.my_world.at())
	layer.visible = see
	if not see:
		return
	var txt := "TODAY   %s" % line()
	if txt != shown:
		shown = txt
		chip.text = txt
		var c := Color("2f6b3a") if paid else Color(0.1,0.17,0.24,0.9)
		chip.add_theme_stylebox_override("normal",g._panel(c,14))
		chip.add_theme_stylebox_override("hover",g._panel(c.lightened(0.1),14))
		chip.add_theme_stylebox_override("pressed",g._panel(c.darkened(0.2),14))

func build() -> void:
	layer = CanvasLayer.new()
	layer.layer = 5
	g.add_child(layer)
	chip = g._button("TODAY",open)
	chip.position = Vector2(18,246)
	chip.custom_minimum_size = Vector2(250,40)
	chip.add_theme_font_size_override("font_size",15)
	chip.add_theme_color_override("font_color",Color("fff5dc"))
	layer.add_child(chip)

func open() -> void:
	if g.daily != null:
		g.daily.open()

func save_state(file: ConfigFile) -> void:
	file.set_value("round","day",day)
	file.set_value("round","got",got)
	file.set_value("round","paid",paid)
	file.set_value("round","rounds",rounds)

func load_state(file: ConfigFile) -> void:
	day = String(file.get_value("round","day",""))
	var d = file.get_value("round","got",{})
	got = (d as Dictionary).duplicate() if d is Dictionary else {}
	paid = bool(file.get_value("round","paid",false))
	rounds = maxi(0,int(file.get_value("round","rounds",0)))
