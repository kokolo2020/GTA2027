extends RefCounted
# v0.83: the Exotic Plant Trail in the Fruit Garden. Ten clearings among the orchards, each with one
# strange plant from around the world, flower borders along the garden paths, and two quests:
# DISCOVER all ten plants (a fact and a reward each, a big bonus for the set), then WATER four a day.
# Built into the garden's MultiMeshes (garden.gd helpers), so it costs a handful of draw calls.

# key, sign, x, z, fact
const SPOTS := [
	["rafflesia","RAFFLESIA",-94.0,163.0,"The biggest flower on Earth. It has no leaves and smells like rotten meat."],
	["titan","TITAN ARUM",-89.5,224.0,"Taller than a person. It blooms only once in many years."],
	["lily","GIANT WATER LILY",-64.5,130.0,"Its floating pads are strong enough to hold a small child."],
	["bamboo","BAMBOO GROVE",-65.0,187.0,"Bamboo can grow almost a metre in a single day."],
	["flytrap","VENUS FLYTRAP",-34.5,224.0,"It snaps shut on an insect in a tenth of a second."],
	["rainbow","RAINBOW EUCALYPTUS",93.0,165.0,"Its bark peels away to show green, blue, orange and purple."],
	["traveller","TRAVELLER'S PALM",28.0,222.0,"Its fan of leaves stores rainwater that thirsty travellers could drink."],
	["orchid","ORCHID ARCH",65.0,131.0,"There are more kinds of orchid than of birds and mammals put together."],
	["cactus","CACTUS GARDEN",65.0,190.0,"A saguaro cactus takes 50 to 70 years to grow its first arm."],
	["dragonblood","DRAGON BLOOD TREE",92.0,192.0,"Cut its bark and the sap runs dark red, like blood."],
]
const CLEAR := 6.0           # half-size of the square kept free of fruit trees round each plant
const NEAR := 6.5            # how close counts as visiting
const FIND_PAY := 600
const FIND_XP := 60
const ALL_PAY := 50000         # the full-set bonus
const ALL_XP := 800
const WATER_NEED := 4
const WATER_PAY := 1200
const WATER_XP := 120

var g
var gd                       # garden.gd
var found := {}              # key -> true
var all_paid := false
var water_day := ""          # the day the watering was paid
var watered := {}            # key -> day it was last watered
var beams: Array = []
var acc := 0.0
var dry := false

func _init(main, garden) -> void:
	g = main
	gd = garden
	if OS.get_environment("HC_NO_EXOTIC") != "":
		return
	for i in SPOTS.size():
		var s: Array = SPOTS[i]
		var p := Vector3(float(s[2]),0.02,float(s[3]))
		_clearing(p)
		call("_p_"+String(s[0]),p)
		gd._flush("exotic_"+String(s[0]))
		g._sign(String(s[1]),p+Vector3(0,7.2,0),Color("c8ffd8"),64)
		beams.append(_beam(p))
	_borders()
	gd._flush("exotic_borders")

static func clearings() -> Array:
	var out: Array = []
	for s in SPOTS:
		out.append(Rect2(float(s[2])-CLEAR,float(s[3])-CLEAR,CLEAR*2.0,CLEAR*2.0))
	return out

func today() -> String:
	return Time.get_date_string_from_system()

# ---------------- quests ----------------
func tick(delta: float) -> void:
	if beams.is_empty() or g.player == null:
		return
	acc += delta
	if acc < 0.25:
		return
	acc = 0.0
	var p: Vector3 = g.car.position if g.driving else g.player.position
	if not g.gq.in_garden(p):
		return
	var day := today()
	var water_open := found.size() >= WATER_NEED and water_day != day
	for i in SPOTS.size():
		var s: Array = SPOTS[i]
		var key := String(s[0])
		var is_new := not found.has(key)
		var needs_water := water_open and not is_new and String(watered.get(key,"")) != day
		var b: MeshInstance3D = beams[i]
		b.visible = is_new or needs_water
		if b.visible:
			(b.material_override as StandardMaterial3D).albedo_color = Color(1.0,0.82,0.25,0.3) if is_new else Color(0.3,0.75,1.0,0.3)
		if Vector2(p.x-float(s[2]),p.z-float(s[3])).length() > NEAR:
			continue
		if is_new:
			found[key] = true
			watered[key] = day
			_pay(FIND_PAY,FIND_XP,"%s discovered (%d of %d). %s" % [String(s[1]),found.size(),SPOTS.size(),String(s[4])])
			if found.size() >= SPOTS.size() and not all_paid:
				all_paid = true
				_pay(ALL_PAY,ALL_XP,"EXOTIC PLANT TRAIL complete: all %d plants found!" % SPOTS.size())
			if not dry:
				g._save_progress()
		elif needs_water:
			watered[key] = day
			var n := watered_today()
			if n >= WATER_NEED:
				water_day = day
				_pay(WATER_PAY,WATER_XP,"Exotic plants watered for today")
			elif not dry:
				g._show_toast("%s watered: %d of %d today." % [String(s[1]),n,WATER_NEED])
			if not dry:
				g._save_progress()

func watered_today() -> int:
	var day := today()
	var n := 0
	for k in watered:
		if String(watered[k]) == day:
			n += 1
	return n

func _pay(amount: int, xp: int, text: String) -> void:
	g.cash += amount
	if not g.legacy_rules:
		g.bonus_xp += xp
	if not dry:
		g._show_toast("%s  +$%d  +%d XP" % [text,amount,xp])
		g._feed_add("Exotic Trail: %s (+$%d)" % [text.get_slice(".",0),amount],"")
		g._play_coin()
		g._quick_fx(g.player.position+Vector3(0,1,0))
		g.toast_time = 9.0

func status() -> String:
	if found.size() < SPOTS.size():
		return "EXOTIC PLANT TRAIL: %d of %d plants found. Follow the golden beams in the Fruit Garden." % [found.size(),SPOTS.size()]
	if water_day == today():
		return "EXOTIC PLANT TRAIL: all found, and watered for today. Come back tomorrow."
	return "EXOTIC PLANT TRAIL: all found. Water %d plants today (%d done): follow the blue beams." % [WATER_NEED,watered_today()]

func save_state(file: ConfigFile) -> void:
	file.set_value("exotic","found",found.keys())
	file.set_value("exotic","all_paid",all_paid)
	file.set_value("exotic","water_day",water_day)
	file.set_value("exotic","watered",watered)

func load_state(file: ConfigFile) -> void:
	found = {}
	for k in file.get_value("exotic","found",[]):
		found[String(k)] = true
	all_paid = bool(file.get_value("exotic","all_paid",false))
	water_day = String(file.get_value("exotic","water_day",""))
	var w = file.get_value("exotic","watered",{})
	watered = w if w is Dictionary else {}

# ---------------- building ----------------
func A(kind: String, pos: Vector3, sc: Vector3, col: Color, rot := Vector3.ZERO) -> void:
	gd._add(kind,pos,sc,col,rot)

func T(c: Color, a := 0.08) -> Color:
	return gd._tint(c,a)

func R(a: float, b: float) -> float:
	return gd.rng.randf_range(a,b)

func _beam(p: Vector3) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var c := CylinderMesh.new()
	c.top_radius = 0.9
	c.bottom_radius = 0.9
	c.height = 16.0
	c.radial_segments = 10
	c.rings = 0
	mi.mesh = c
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_color = Color(1.0,0.82,0.25,0.3)
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	mi.material_override = m
	mi.position = p+Vector3(0,16.0,0)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	gd.root.add_child(mi)
	return mi

func _clearing(p: Vector3) -> void:
	# A round gravel floor with a stone edge and a ring of small tropical flowers.
	A("cyl",p+Vector3(0,0.02,0),Vector3(11.0,0.05,11.0),Color("d9c79a"))
	A("cyl",p+Vector3(0,0.03,0),Vector3(7.0,0.06,7.0),Color("7a5a3a"))
	var fc := [Color("ff5a8a"),Color("ffb02e"),Color("b06af0"),Color("ff3d3d"),Color("ffffff"),Color("ffe24a")]
	for i in 22:
		var a := float(i)*TAU/22.0
		var q := p+Vector3(cos(a)*5.3,0,sin(a)*5.3)
		A("sph",q+Vector3(0,0.28,0),Vector3(0.75,0.5,0.75),T(Color("3f8f3f"),0.1))
		A("tiny",q+Vector3(0,0.6,0),Vector3(0.36,0.36,0.36),fc[i % fc.size()])
		if i % 2 == 0:
			A("sph",p+Vector3(cos(a)*5.75,0.12,sin(a)*5.75),Vector3(0.6,0.3,0.5),T(Color("9a9a94"),0.06))

func _leaf(base: Vector3, yaw: float, tilt: float, length: float, width: float, col: Color) -> void:
	# A flat leaf from `base`, pointing along yaw and lifted by tilt (0 = flat, PI/2 = straight up).
	var d := Vector3(sin(yaw)*cos(tilt),sin(tilt),cos(yaw)*cos(tilt))
	A("box",base+d*length*0.5,Vector3(width,0.05,length),col,Vector3(-tilt,yaw,0))

func _p_rafflesia(p: Vector3) -> void:
	for k in 5:
		var a := float(k)*TAU/5.0
		var q := p+Vector3(sin(a),0,cos(a))*1.55
		A("sph",q+Vector3(0,0.42,0),Vector3(2.1,0.55,2.4),T(Color("c2301c"),0.05),Vector3(0,a,0))
		for j in 7:
			A("tiny",q+Vector3(R(-0.7,0.7),0.68,R(-0.8,0.8)),Vector3(0.22,0.1,0.22),Color("f6d9c0"))
	A("cyl",p+Vector3(0,0.55,0),Vector3(2.0,0.8,2.0),Color("7a1810"))
	A("cyl",p+Vector3(0,0.96,0),Vector3(1.5,0.06,1.5),Color("3a0a08"))
	for k in 9:
		var a2 := float(k)*TAU/9.0
		A("tiny",p+Vector3(sin(a2)*0.45,1.05,cos(a2)*0.45),Vector3(0.14,0.3,0.14),Color("e8a03a"))

func _p_titan(p: Vector3) -> void:
	A("cyl",p+Vector3(0,0.5,0),Vector3(0.9,1.0,0.9),Color("6a8a4a"))
	for k in 10:
		var a := float(k)*TAU/10.0
		_leaf(p+Vector3(0,0.9,0),a,0.95,2.3,1.25,T(Color("7a1f3c"),0.05))
		_leaf(p+Vector3(0,0.85,0),a+0.31,0.8,2.0,1.2,T(Color("7fa24c"),0.05))
	A("cyl",p+Vector3(0,3.0,0),Vector3(0.75,4.4,0.75),Color("e6cf78"))
	A("sph",p+Vector3(0,5.25,0),Vector3(0.75,0.9,0.75),Color("e6cf78"))

func _p_lily(p: Vector3) -> void:
	A("cyl",p+Vector3(0,0.07,0),Vector3(9.4,0.06,9.4),Color("3a9cc4"))
	A("cyl",p+Vector3(0,0.075,0),Vector3(6.0,0.06,6.0),Color("4fb4d8"))
	for k in 16:
		var a := float(k)*TAU/16.0
		A("sph",p+Vector3(cos(a)*4.75,0.18,sin(a)*4.75),Vector3(1.0,0.45,0.8),T(Color("8f8f88"),0.07),Vector3(0,a,0))
	var spots := [Vector2(0,0),Vector2(2.3,1.0),Vector2(-2.1,1.4),Vector2(-1.0,-2.4),Vector2(1.7,-2.2),Vector2(3.2,-0.8),Vector2(-3.1,-0.6)]
	for i in spots.size():
		var s: Vector2 = spots[i]
		var q := p+Vector3(s.x,0.14,s.y)
		var r := 2.2 if i == 0 else R(1.3,1.8)
		A("cyl",q,Vector3(r,0.06,r),T(Color("3f9a4a"),0.06))
		A("cyl",q+Vector3(0,0.05,0),Vector3(r*0.92,0.05,r*0.92),T(Color("58b85a"),0.05))
		if i % 2 == 0:
			for k in 6:
				var a2 := float(k)*TAU/6.0
				A("tiny",q+Vector3(sin(a2)*0.2,0.3,cos(a2)*0.2),Vector3(0.28,0.5,0.28),Color("ff9ac4"),Vector3(0.5*cos(a2),0,-0.5*sin(a2)))
			A("tiny",q+Vector3(0,0.42,0),Vector3(0.2,0.2,0.2),Color("ffe24a"))

func _p_bamboo(p: Vector3) -> void:
	for i in 16:
		var a := R(0.0,TAU)
		var rr := R(0.3,3.2)
		var q := p+Vector3(cos(a)*rr,0,sin(a)*rr)
		var lean := Vector3(R(-0.06,0.06),0,R(-0.06,0.06))
		var n: int = 4+int(gd.rng.randi() % 3)
		for k in n:
			var col := Color("7fb04a") if k % 2 == 0 else Color("6a9c3e")
			A("cyl",q+lean*float(k*k)+Vector3(0,0.8+1.6*float(k),0),Vector3(0.22,1.56,0.22),T(col,0.05))
			A("cyl",q+lean*float(k*k)+Vector3(0,1.6*float(k+1),0),Vector3(0.27,0.07,0.27),Color("4f7a30"))
		var top := q+lean*float(n*n)+Vector3(0,1.6*float(n),0)
		for k in 5:
			_leaf(top+Vector3(0,-R(0.2,1.6),0),R(0.0,TAU),R(-0.3,0.4),1.3,0.22,T(Color("5fae45"),0.1))

func _p_flytrap(p: Vector3) -> void:
	for i in 5:
		var a := float(i)*TAU/5.0+0.3
		var out := 0.0 if i == 0 else 2.0
		var h := 2.6 if i == 0 else R(1.2,1.9)
		var q := p+Vector3(sin(a),0,cos(a))*out
		A("cyl",q+Vector3(0,h*0.5,0),Vector3(0.22,h,0.22),Color("4f8f3a"))
		var top := q+Vector3(0,h+0.3,0)
		var s := 1.5 if i == 0 else 1.0
		for side: float in [-1.0,1.0]:
			A("sph",top+Vector3(0,0.28*side*s,0),Vector3(1.5*s,0.3*s,1.0*s),T(Color("5fb04a"),0.05),Vector3(0.38*side,a,0))
			A("sph",top+Vector3(0,0.2*side*s,0),Vector3(1.3*s,0.2*s,0.85*s),Color("d6304a"),Vector3(0.38*side,a,0))
			for k in 6:
				var u := (float(k)-2.5)*0.24*s
				A("tiny",top+Vector3(cos(a)*u,0.42*side*s,-sin(a)*u)+Vector3(sin(a),0,cos(a))*0.5*s,Vector3(0.07,0.32*s,0.07),Color("f2ffe0"))
	for k in 8:
		_leaf(p+Vector3(0,0.1,0),float(k)*TAU/8.0,0.25,1.6,0.5,T(Color("4f9a40"),0.08))

func _p_rainbow(p: Vector3) -> void:
	var bark := [Color("3fae9a"),Color("e8862e"),Color("8a5ac8"),Color("6fb84a"),Color("b83a52"),Color("3a8ad0"),Color("e8c23a")]
	for k in 7:
		var w := 1.15-0.09*float(k)
		A("cyl",p+Vector3(0,0.55+1.1*float(k),0),Vector3(w,1.12,w),bark[k])
		A("cyl",p+Vector3(R(-0.1,0.1),0.55+1.1*float(k),R(-0.1,0.1)),Vector3(w*1.03,0.4,w*0.6),bark[(k+3) % 7],Vector3(0,R(0.0,TAU),0))
	var top := p+Vector3(0,8.0,0)
	for k in 4:
		var a := float(k)*TAU/4.0
		var d := Vector3(sin(a),0,cos(a))
		A("cyl",top+d*1.1+Vector3(0,0.4,0),Vector3(0.3,2.6,0.3),bark[k],Vector3(0.9*cos(a),0,-0.9*sin(a)))
		A("sph",top+d*2.3+Vector3(0,1.3,0),Vector3(3.6,2.4,3.6),T(Color("4c9a4a"),0.08))
	A("sph",top+Vector3(0,2.2,0),Vector3(4.2,2.8,4.2),T(Color("5aa852"),0.06))

func _p_traveller(p: Vector3) -> void:
	A("cyl",p+Vector3(0,1.6,0),Vector3(0.6,3.2,0.6),Color("8a7350"))
	var top := p+Vector3(0,3.2,0)
	for k in 11:
		var t := (float(k)-5.0)/5.0
		var ang := t*1.25
		var d := Vector3(sin(ang),cos(ang),0)
		A("cyl",top+d*1.2,Vector3(0.14,2.4,0.14),Color("7fa850"),Vector3(0,0,-ang))
		A("box",top+d*3.6,Vector3(1.0,2.9,0.06),T(Color("4f9c44"),0.07),Vector3(0,0,-ang))
	for k in 6:
		_leaf(p+Vector3(0,0.1,0),float(k)*TAU/6.0,0.3,1.4,0.5,T(Color("4a8f3c"),0.08))

func _p_orchid(p: Vector3) -> void:
	var cols := [Color("c05ae8"),Color("ffffff"),Color("ff7ac0"),Color("8a3ad0"),Color("ffd0ea")]
	for side: float in [-1.0,1.0]:
		A("cyl",p+Vector3(2.4*side,1.5,0),Vector3(0.3,3.0,0.3),Color("6b4a30"))
	for k in 13:
		var a := PI*float(k)/12.0
		var q := p+Vector3(cos(a)*2.4,3.0+sin(a)*1.5,0)
		A("sph",q,Vector3(0.9,0.6,0.8),T(Color("3f8a3c"),0.08))
		for j in 4:
			A("tiny",q+Vector3(R(-0.35,0.35),R(-0.5,0.2),R(-0.45,0.45)),Vector3(0.3,0.3,0.14),cols[(k+j) % 5])
	for side: float in [-1.0,1.0]:
		for j in 9:
			A("tiny",p+Vector3(2.4*side+R(-0.25,0.25),0.5+0.3*float(j),R(-0.3,0.3)),Vector3(0.3,0.3,0.14),cols[j % 5])
	for k in 6:
		var a2 := float(k)*TAU/6.0
		var q2 := p+Vector3(cos(a2)*3.6,0,sin(a2)*3.6)
		A("cyl",q2+Vector3(0,0.5,0),Vector3(0.1,1.0,0.1),Color("5a8f44"))
		for j in 4:
			A("tiny",q2+Vector3(R(-0.15,0.15),0.6+0.2*float(j),R(-0.15,0.15)),Vector3(0.26,0.26,0.12),cols[(k+j) % 5])

func _saguaro(q: Vector3, h: float) -> void:
	var gr := T(Color("4f8a52"),0.05)
	A("cyl",q+Vector3(0,h*0.5,0),Vector3(0.8,h,0.8),gr)
	A("sph",q+Vector3(0,h,0),Vector3(0.8,0.8,0.8),gr)
	A("tiny",q+Vector3(0,h+0.42,0),Vector3(0.3,0.2,0.3),Color("ff7ab0"))
	for side: float in [-1.0,1.0]:
		var ay := h*R(0.35,0.55)
		var ah := h*R(0.3,0.42)
		A("cyl",q+Vector3(0.65*side,ay,0),Vector3(0.45,0.9,0.45),gr,Vector3(0,0,PI*0.5))
		A("cyl",q+Vector3(1.05*side,ay+ah*0.5,0),Vector3(0.5,ah,0.5),gr)
		A("sph",q+Vector3(1.05*side,ay+ah,0),Vector3(0.5,0.5,0.5),gr)

func _p_cactus(p: Vector3) -> void:
	A("cyl",p+Vector3(0,0.05,0),Vector3(8.0,0.06,8.0),Color("e2c98a"))
	_saguaro(p,4.2)
	_saguaro(p+Vector3(2.6,0,1.4),2.8)
	for i in 4:
		var a := float(i)*TAU/4.0+0.6
		var q := p+Vector3(cos(a)*2.9,0,sin(a)*2.9)
		if i % 2 == 0:
			for k in 9:
				_leaf(q+Vector3(0,0.1,0),float(k)*TAU/9.0,0.7,1.5,0.32,T(Color("5f9a8a"),0.06))
		else:
			A("sph",q+Vector3(0,0.5,0),Vector3(1.1,1.0,1.1),T(Color("5a9450"),0.05))
			for k in 5:
				A("tiny",q+Vector3(cos(float(k)*1.26)*0.2,1.02,sin(float(k)*1.26)*0.2),Vector3(0.18,0.14,0.18),Color("ffe24a"))
	for k in 7:
		A("sph",p+Vector3(R(-3.4,3.4),0.14,R(-3.4,3.4)),Vector3(R(0.4,0.8),0.3,R(0.4,0.7)),T(Color("a89a84"),0.06))

func _p_dragonblood(p: Vector3) -> void:
	A("cyl",p+Vector3(0,1.6,0),Vector3(1.1,3.2,1.1),Color("9a8f84"))
	var top := p+Vector3(0,3.2,0)
	for k in 12:
		var a := float(k)*TAU/12.0
		var d := Vector3(sin(a),0,cos(a))
		A("cyl",top+d*1.3+Vector3(0,1.0,0),Vector3(0.28,3.2,0.28),Color("8f847a"),Vector3(0.85*cos(a),0,-0.85*sin(a)))
	A("cyl",top+Vector3(0,2.4,0),Vector3(8.4,0.5,8.4),T(Color("3f7f4a"),0.04))
	A("sph",top+Vector3(0,2.7,0),Vector3(8.0,1.6,8.0),T(Color("4c9454"),0.04))
	A("tiny",p+Vector3(0.56,1.4,0),Vector3(0.14,0.9,0.14),Color("a01414"))

func _border_plant(q: Vector3, kind: int) -> void:
	match kind:
		0:      # bird of paradise
			for k in 5:
				_leaf(q,R(0.0,TAU),R(1.0,1.35),R(1.4,1.9),0.42,T(Color("3f8f48"),0.08))
			for k in 2:
				var o := Vector3(R(-0.3,0.3),R(1.3,1.7),R(-0.3,0.3))
				A("tiny",q+o,Vector3(0.16,0.5,0.16),Color("ff8a1e"),Vector3(0.6,R(0.0,TAU),0))
				A("tiny",q+o+Vector3(0,0.12,0),Vector3(0.1,0.34,0.1),Color("3a5ad8"),Vector3(-0.5,R(0.0,TAU),0))
		1:      # hibiscus bush
			A("sph",q+Vector3(0,0.6,0),Vector3(1.5,1.2,1.5),T(Color("3f8a3c"),0.08))
			var hc: Color = [Color("ff3d5a"),Color("ffd23a"),Color("ff7ab0")][int(gd.rng.randi() % 3)]
			for k in 5:
				var d: Vector3 = gd._dir()
				A("tiny",q+Vector3(d.x*0.7,0.6+absf(d.y)*0.55,d.z*0.7),Vector3(0.34,0.34,0.34),hc)
		2:      # giant fern
			for k in 9:
				_leaf(q+Vector3(0,0.15,0),float(k)*TAU/9.0+R(-0.1,0.1),R(0.35,0.6),R(1.3,1.8),0.4,T(Color("4fa04a"),0.1))
		_:      # torch ginger
			for k in 3:
				var o2 := Vector3(R(-0.3,0.3),0,R(-0.3,0.3))
				var h := R(1.4,2.0)
				A("cyl",q+o2+Vector3(0,h*0.5,0),Vector3(0.09,h,0.09),Color("4f8f3a"))
				A("tiny",q+o2+Vector3(0,h+0.1,0),Vector3(0.36,0.5,0.36),Color("e8284a"))
				A("tiny",q+o2+Vector3(0,h+0.36,0),Vector3(0.22,0.3,0.22),Color("ff8aa0"))
				_leaf(q+o2+Vector3(0,h*0.5,0),R(0.0,TAU),0.7,1.0,0.3,T(Color("4a9440"),0.08))

func _borders() -> void:
	var n := 0
	for x: float in [-77.0,-52.0,53.0,77.0]:
		var z := 113.0
		while z < 240.0:
			for side: float in [-1.0,1.0]:
				var q := Vector3(x+2.3*side,0.02,z+R(-0.6,0.6))
				if gd._ok(q.x,q.z,0.4):
					_border_plant(q,n % 4)
					n += 1
			z += 5.0
	for x0: float in [-100.0,19.0]:
		var x := x0
		while x < x0+82.0:
			for side: float in [-1.0,1.0]:
				var q := Vector3(x+R(-0.6,0.6),0.02,176.0+2.3*side)
				if gd._ok(q.x,q.z,0.4):
					_border_plant(q,n % 4)
					n += 1
			x += 5.0
