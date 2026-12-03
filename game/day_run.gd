extends RefCounted
# v0.85 MY DAY: one guided day you play yourself, about 15 minutes, from waking up to bedtime.
# Home steps happen in your own home (my_world.gd); work, errands and lunch happen in the real
# city (day_jobs.gd, the Food Court, the Roastery). Talks to main only through `g`.

const STEPS := [
	{"id":"wake","clock":"07:00","text":"Wake up","where":"home:bed","acts":["Get out of bed"]},
	{"id":"shower","clock":"07:10","text":"Take a shower","where":"home:bath","acts":["Turn on the water","Shampoo","Rinse off"]},
	{"id":"coffee","clock":"07:25","text":"Make coffee","where":"home:kitchen","acts":["Grind the beans","Pour hot water","Add milk"]},
	{"id":"breakfast","clock":"07:40","text":"Eat breakfast","where":"home:kitchen","menu":[["Toast and eggs",0],["Rice porridge",0],["Fruit and yogurt",0]],"acts":["Cook it","Eat breakfast"]},
	{"id":"news","clock":"08:00","text":"Read the news","where":"home:sofa","news":4},
	{"id":"leave","clock":"08:30","text":"Leave home","where":"door"},
	{"id":"work1","clock":"09:00","text":"Morning: work or an errand","work":true},
	{"id":"lunch","clock":"12:30","text":"Lunch at the Food Court","where":"lunch","menu":[["Pad Thai",60],["Burger",80],["Noodle soup",50],["Salad",45]],"acts":["Pay","Sit down","Eat lunch"]},
	{"id":"work2","clock":"13:30","text":"Afternoon: choose a destination","work":true},
	{"id":"home","clock":"18:00","text":"Drive back home"},
	{"id":"dinner","clock":"18:30","text":"Cook dinner","where":"home:kitchen","acts":["Chop the vegetables","Fry it up","Serve the plate","Eat dinner"]},
	{"id":"evening","clock":"20:00","text":"Your evening"},
	{"id":"teeth","clock":"22:30","text":"Brush your teeth","where":"home:bath","acts":["Toothpaste","Brush","Rinse"]},
	{"id":"sleep","clock":"23:00","text":"Go to bed","where":"home:bed","acts":["Lights off"]},
]
const HOME_AT := {"home:bed":Vector3(-6.0,0,-2.0),"home:bath":Vector3(0.9,0,-4.5),"home:kitchen":Vector3(5.2,0,-4.0),"home:sofa":Vector3(5.6,0,4.3)}
const NEWS := [
	"HARBOR TIMES: Mayor promises more parking. Nobody can find the meeting.",
	"WEATHER: Sunny, with a 100% chance of somebody honking.",
	"SPORT: Stadium team wins again. Fans still stuck in the car park.",
	"BUSINESS: Chit Chat Roastery sells its millionth latte. Baristas ask for a nap.",
	"CITY: World Eater seen near Raid Island. Residents asked to bring friends.",
	"FOOD: Food Court noodle stand voted best lunch for the third week running.",
	"TRAFFIC: Taxi drivers report record tips from polite passengers.",
	"SCHOOL: Harbor School pupils beat the teachers at maths. Teachers demand a recount.",
	"LIBRARY: Overdue book returned after 12 years. Fine waived, reader forgiven.",
	"HEALTH: Hospital says eight glasses of water a day. Coffee does not count.",
]
const STEP_PAY := 60
const STEP_XP := 10
const DAY_PAY := 1500
const DAY_XP := 150
const ACT_TIME := 3.5

var g
var step := -1                  # -1: no day running
var days := 0
var streak := 0
var last_day := ""
var run_day := ""
var phase := 0                  # 0 go there, 1 choose, 2 do the actions, 3 read
var act_i := 0
var act_t := 0.0
var news_i := 0
var news_at := 0
var chosen := ""
var ev := ""                    # the evening you picked: "tv" or "friends"
var shifts0 := 0
var earned0 := 0
var layer: CanvasLayer
var box: PanelContainer
var head_lb: Label
var step_lb: Label
var go_btn: Button
var start_btn: Button
var act_box: PanelContainer
var act_col: VBoxContainer
var act_key := ""
var act_lb: Label
var ring: MeshInstance3D
var arrow: MeshInstance3D
var ring_for := -2
var spin := 0.0

func _init(main) -> void:
	g = main

func dry() -> bool:
	return g.paris != null and g.paris.dry

func today() -> String:
	return Time.get_date_string_from_system()

func save_state(file: ConfigFile) -> void:
	file.set_value("dayrun","days",days)
	file.set_value("dayrun","streak",streak)
	file.set_value("dayrun","last_day",last_day)
	file.set_value("dayrun","step",step)
	file.set_value("dayrun","run_day",run_day)
	file.set_value("dayrun","ev",ev)
	file.set_value("dayrun","v",2)

func load_state(file: ConfigFile) -> void:
	days = int(file.get_value("dayrun","days",0))
	streak = int(file.get_value("dayrun","streak",0))
	last_day = String(file.get_value("dayrun","last_day",""))
	step = int(file.get_value("dayrun","step",-1))
	run_day = String(file.get_value("dayrun","run_day",""))
	ev = String(file.get_value("dayrun","ev",""))
	if step >= STEPS.size() or (step >= 0 and run_day != today()) or int(file.get_value("dayrun","v",1)) != 2:
		step = -1			# a day left half done on another day (or in the old shape) starts over

func at_home() -> bool:
	return g.my_world != null and g.my_world.at()

func shifts_sum() -> int:
	var n := 0
	if g.day_jobs != null:
		for k in g.day_jobs.shifts:
			n += int(g.day_jobs.shifts[k])
	return n

func where_of(S: Dictionary) -> String:
	if String(S.id) == "evening":
		return "home:sofa" if ev == "tv" else ("friends" if ev == "friends" else "")
	return String(S.get("where",""))

func acts_of(S: Dictionary) -> Array:
	if String(S.id) == "evening":
		return ["Pick a show","Watch TV","Laugh out loud"] if ev == "tv" else ["Say hi to everyone","Order drinks","Chat and laugh"]
	return S.get("acts",[])

func target() -> Vector3:
	# Where the current step wants you, in world space. Vector3.INF when it is not a place.
	if step < 0:
		return Vector3.INF
	var w := where_of(STEPS[step])
	if w.begins_with("home:") and g.my_world != null:
		var st: Dictionary = g.my_world.stations.get(w,{})
		var lp: Vector3 = st.get("pos",HOME_AT[w])
		return g.my_world.C+Vector3(lp.x,0.1,lp.z)
	if w == "door" and g.my_world != null:
		return g.my_world.C+g.my_world.OUT_PAD+Vector3(0,0.1,0)
	if w == "lunch":
		return g.SPAWN_FOOD_COURT
	if w == "friends" and g.day_jobs != null:
		return g.day_jobs.place_of("barista")
	return Vector3.INF

func reach() -> float:
	var w := where_of(STEPS[step])
	return 2.3 if w.begins_with("home:") else (9.0 if w == "lunch" else 6.0)

func guide() -> Variant:
	# main's guide arrow asks here first: the place the day wants you to walk to.
	if step < 0 or phase != 0 or g.player == null:
		return null
	var t := target()
	if t == Vector3.INF:
		return null
	var far: bool = absf((g.player.position as Vector3).y-t.y) > 60.0 or (g.player.position as Vector3).distance_to(t) > 900.0
	return null if far else t

func build_ui() -> void:
	if layer != null:
		return
	layer = CanvasLayer.new()
	layer.layer = 5
	g.add_child(layer)
	box = PanelContainer.new()
	box.add_theme_stylebox_override("panel",g._panel(Color(0.07,0.15,0.2,0.88),16))
	box.position = Vector2(18,246)
	layer.add_child(box)
	var m := MarginContainer.new()
	for side in ["left","right","top","bottom"]:
		m.add_theme_constant_override("margin_"+side,12)
	box.add_child(m)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",6)
	m.add_child(col)
	head_lb = g._label("MY DAY",18,Color("f0bd62"))
	col.add_child(head_lb)
	step_lb = g._label("",17,Color("e8f0f3"))
	step_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	step_lb.custom_minimum_size.x = 250
	col.add_child(step_lb)
	go_btn = big("Go",shortcut,"2f6f9f",250.0,46.0,17)
	col.add_child(go_btn)
	start_btn = big("START MY DAY",begin,"2f7d4f",250.0,52.0,18)
	col.add_child(start_btn)
	# the action card: what to tap right now
	act_box = PanelContainer.new()
	act_box.add_theme_stylebox_override("panel",g._panel(Color(0.07,0.15,0.2,0.92),18))
	act_box.position = Vector2(340,150)
	layer.add_child(act_box)
	var m2 := MarginContainer.new()
	for side in ["left","right","top","bottom"]:
		m2.add_theme_constant_override("margin_"+side,12)
	act_box.add_child(m2)
	act_col = VBoxContainer.new()
	act_col.add_theme_constant_override("separation",8)
	m2.add_child(act_col)
	act_box.hide()

func big(text: String, cb: Callable, col: String, w: float, h: float, font: int) -> Button:
	var b: Button = g._button(text,cb)
	b.custom_minimum_size = Vector2(w,h)
	b.add_theme_font_size_override("font_size",font)
	var c := Color(col)
	b.add_theme_stylebox_override("normal",g._panel(c,14))
	b.add_theme_stylebox_override("hover",g._panel(c.lightened(0.12),14))
	b.add_theme_stylebox_override("pressed",g._panel(c.darkened(0.2),14))
	return b

func enter() -> void:
	phase = 0
	act_i = 0
	act_t = 0.0
	news_i = 0
	chosen = ""
	act_key = ""
	if step >= 0 and step < STEPS.size():
		if STEPS[step].has("work"):
			shifts0 = shifts_sum()
		if String(STEPS[step].id) == "evening":
			ev = ""

func begin() -> void:
	# A new day: you wake up next to your own bed.
	if g.player == null or g.my_world == null:
		return
	if not at_home():
		g.my_world.go()
	g.my_world.auto_open = false
	var bed: Dictionary = g.my_world.stations.get("home:bed",{})
	var lp: Vector3 = bed.get("pos",HOME_AT["home:bed"])
	g.paris.list[0].move_player(g.my_world.C+Vector3(lp.x+1.3,1.3,lp.z+1.0))
	step = 0
	run_day = today()
	earned0 = int(g.cash)
	news_at = randi() % NEWS.size()
	enter()
	g._show_toast("07:00  Good morning! Follow the arrow and the MY DAY box on the left.")
	g._refresh_hud()

func advance() -> void:
	if step < 0:
		return
	var S: Dictionary = STEPS[step]
	g.cash += STEP_PAY
	if not g.legacy_rules:
		g.bonus_xp += STEP_XP
	if not dry():
		g._play_coin()
	step += 1
	if step >= STEPS.size():
		finish()
		return
	enter()
	g._show_toast("%s done.  Next: %s" % [String(S.text),String(STEPS[step].text)])
	if not dry():
		g._save_progress()
	g._refresh_hud()

func finish() -> void:
	step = -1
	act_key = ""
	var first := last_day != today()
	var yesterday := Time.get_date_string_from_unix_time(int(Time.get_unix_time_from_system())-86400)
	if first:
		streak = streak+1 if last_day == yesterday else 1
		days += 1
		last_day = today()
		var bonus := DAY_PAY+100*mini(streak-1,10)
		g.cash += bonus
		if not g.legacy_rules:
			g.bonus_xp += DAY_XP
		g._show_toast("DAY %d COMPLETE!  +$%d  ·  %d day streak  ·  today you made $%d. Sleep well." % [days,bonus,streak,int(g.cash)-earned0])
	else:
		g._show_toast("Another full day done. The day bonus comes once per real day: see you tomorrow!")
	if not dry():
		g._play_coin()
		g._save_progress()
	g._refresh_hud()

func shortcut() -> void:
	# The button in the MY DAY box: the quick way to where this step happens.
	if step < 0 or g.player == null:
		return
	var S: Dictionary = STEPS[step]
	var w := where_of(S)
	if S.has("work") or String(S.id) == "leave":
		if g.day_jobs != null and not g.day_jobs.busy():
			g.day_jobs.open_where(at_home())
	elif String(S.id) == "home" or (w.begins_with("home:") and not at_home()):
		home_now()
	elif w == "lunch":
		g.paris.list[0].move_player(g.SPAWN_FOOD_COURT+Vector3(3.5,0,3.5))
	elif w == "friends":
		var t := target()
		g.paris.list[0].move_player(Vector3(t.x+1.5,0.9,t.z+1.5))
	g._refresh_hud()

func home_now() -> void:
	if not at_home() and g.my_world != null:
		g.my_world.go()
		g.my_world.auto_open = false

# ---------------- the action card ----------------
func pick(i: int) -> void:
	if step < 0 or phase != 1:
		return
	var menu: Array = STEPS[step].get("menu",[])
	if i < 0 or i >= menu.size():
		return
	var price := int(menu[i][1])
	if price > int(g.cash):
		g._show_toast("Not enough money for that one.")
		return
	chosen = String(menu[i][0])
	g.cash = int(g.cash)-price
	phase = 2
	g._refresh_hud()

func do_act() -> void:
	if step < 0 or phase != 2 or act_t > 0.0:
		return
	act_t = ACT_TIME

func next_news() -> void:
	if step < 0 or phase != 3:
		return
	news_i += 1
	if news_i >= int(STEPS[step].get("news",3)):
		advance()

func choose_evening(kind: String) -> void:
	if step < 0 or String(STEPS[step].id) != "evening" or ev != "":
		return
	ev = kind
	phase = 0
	if kind == "friends":
		shortcut()
		g._show_toast("Your friends are at the Chit Chat Roastery. Walk over and say hi.")

func card() -> void:
	# Rebuilds the action card when what you can tap has changed.
	var S: Dictionary = STEPS[step]
	var id := String(S.id)
	var want := ""
	if id == "evening" and ev == "":
		want = "ev"
	elif phase == 1:
		want = "menu"
	elif phase == 2:
		want = "act%d%s" % [act_i,"t" if act_t > 0.0 else ""]
	elif phase == 3:
		want = "news%d" % news_i
	var key := "%d/%s" % [step,want]
	if want == "":
		act_box.hide()
		act_key = key
		return
	act_box.show()
	if key == act_key:
		return
	act_key = key
	for c in act_col.get_children():
		act_col.remove_child(c)
		c.queue_free()
	act_lb = g._label("",20,Color("ffffff"))
	act_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	act_lb.custom_minimum_size.x = 580
	act_col.add_child(act_lb)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",8)
	act_col.add_child(row)
	if want == "ev":
		act_lb.text = "20:00  How do you want to spend the evening?"
		row.add_child(big("Watch TV at home",choose_evening.bind("tv"),"24506a",286.0,70.0,19))
		row.add_child(big("Go out with friends",choose_evening.bind("friends"),"7a4a8a",286.0,70.0,19))
	elif want == "menu":
		var menu: Array = S.menu
		act_lb.text = "What would you like?"
		for i in menu.size():
			var price := int(menu[i][1])
			var label := String(menu[i][0])+("\n$%d" % price if price > 0 else "")
			row.add_child(big(label,pick.bind(i),["8a5a3a","2f6f9f","5f7f3a","7a4a8a"][i % 4],(580.0-8.0*float(menu.size()-1))/float(menu.size()),78.0,17))
	elif phase == 2:
		var acts := acts_of(S)
		var name := String(acts[act_i])
		if id == "breakfast" and act_i == 0 and chosen != "":
			name = "Make the "+chosen.to_lower()
		if id == "lunch" and act_i == 0 and chosen != "":
			name = "Pay for the "+chosen.to_lower()
		act_lb.text = "%s  (%d of %d)" % [String(S.text),act_i+1,acts.size()]
		if act_t > 0.0:
			act_lb.text = name+"..."
			var bg := ColorRect.new()
			bg.color = Color("0d1a22")
			bg.custom_minimum_size = Vector2(580,14)
			act_col.add_child(bg)
			var fill := ColorRect.new()
			fill.name = "Fill"
			fill.color = Color("5fd08a")
			fill.size = Vector2(0,14)
			bg.add_child(fill)
		else:
			row.add_child(big(name,do_act,"2f7d4f",580.0,76.0,22))
	else:
		act_lb.text = String(NEWS[(news_at+news_i) % NEWS.size()])
		row.add_child(big("Next page" if news_i < int(S.get("news",3))-1 else "Put the paper down",next_news,"2f6f9f",580.0,64.0,20))

func arm(side: String, upper: float, fore: float, out := 0.09) -> void:
	var pp: Dictionary = g.player_person
	if not pp.has("limbs"):
		return
	var L: Dictionary = pp["limbs"]
	var a = L.get("Arm"+side)
	if a != null and is_instance_valid(a):
		var sgn := signf((a as Node3D).position.x) if absf((a as Node3D).position.x) > 0.001 else (1.0 if side == "R" else -1.0)
		(a as Node3D).rotation.x = upper
		(a as Node3D).rotation.z = sgn*out
	var f = L.get("ForeArm"+side)
	if f != null and is_instance_valid(f):
		(f as Node3D).rotation.x = fore

func pose(id: String) -> void:
	# Your own character acts the step out while the bar fills (arms only: the game poses the rest).
	var t := spin
	if id in ["shower","teeth"]:
		if id == "teeth":
			arm("R",1.9,2.0+0.25*sin(t*14.0),0.2)
			arm("L",0.3,0.4)
		else:
			arm("L",2.6+0.2*sin(t*5.0),1.3,0.4)
			arm("R",2.6+0.2*sin(t*5.0+PI),1.3,0.4)
	elif id in ["coffee","dinner"] or (id == "breakfast" and act_i == 0):
		arm("R",0.95+0.12*sin(t*5.0),0.75+0.3*sin(t*5.0+1.2))
		arm("L",0.75,0.55)
	elif id in ["lunch","breakfast"]:
		var u := maxf(0.0,sin(t*5.0))
		arm("R",0.55+0.55*u,0.9+0.95*u)
		arm("L",0.6,0.7)
	elif id == "evening":
		arm("R",1.6+0.5*sin(t*4.0),0.6,0.4)
		arm("L",0.45,0.65)
	else:
		arm("L",2.4+0.25*sin(t*2.0),0.6,0.5)
		arm("R",2.4+0.25*sin(t*2.0+1.0),0.6,0.5)

func place_ring(pos: Vector3) -> void:
	if ring == null or not is_instance_valid(ring):
		var mat := StandardMaterial3D.new()
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.albedo_color = Color("ffd23f")
		ring = MeshInstance3D.new()
		var tm := TorusMesh.new()
		tm.inner_radius = 0.95
		tm.outer_radius = 1.2
		ring.mesh = tm
		ring.material_override = mat
		g.add_child(ring)
		# a big arrow bouncing above the spot, pointing down at it
		arrow = MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 0.55
		cm.bottom_radius = 0.0
		cm.height = 1.1
		arrow.mesh = cm
		arrow.material_override = mat
		ring.add_child(arrow)
		var tag := Label3D.new()
		tag.name = "Tag"
		tag.font_size = 44
		tag.pixel_size = 0.006
		tag.outline_size = 10
		tag.modulate = Color("ffe9a0")
		tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		tag.no_depth_test = true
		tag.position = Vector3(0,4.2,0)
		ring.add_child(tag)
	ring.position = pos+Vector3(0,0.15,0)
	(ring.get_node("Tag") as Label3D).text = String(STEPS[step].text)
	ring.visible = true

func hide_ring() -> void:
	if ring != null and is_instance_valid(ring):
		ring.visible = false

func tick(delta: float) -> void:
	if g.player == null:
		return
	var home := at_home()
	if step < 0 and not home:
		if layer != null:
			layer.visible = false
		hide_ring()
		return
	build_ui()
	var jobs_busy: bool = g.day_jobs != null and g.day_jobs.busy()
	var typing: bool = g.my_world != null and g.my_world.panel != null and g.my_world.panel.visible
	layer.visible = not g.paused and not jobs_busy and not typing
	if step < 0:
		head_lb.text = "MY DAY  ·  %d done" % days if days > 0 else "MY DAY"
		step_lb.text = "Live one full day, about 15 minutes: morning at home, work, lunch, an afternoon out, dinner, your evening, bed." if last_day != today() else "Today is done. You can play it again for fun."
		go_btn.hide()
		start_btn.show()
		act_box.hide()
		hide_ring()
		return
	start_btn.hide()
	spin += delta
	var S: Dictionary = STEPS[step]
	var id := String(S.id)
	var w := where_of(S)
	head_lb.text = "MY DAY  ·  %s  ·  %d/%d" % [String(S.clock),step+1,STEPS.size()]
	var hint := "Follow the yellow arrow."
	var label := ""
	var done := false
	var t := target()
	if t != Vector3.INF and phase == 0:
		if ring_for != step*4+(1 if ev == "friends" else 0) or ring == null or not is_instance_valid(ring) or not ring.visible:
			place_ring(t)
			ring_for = step*4+(1 if ev == "friends" else 0)
		ring.scale = Vector3.ONE*(1.0+0.08*sin(spin*4.0))
		arrow.position = Vector3(0,2.6+0.35*sin(spin*5.0),0)
		var pp: Vector3 = g.player.position
		var near: bool = Vector2(pp.x-t.x,pp.z-t.z).length() < reach() and absf(pp.y-t.y) < 6.0 and not g.driving
		if w == "door":
			hint = "Walk out the front door."
		elif w.begins_with("home:") and not home:
			hint = "You need to be at home for this."
			label = "Go home"
		elif w == "lunch":
			label = "Take me there"
		elif w == "friends":
			label = "Take me there"
		if near and w != "door":
			phase = 1 if S.has("menu") else (3 if S.has("news") else 2)
			hide_ring()
	else:
		hide_ring()
	if id == "leave":
		done = not home or (g.day_jobs != null and g.day_jobs.on)
	elif S.has("work"):
		done = shifts_sum() > shifts0
		hint = "Work, gym, market, school, hospital... pick one and finish its quest." if not (g.day_jobs != null and g.day_jobs.on) else "Finish your quest."
		label = "Choose destination"
	elif id == "home":
		done = home
		hint = "Time to head home and cook dinner."
		label = "Drive home"
	elif id == "evening" and ev == "":
		hint = "Pick how to spend your evening."
	if phase == 1:
		hint = "Choose on the card."
	elif phase == 3:
		hint = "Read the paper."
	elif phase == 2:
		hint = "Tap the green button."
		if act_t > 0.0:
			act_t -= delta
			pose(id)
			hint = "..."
			if act_lb != null and is_instance_valid(act_lb):
				var fill = act_col.find_child("Fill",true,false)
				if fill != null:
					(fill as ColorRect).size = Vector2(580.0*clampf(1.0-act_t/ACT_TIME,0.0,1.0),14)
			if act_t <= 0.0:
				act_t = 0.0
				act_i += 1
				if act_i >= acts_of(S).size():
					done = true
	go_btn.visible = label != ""
	go_btn.text = label
	step_lb.text = "▶ %s\n%s" % [String(S.text),hint]
	if done:
		advance()
		if step < 0:
			return
	card()
