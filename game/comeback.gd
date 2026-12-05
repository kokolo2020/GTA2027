extends RefCounted
# v0.86 Reasons to come back.
# 1. BOSS NIGHT: one fixed hour every day (the same moment for every player in the world). Tonight's city boss can be
#    fought at full power even alone, and a win pays double. A banner with a GO button shows wherever you are.
# 2. INVITE CODES: every player has a code. A friend who enters it gets a bonus at once; the owner of the code is paid
#    the first time both are online together (the game has no server accounts, so the claim travels over Online).
# State is saved in the "comeback" section.

var g
const NIGHT_UTC_HOUR := 13       # 13:00 UTC = 20:00 in Bangkok
const NIGHT_LEN := 3600.0
const WARN := [1800,300]         # heads-up toasts this many seconds before it starts
const NIGHT_PAY_X := 2
const INVITE_PAY := 20000
const INVITE_MAX := 50
const CLAIM_EVERY := 45.0

var test_now := -1.0             # a scripted test sets the clock here
var sec := 0.0
var warned := {}                 # "<day>:<seconds>" -> true
var was_on := false
var hide_until := 0.0
var layer: CanvasLayer
var box: PanelContainer
var text: Label
var go_btn: Button

var invited_by := ""             # the friend's code I used (one only)
var inv_ack := false             # my friend has been paid for me
var invited: Array = []          # ids of players I have been paid for
var claim_t := 20.0
var inv_layer: CanvasLayer
var inv_body: Label
var edit: LineEdit

func _init(main) -> void:
	g = main

func live() -> bool:
	return test_now >= 0.0 or OS.get_cmdline_user_args().is_empty()

# ---------- Boss Night ----------

func now() -> float:
	return test_now if test_now >= 0.0 else Time.get_unix_time_from_system()

func day_start(t: float) -> float:
	return floorf(t/86400.0)*86400.0+NIGHT_UTC_HOUR*3600.0

func on() -> bool:
	var t := now()
	var s := day_start(t)
	return t >= s and t < s+NIGHT_LEN

func left() -> float:
	return day_start(now())+NIGHT_LEN-now()

func until() -> float:
	# Seconds until the next Boss Night starts (0 while it is on).
	if on():
		return 0.0
	var t := now()
	var s := day_start(t)
	if t >= s:
		s += 86400.0
	return s-t

func city() -> int:
	# Tonight's city: a different one every day, the same for everyone.
	var n: int = maxi(1,(g.paris.list as Array).size()) if g.paris != null else 1
	var t := now()
	var s := day_start(t)
	if t >= s+NIGHT_LEN:
		s += 86400.0
	return int(floorf(s/86400.0)) % n

func night_in(world_idx: int) -> bool:
	# Scripted checks (started with flags) never see a Boss Night, whatever the clock says, so they stay repeatable.
	return live() and on() and world_idx == city()

func city_name() -> String:
	if g.paris == null or (g.paris.list as Array).is_empty():
		return "THE CITY"
	return String(g.paris.list[city()].W["name"]).to_upper()

func boss_name() -> String:
	if g.paris == null or (g.paris.list as Array).is_empty():
		return "THE BOSS"
	return String(g.paris.list[city()].cu.boss_name())

func local_time() -> String:
	# The start of Boss Night on this phone's clock.
	var s := day_start(now())
	var bias := int(Time.get_time_zone_from_system().get("bias",0))
	var d := Time.get_time_dict_from_unix_time(int(s)+bias*60)
	return "%02d:%02d" % [int(d["hour"]),int(d["minute"])]

func span(s: float) -> String:
	var m := int(ceilf(s/60.0))
	if m >= 60:
		return "%dh %02dm" % [m/60,m % 60]
	return "%d min" % maxi(1,m)

func info_line() -> String:
	if on():
		return "BOSS NIGHT IS ON: %s in %s. Full power even alone, double rewards. %s left." % [boss_name(),city_name(),span(left())]
	return "Boss Night starts in %s (%s your time, every day): %s in %s. Full power even alone, double rewards." % [span(until()),local_time(),boss_name(),city_name()]

func show_info() -> void:
	g._show_toast(info_line())

func tick(delta: float) -> void:
	sec += delta
	if sec < 1.0:
		return
	sec = 0.0
	if not live():
		return
	night_tick()
	invite_tick()

func night_tick() -> void:
	var is_on := on()
	if not is_on:
		var u := until()
		var key_day := str(int(floorf((now()+u)/86400.0)))
		for wsec in WARN:
			var k := "%s:%d" % [key_day,int(wsec)]
			if u <= float(wsec) and u > float(wsec)-90.0 and not warned.has(k):
				warned[k] = true
				g._show_toast("BOSS NIGHT in %s: %s in %s. Full power even alone, double rewards." % [span(u),boss_name(),city_name()])
				g._play_coin()
	elif not was_on:
		hide_until = 0.0
		g._play_coin()
		g._show_toast("BOSS NIGHT HAS STARTED! %s in %s. Tap GO at the top of the screen." % [boss_name(),city_name()])
		g._feed_add("Boss Night has started: %s in %s" % [boss_name(),city_name()],"")
	was_on = is_on
	banner_tick(is_on)

func banner_tick(is_on: bool) -> void:
	var show: bool = is_on and g.paris != null and g.player != null and not g.paused and not g.paris.busy()
	if show:
		var w = g.paris.list[city()]
		if w.in_paris(g.player.position):
			show = false
		elif g.paris.banner_layer != null and g.paris.banner_layer.visible:
			show = false   # a live fight's JOIN banner goes first
		elif g.explore != null and bool(g.explore.on):
			show = false
		elif Time.get_ticks_msec()/1000.0 < hide_until:
			show = false
	if not show:
		if layer != null and layer.visible:
			layer.visible = false
		return
	if layer == null:
		banner_build()
	layer.visible = true
	text.text = "BOSS NIGHT!  %s in %s\nFull power even alone  ·  double rewards  ·  %s left" % [boss_name(),city_name(),span(left())]
	var vs: Vector2 = g.get_viewport().get_visible_rect().size
	box.reset_size()
	box.position = Vector2(vs.x*0.5-box.size.x*0.5,132.0)
	var pulse := 0.5+0.5*sin(Time.get_ticks_msec()/1000.0*6.0)
	go_btn.modulate = Color(1,1,1).lerp(Color(1.0,0.85,0.6),pulse)

func banner_build() -> void:
	layer = CanvasLayer.new()
	layer.layer = 69
	g.add_child(layer)
	box = PanelContainer.new()
	box.add_theme_stylebox_override("panel",g._panel(Color(0.32,0.10,0.48,0.94),18))
	layer.add_child(box)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",14)
	box.add_child(row)
	text = g._label("",21,Color("fff1d0"))
	text.custom_minimum_size = Vector2(470,0)
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	row.add_child(text)
	go_btn = g._button("GO",func(): go())
	go_btn.custom_minimum_size = Vector2(150,64)
	go_btn.add_theme_font_size_override("font_size",28)
	go_btn.add_theme_stylebox_override("normal",g._panel(Color("f0bd62"),14))
	go_btn.add_theme_stylebox_override("hover",g._panel(Color("ffd27a"),14))
	go_btn.add_theme_color_override("font_color",Color("3a1208"))
	row.add_child(go_btn)
	var x: Button = g._button("X",func(): dismiss())
	x.custom_minimum_size = Vector2(52,64)
	x.add_theme_font_size_override("font_size",22)
	row.add_child(x)

func go() -> void:
	if g.paris == null or not on():
		return
	var wi := city()
	g.paris.ask_role(func(): g.paris.join_call(wi))

func dismiss() -> void:
	hide_until = Time.get_ticks_msec()/1000.0+600.0
	if layer != null:
		layer.visible = false

# ---------- invite codes ----------

func my_code() -> String:
	return String(g._uid()).sha256_text().substr(0,6).to_upper()

func clean(c: String) -> String:
	var out := ""
	for ch in c.strip_edges().to_upper():
		if (ch >= "0" and ch <= "9") or (ch >= "A" and ch <= "F"):
			out += ch
	return out

func use_code(raw: String, quiet := false) -> bool:
	var c := clean(raw)
	var why := ""
	if invited_by != "":
		why = "You have already used an invite code (%s)." % invited_by
	elif c.length() != 6:
		why = "An invite code has 6 letters and numbers. Ask your friend for theirs."
	elif c == my_code():
		why = "That is your own code. Send it to a friend instead."
	if why != "":
		if not quiet:
			g._show_toast(why)
		return false
	invited_by = c
	inv_ack = false
	claim_t = 0.0
	if live():
		g.cash += INVITE_PAY
		g._play_coin()
		g._show_toast("Invite code accepted: +%s! Your friend gets %s the next time you are both online." % [g._money(INVITE_PAY),g._money(INVITE_PAY)])
		if test_now < 0.0:
			g._save_progress()
	g._refresh_hud()
	refresh()
	return true

func web_invite() -> void:
	# The browser version reads ?invite=CODE from the link a friend shared.
	if not OS.has_feature("web") or invited_by != "":
		return
	var search = JavaScriptBridge.eval("window.location.search",true)
	if typeof(search) != TYPE_STRING:
		return
	for part in String(search).trim_prefix("?").split("&"):
		if part.begins_with("invite="):
			use_code(part.trim_prefix("invite="),true)

func invite_tick() -> void:
	if invited_by == "" or inv_ack:
		return
	claim_t -= 1.0
	if claim_t > 0.0 or not (g.online_on and int(g.online_state) == 3):
		return
	claim_t = CLAIM_EVERY
	g._online_event_send("iv",{"a":"claim","c":invited_by,"u":g._uid()})

func net(p: Dictionary) -> void:
	var a := String(p.get("a",""))
	var id := String(p.get("u",""))   # the permanent player id ("i" is only this session's online id)
	if a == "claim":
		if id == "" or id.length() > 24 or id == String(g._uid()) or String(p.get("c","")) != my_code():
			return
		if not invited.has(id):
			if invited.size() >= INVITE_MAX or not live():
				return
			invited.append(id)
			g.cash += INVITE_PAY
			g._play_coin()
			var nm: String = g._online_clean_name(String(p.get("n","A friend")))
			g._show_toast("%s joined with your invite code: +%s! (%d friends invited)" % [nm,g._money(INVITE_PAY),invited.size()])
			g._feed_add("%s joined with your invite code" % nm,"")
			g._refresh_hud()
			if test_now < 0.0:
				g._save_progress()
			refresh()
		g._online_event_send("iv",{"a":"ok","to":id,"u":g._uid()})
	elif a == "ok":
		if String(p.get("to","")) == String(g._uid()) and invited_by != "" and not inv_ack:
			inv_ack = true
			if test_now < 0.0:
				g._save_progress()
			refresh()

func link() -> String:
	return "https://kokolo2020.github.io/GTA2027/play/?join=1&invite=%s" % my_code()

func copy_link() -> void:
	DisplayServer.clipboard_set("Play Bonkers City with me, free in your browser. We both get a bonus: %s  (invite code %s)" % [link(),my_code()])
	g._show_toast("Invite link copied. Paste it to a friend in any chat app.")

func summary() -> String:
	var lines: Array = []
	lines.append("INVITE FRIENDS")
	lines.append("")
	lines.append("Your invite code:  %s" % my_code())
	lines.append("A friend who uses it gets %s at once. You get %s too, the first time you are both online." % [g._money(INVITE_PAY),g._money(INVITE_PAY)])
	lines.append("Friends invited so far: %d" % invited.size())
	lines.append("")
	if invited_by == "":
		lines.append("Got a code from a friend? Type it below and tap USE CODE.")
	elif inv_ack:
		lines.append("You joined with code %s. Your friend has been paid. Thank you!" % invited_by)
	else:
		lines.append("You joined with code %s. Your friend is paid when you are both online." % invited_by)
	return "\n".join(PackedStringArray(lines))

func refresh() -> void:
	if inv_body != null and is_instance_valid(inv_body):
		inv_body.text = summary()
		if edit != null:
			edit.get_parent().visible = invited_by == ""

func open() -> void:
	if inv_layer == null:
		build()
	refresh()
	inv_layer.visible = true

func close() -> void:
	if inv_layer != null:
		inv_layer.visible = false
		if edit != null and edit.has_focus():
			edit.release_focus()
			DisplayServer.virtual_keyboard_hide()

func is_open() -> bool:
	return inv_layer != null and inv_layer.visible

func build() -> void:
	inv_layer = CanvasLayer.new()
	inv_layer.layer = 70
	g.add_child(inv_layer)
	var vs: Vector2 = g.get_viewport().get_visible_rect().size
	var shade := ColorRect.new()
	shade.color = Color(0,0,0,0.55)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	inv_layer.add_child(shade)
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel",g._panel(Color("132b3a"),24))
	var w := minf(780.0,vs.x-40.0)
	panel.custom_minimum_size = Vector2(w,0)
	inv_layer.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",14)
	panel.add_child(col)
	inv_body = g._label("",22,Color("fff5dc"))
	inv_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	inv_body.custom_minimum_size.x = w-48.0
	col.add_child(inv_body)
	var copy: Button = g._button("COPY MY INVITE LINK",func(): copy_link())
	copy.custom_minimum_size = Vector2(0,60)
	copy.add_theme_stylebox_override("normal",g._panel(Color("8a5a1c"),14))
	col.add_child(copy)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",10)
	col.add_child(row)
	edit = LineEdit.new()
	edit.placeholder_text = "Friend's code"
	edit.max_length = 8
	edit.custom_minimum_size = Vector2(300,56)
	edit.add_theme_font_size_override("font_size",22)
	edit.text_submitted.connect(func(t: String): use_code(t))
	row.add_child(edit)
	var use: Button = g._button("USE CODE",func(): use_code(edit.text))
	use.custom_minimum_size = Vector2(200,56)
	row.add_child(use)
	var cl: Button = g._button("CLOSE",func(): close())
	cl.custom_minimum_size = Vector2(0,56)
	col.add_child(cl)
	panel.reset_size()
	panel.position = Vector2(vs.x*0.5-w*0.5,maxf(20.0,vs.y*0.5-250.0))
	inv_layer.visible = false

# ---------- save ----------

func save_state(file: ConfigFile) -> void:
	file.set_value("comeback","invited_by",invited_by)
	file.set_value("comeback","inv_ack",inv_ack)
	file.set_value("comeback","invited",invited)

func load_state(file: ConfigFile) -> void:
	invited_by = clean(String(file.get_value("comeback","invited_by","")))
	inv_ack = bool(file.get_value("comeback","inv_ack",false))
	var a: Array = file.get_value("comeback","invited",[])
	invited = a.duplicate()
