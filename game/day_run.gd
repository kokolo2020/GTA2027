extends RefCounted
# v0.84 MY DAY: one guided day you play yourself, from waking up at home to going back to bed.
# Home steps happen in your own home (my_world.gd); work and lunch happen in the real city
# (day_jobs.gd and the Food Court). Talks to main only through `g`.

const STEPS := [
	{"id":"wake","clock":"07:00","text":"Wake up","hint":"Good morning!"},
	{"id":"shower","clock":"07:15","text":"Take a shower","hint":"Walk to the bathroom","st":"home:bath","at":Vector3(0.9,0,-4.5),"doing":"Showering","hold":2.5},
	{"id":"coffee","clock":"07:30","text":"Make coffee","hint":"Walk to the kitchen","st":"home:kitchen","at":Vector3(5.2,0,-4.0),"doing":"Making coffee","hold":2.5},
	{"id":"leave","clock":"08:30","text":"Leave for work","hint":"Walk out the front door and pick a job"},
	{"id":"work","clock":"09:00","text":"Work a shift","hint":"Finish your shift"},
	{"id":"lunch","clock":"12:30","text":"Have lunch","hint":"Go to the Food Court","doing":"Eating lunch","hold":3.0,"go":"Take me there"},
	{"id":"home","clock":"18:00","text":"Go home","hint":"Head back home","go":"Go home"},
	{"id":"tv","clock":"20:00","text":"Relax on the sofa","hint":"Walk to the sofa","st":"home:sofa","at":Vector3(5.6,0,4.3),"doing":"Watching TV","hold":2.5},
	{"id":"sleep","clock":"23:00","text":"Go to bed","hint":"Walk to your bed","st":"home:bed","at":Vector3(-6.0,0,-2.0),"doing":"Falling asleep","hold":2.5},
]
const STEP_PAY := 60
const STEP_XP := 10
const LUNCH_COST := 45
const DAY_PAY := 1500
const DAY_XP := 150
const REACH := 2.3

var g
var step := -1                  # -1: no day running
var days := 0                   # full days finished, ever
var streak := 0                 # days in a row
var last_day := ""              # date of the last finished day
var run_day := ""
var hold := 0.0
var shifts0 := 0
var earned0 := 0
var layer: CanvasLayer
var box: PanelContainer
var head_lb: Label
var step_lb: Label
var go_btn: Button
var start_btn: Button
var ring: MeshInstance3D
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

func load_state(file: ConfigFile) -> void:
	days = int(file.get_value("dayrun","days",0))
	streak = int(file.get_value("dayrun","streak",0))
	last_day = String(file.get_value("dayrun","last_day",""))
	step = int(file.get_value("dayrun","step",-1))
	run_day = String(file.get_value("dayrun","run_day",""))
	if step >= STEPS.size() or (step >= 0 and run_day != today()):
		step = -1			# a day left half done yesterday starts over

func at_home() -> bool:
	return g.my_world != null and g.my_world.at()

func shifts_sum() -> int:
	var n := 0
	if g.day_jobs != null:
		for k in g.day_jobs.shifts:
			n += int(g.day_jobs.shifts[k])
	return n

func target() -> Vector3:
	# Where the current step wants you, in world space. Vector3.INF when it is not a place.
	if step < 0:
		return Vector3.INF
	var S: Dictionary = STEPS[step]
	if S.has("st") and g.my_world != null:
		var st: Dictionary = g.my_world.stations.get(String(S.st),{})
		var lp: Vector3 = st.get("pos",S.at)
		return g.my_world.C+Vector3(lp.x,0.1,lp.z)
	if String(S.id) == "lunch":
		return g.SPAWN_FOOD_COURT
	return Vector3.INF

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
	go_btn = g._button("Go",shortcut)
	go_btn.add_theme_font_size_override("font_size",17)
	go_btn.custom_minimum_size = Vector2(250,46)
	go_btn.add_theme_stylebox_override("normal",g._panel(Color("2f6f9f"),14))
	col.add_child(go_btn)
	start_btn = g._button("START MY DAY",begin)
	start_btn.add_theme_font_size_override("font_size",18)
	start_btn.custom_minimum_size = Vector2(250,52)
	start_btn.add_theme_stylebox_override("normal",g._panel(Color("2f7d4f"),14))
	col.add_child(start_btn)

func begin() -> void:
	# A new day: you wake up in your own bed.
	if g.player == null or g.my_world == null:
		return
	if not at_home():
		g.my_world.go()
	g.my_world.auto_open = false
	var bed: Dictionary = g.my_world.stations.get("home:bed",{})
	var lp: Vector3 = bed.get("pos",Vector3(-6.0,0,-2.0))
	g.paris.list[0].move_player(g.my_world.C+Vector3(lp.x+1.6,1.3,lp.z+1.2))
	step = 0
	run_day = today()
	hold = 0.0
	earned0 = int(g.cash)
	g._show_toast("07:00  Good morning! Follow MY DAY on the left: shower, coffee, then out the door to work.")
	advance(false)

func advance(pay := true) -> void:
	if step < 0:
		return
	var S: Dictionary = STEPS[step]
	if pay:
		g.cash += STEP_PAY
		if not g.legacy_rules:
			g.bonus_xp += STEP_XP
		if not dry():
			g._play_coin()
	if String(S.id) == "lunch":
		g.cash = maxi(0,int(g.cash)-LUNCH_COST)
	step += 1
	hold = 0.0
	if step >= STEPS.size():
		finish()
		return
	var N: Dictionary = STEPS[step]
	if String(N.id) == "work":
		shifts0 = shifts_sum()
	if pay:
		g._show_toast("%s  %s done.  Next: %s" % [String(S.clock),String(S.text),String(N.text)])
	if not dry():
		g._save_progress()
	g._refresh_hud()

func finish() -> void:
	step = -1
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
	if step < 0:
		return
	var id := String(STEPS[step].id)
	if id == "lunch":
		g.paris.list[0].move_player(g.SPAWN_FOOD_COURT+Vector3(3.5,0,3.5))
	elif id == "home" and not at_home():
		g.my_world.go()
		g.my_world.auto_open = false
	elif id in ["leave","work"] and g.day_jobs != null and not g.day_jobs.busy():
		g.day_jobs.open_where(at_home())
	g._refresh_hud()

func place_ring(pos: Vector3) -> void:
	if ring == null or not is_instance_valid(ring):
		ring = MeshInstance3D.new()
		var tm := TorusMesh.new()
		tm.inner_radius = 0.95
		tm.outer_radius = 1.2
		ring.mesh = tm
		var mat := StandardMaterial3D.new()
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.albedo_color = Color("ffd23f")
		ring.material_override = mat
		var tag := Label3D.new()
		tag.name = "Tag"
		tag.font_size = 48
		tag.pixel_size = 0.008
		tag.outline_size = 10
		tag.modulate = Color("ffe9a0")
		tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		tag.no_depth_test = true
		tag.position = Vector3(0,2.6,0)
		ring.add_child(tag)
		g.add_child(ring)
	ring.position = pos+Vector3(0,0.15,0)
	(ring.get_node("Tag") as Label3D).text = String(STEPS[step].text)
	ring.visible = true

func tick(delta: float) -> void:
	if g.player == null:
		return
	var home := at_home()
	if step < 0 and not home:
		if layer != null:
			layer.visible = false
		if ring != null and is_instance_valid(ring):
			ring.visible = false
		return
	build_ui()
	var jobs_busy: bool = g.day_jobs != null and g.day_jobs.busy()
	var typing: bool = g.my_world != null and g.my_world.panel != null and g.my_world.panel.visible
	layer.visible = not g.paused and not jobs_busy and not typing
	if step < 0:
		head_lb.text = "MY DAY  ·  %d done" % days if days > 0 else "MY DAY"
		step_lb.text = "Live one full day: wake up, work, lunch, home, sleep." if last_day != today() else "Today is done. You can play it again for fun."
		go_btn.hide()
		start_btn.show()
		if ring != null and is_instance_valid(ring):
			ring.visible = false
		return
	start_btn.hide()
	var S: Dictionary = STEPS[step]
	var id := String(S.id)
	head_lb.text = "MY DAY  ·  %s  ·  %d/%d" % [String(S.clock),step,STEPS.size()-1]
	var line := "▶ %s\n%s" % [String(S.text),String(S.hint)]
	var t := target()
	var done := false
	if t != Vector3.INF:
		if ring_for != step or ring == null or not is_instance_valid(ring) or not ring.visible:
			place_ring(t)
			ring_for = step
		spin += delta
		ring.scale = Vector3.ONE*(1.0+0.08*sin(spin*4.0))
		var pp: Vector3 = g.player.position
		var near: bool = Vector2(pp.x-t.x,pp.z-t.z).length() < (REACH if S.has("st") else 9.0) and absf(pp.y-t.y) < 6.0 and not g.driving
		if near:
			hold += delta
			pose(String(S.id))
			var need := float(S.get("hold",2.0))
			line = "▶ %s\n%s... %d%%" % [String(S.text),String(S.doing),int(clampf(hold/need,0.0,1.0)*100.0)]
			done = hold >= need
		else:
			hold = 0.0
			if S.has("st") and not home:
				line = "▶ %s\nYou need to be at home for this." % String(S.text)
	elif ring != null and is_instance_valid(ring):
		ring.visible = false
	if id == "wake":
		done = true
	elif id == "leave":
		done = not home or (g.day_jobs != null and g.day_jobs.on)
	elif id == "work":
		done = shifts_sum() > shifts0
		if g.day_jobs != null and not g.day_jobs.on:
			line = "▶ Work a shift\nPick a job, or walk onto a yellow work spot."
	elif id == "home":
		done = home
	var label := String(S.get("go",""))
	if id in ["leave","work"]:
		label = "Pick a job"
	if S.has("st") and not home:
		label = "Go home"
	go_btn.visible = label != ""
	go_btn.text = label
	if S.has("st") and not home:
		if not go_btn.pressed.is_connected(home_now):
			go_btn.pressed.connect(home_now)
	elif go_btn.pressed.is_connected(home_now):
		go_btn.pressed.disconnect(home_now)
	step_lb.text = line
	if done:
		advance(id != "wake")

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
	if id == "shower":
		arm("L",2.6+0.2*sin(t*5.0),1.3,0.4)
		arm("R",2.6+0.2*sin(t*5.0+PI),1.3,0.4)
	elif id == "coffee":
		arm("R",0.95+0.12*sin(t*5.0),0.75+0.3*sin(t*5.0+1.2))
		arm("L",0.75,0.55)
	elif id == "lunch":
		var u := maxf(0.0,sin(t*5.0))
		arm("R",0.55+0.55*u,0.9+0.95*u)
		arm("L",0.6,0.7)
	elif id == "tv":
		arm("R",0.45+0.3*maxf(0.0,sin(t*2.0)),0.9)
		arm("L",0.45,0.65)
	elif id == "sleep":
		arm("L",2.4+0.25*sin(t*2.0),0.6,0.5)
		arm("R",2.4+0.25*sin(t*2.0+1.0),0.6,0.5)

func home_now() -> void:
	if not at_home() and g.my_world != null:
		g.my_world.go()
		g.my_world.auto_open = false
