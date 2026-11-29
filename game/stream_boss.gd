extends Node
# v0.80 Stream Mode, part 2 (stream_boss.gd): the stream is never just a walk.
#   * A small banner is always on screen: the next boss fight countdown and "type JOIN in the chat".
#   * Every GAP seconds the bot steps through a city portal, wakes that city's boss and fights it with its spells,
#     dodging the red rings, until the fight ends (or FIGHT_MAX runs out). Then it goes home and the walk goes on.
# It lives in its own file and only pauses / resumes autoplay.gd from outside.

const FIRST := 420.0       # seconds until the first fight
const GAP := 1500.0        # seconds between fights
const FIGHT_MAX := 330.0
const CITIES := ["PARIS","TOKYO","NEW YORK","BANGKOK"]
const SPEED_RING := 17.0   # the bot keeps this far from the boss while it casts

var g
var ap
var t := 0.0
var next_t := FIRST
var state := "wait"        # wait, enter, ready, fight, after, home
var st := 0.0
var city := 0
var fights := 0
var cast_t := 0.0
var cur
var banner: CanvasLayer
var lbl: Label
var lbl2: Label
var lbl_fight: Label
var dodge_t := 0.0

func _init(game, autoplay) -> void:
	g = game
	ap = autoplay

func _ready() -> void:
	if OS.get_environment("STREAM_BOSS_FAST") != "":
		next_t = 20.0
	call_deferred("build_banner")

func build_banner() -> void:
	banner = CanvasLayer.new()
	banner.layer = 90
	get_tree().root.add_child(banner)
	lbl = mk_label(34,Color("fff2a0"))
	lbl.position = Vector2(30,0)
	banner.add_child(lbl)
	lbl2 = mk_label(26,Color("ffffff"))
	banner.add_child(lbl2)
	lbl2.text = "PLAY FREE: kokolo2020.github.io/GTA2027"
	lbl_fight = mk_label(40,Color("ff7a3a"))
	banner.add_child(lbl_fight)
	lbl_fight.visible = false

func mk_label(size: int, col: Color) -> Label:
	var l := Label.new()
	l.add_theme_font_size_override("font_size",size)
	l.add_theme_color_override("font_color",col)
	l.add_theme_color_override("font_outline_color",Color(0,0,0,1))
	l.add_theme_constant_override("outline_size",10)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l

func place_banner() -> void:
	if banner == null or lbl == null:
		return
	var vs := get_viewport().get_visible_rect().size
	lbl.position = Vector2(30,vs.y-96)
	lbl2.position = Vector2(30,vs.y-52)
	lbl_fight.position = Vector2(vs.x*0.5-420.0,vs.y-96)

func fmt(sec: float) -> String:
	var s := maxi(0,int(ceil(sec)))
	return "%d:%02d" % [s/60,s%60]

func safe_now() -> bool:
	# not on a ride, not in a vehicle, not inside a quest, game not paused
	return ap.ready_to_play() and not g.driving and not g.race_car and not g.bus_riding and g.seat_id < 0 and ap.state in ["city","dome_stroll","leave_dome","to_dome","dome_quests","to_station"]

func world(i: int):
	return g.paris.list[i]

func resume_walk() -> void:
	g.stick = Vector2.ZERO
	ap.set_physics_process(true)
	ap.start_dome_route()
	ap.goto("to_dome")

func abort(why: String) -> void:
	print("STREAMBOSS abort: ",why)
	g.stick = Vector2.ZERO
	if cur != null and cur.cu.b_on:
		cur.cu.boss_end(false,true)
	g.paris.go_home()
	resume_walk()
	state = "wait"
	next_t = t+GAP
	city = (city+1) % 4

func _physics_process(delta: float) -> void:
	if ap == null or not is_instance_valid(ap) or g == null or g.player == null or not g.booted:
		return
	if ap.finished:
		if banner != null:
			banner.visible = false
		return
	if banner == null or lbl_fight == null:
		return   # the banner is built one frame after _ready
	t += delta
	st += delta
	place_banner()
	match state:
		"wait":
			lbl_fight.visible = false
			lbl.visible = true
			var left := next_t-t
			if left > 0.0:
				lbl.text = "NEXT BOSS FIGHT: %s in %s   |   TYPE JOIN IN THE CHAT TO TEAM UP!" % [CITIES[city],fmt(left)]
			else:
				lbl.text = "BOSS FIGHT STARTING SOON..."
				if safe_now():
					begin()
		"enter":
			var w = world(city)
			if st > 40.0:
				abort("enter timeout")
			elif st > 1.5 and not w.entering and w.in_paris(g.player.position):
				state = "ready"
				st = 0.0
				print("STREAMBOSS in ",CITIES[city])
		"ready":
			var w2 = world(city)
			if st > 1.2:
				cur = w2
				w2.cu.goto_arena()
				state = "arrive"
				st = 0.0
		"arrive":
			if st > 2.0:
				cur.cu.wake()
				state = "fight"
				st = 0.0
				cast_t = 0.0
				show_hud(true)
				print("STREAMBOSS fight start ",CITIES[city])
		"fight":
			fight_tick(delta)
		"after":
			if st > 7.0:
				show_hud(false)
				g.paris.go_home()
				state = "home"
				st = 0.0
		"home":
			if st > 3.0:
				resume_walk()
				state = "wait"
				next_t = t+GAP
				city = (city+1) % 4
				fights += 1
				print("STREAMBOSS back to the walk, fights=",fights)

func begin() -> void:
	print("STREAMBOSS going to ",CITIES[city])
	ap.set_physics_process(false)
	g.stick = Vector2.ZERO
	g.run_on = false
	state = "enter"
	st = 0.0
	lbl.visible = false
	world(city).enter()

func show_hud(on: bool) -> void:
	if cur == null:
		return
	if on:
		for c in g.get_children():
			if c == cur.cu.layer:
				c.visible = true
		var mask: int = g.camera.cull_mask
		g.camera.cull_mask = mask | g.UI3D_LAYER
	lbl_fight.visible = on
	lbl_fight.text = "BOSS FIGHT LIVE!  TYPE JOIN IN THE CHAT" if on else ""

func danger_dir(w, cu, p: Vector3) -> Vector3:
	# a direction (world) away from the nearest thing that is about to explode on the bot; ZERO when it is safe
	var best := Vector3.ZERO
	var bd := 1e9
	var pts: Array = []
	if cu.b_kill_live:
		pts.append([w.C+cu.b_kill_at,cu.KILL_R+3.5])
	if cu.b_slam_live:
		if cu.b_pat == "slam":
			pts.append([w.C+cu.b_slam_at,8.0])
		else:
			for m in cu.b_mets:
				if (m[0] as MeshInstance3D).visible:
					pts.append([w.C+(m[2] as Vector3),5.2])
	for q in pts:
		var c: Vector3 = q[0]
		var off := Vector3(p.x-c.x,0,p.z-c.z)
		var d := off.length()
		if d < float(q[1]) and d < bd:
			bd = d
			best = off.normalized() if d > 0.2 else Vector3(1,0,0)
	return best

func fight_tick(delta: float) -> void:
	var w = cur
	var cu = w.cu
	var p: Vector3 = g.player.position
	if not cu.b_on:
		# won or lost: stand still, let the victory show, then go home
		g.stick = Vector2.ZERO
		if st > 2.0:
			state = "after"
			st = 0.0
			print("STREAMBOSS fight over")
		return
	dodge_t += delta
	if dodge_t >= 20.0:
		dodge_t = 0.0
		print("STREAMBOSS fight t=%d boss hp=%d player hp=%d role=%d" % [int(st),int(cu.b_hp),int(cu.hp),cu.role()])
	if st > FIGHT_MAX+30.0:
		abort("fight timeout")
		return
	# keep the HUD of the fight on screen
	if is_instance_valid(cu.layer):
		cu.layer.visible = true
	# spells: all cooldowns, every half second
	cast_t -= delta
	if cast_t <= 0.0:
		cast_t = 0.5
		for n in 2:
			if float(cu.sp_cd[n]) <= 0.0 and String((cu.SPELLS[cu.role()] as Array)[n]) != "":
				cu.spell(n+1)
	# healing: the bot keeps itself alive with a heal if it is a healer; others just dodge
	var bpos := p
	if is_instance_valid(cu.b_node):
		bpos = w.C+cu.b_node.position
	var dd := danger_dir(w,cu,p)
	g.run_on = false
	if dd != Vector3.ZERO:
		g.run_on = true
		ap.steer(p+dd*10.0,0.5)
		return
	# otherwise hold a ring around the boss, circling slowly
	var off := Vector3(p.x-bpos.x,0,p.z-bpos.z)
	var dist := off.length()
	if dist < 0.5:
		off = Vector3(1,0,0)
		dist = 1.0
	var ang := atan2(off.z,off.x)
	var want := Vector3(bpos.x+cos(ang+0.15)*SPEED_RING,p.y,bpos.z+sin(ang+0.15)*SPEED_RING)
	if absf(dist-SPEED_RING) < 2.5:
		g.stick = Vector2.ZERO
	else:
		ap.steer(want,1.5)
