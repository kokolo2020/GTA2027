extends RefCounted
# v0.88 THE POLICE TRAINING RANGE. A second building you can walk into: an indoor course with cover, crates and rails.
# Pay the fee, then you have two minutes and 30 shots to find and hit 20 targets with the cure gun. Some pop up for a
# moment, some ride rails, some are small and far away, and four blue ones must NOT be hit (5 seconds off each).
# The layout changes every day and is the same for every player. Medals: bronze 12 hits, silver all 20, gold all 20
# with 20 seconds left. A run is played in the first-person view so you aim with the cross in the middle of the screen.
# Entry: the doorway beside the Police Station in the Civic Center, or Menu > GO > Shooting range.
# The hall is built far from the city (like the Roastery). State is saved in the "range_in" section.

const C := Vector3(-14000,300,-1500)
const W := 30.0
const D := 23.0
const H := 6.0
const FEE := 2000
const RUN_TIME := 120.0
const SHOTS := 30
const NEED := 20
const BRONZE := 12
const GOLD_LEFT := 20.0
const TIER_PAY := [0,4000,10000,20000]      # total you can earn in a day by reaching none, bronze, silver, gold
const TIER_XP := [0,60,150,300]
const TIER_NAME := ["no medal","BRONZE","SILVER","GOLD"]
const REPEAT_PAY := 1000
const PENALTY := 5.0
const FIRE_CD := 0.28
const POP_UP := 2.4
const POP_CYCLE := 5.6
const DOOR_AT := Vector3(-66.0,0,42.4)   # on the pavement beside the Police Station
const START := Vector3(0,0,7.3)
const MAT := Vector3(0,0,10.6)

# cover: [position, size, colour, yaw]
const COVER := [
	[Vector3(-8,1.1,-1),Vector3(3.2,2.2,0.3),"8d949c",0.0],[Vector3(6,1.1,-3),Vector3(3.2,2.2,0.3),"8d949c",1.5708],
	[Vector3(0,1.1,-6),Vector3(3.6,2.2,0.3),"8d949c",0.0],[Vector3(-10,1.1,-7),Vector3(3.2,2.2,0.3),"8d949c",1.5708],
	[Vector3(10,1.1,2),Vector3(3.2,2.2,0.3),"8d949c",0.0],[Vector3(-3,1.1,2.5),Vector3(3.0,2.2,0.3),"8d949c",1.5708],
]
# crate stacks: [position on the floor, how many high]
const CRATES := [[Vector3(-12,0,3),1],[Vector3(-5,0,-3.5),1],[Vector3(3,0,0.5),1],[Vector3(8,0,-7),2],[Vector3(12,0,-2),1],[Vector3(-1,0,-9.5),2],[Vector3(-13,0,-9),1],[Vector3(13,0,-9.5),2]]
const BARRELS := [Vector3(5,0,4),Vector3(-9,0,4.5),Vector3(1,0,-2.5)]
const S_STATIC := [Vector3(-8,1.3,-1.4),Vector3(6.4,1.6,-3),Vector3(0,1.2,-6.4),Vector3(-10.4,1.5,-7),Vector3(10,1.4,1.6),Vector3(-3.4,1.2,2.5),Vector3(-14.6,1.8,-4),Vector3(14.6,1.6,-5.5),Vector3(-6,0.5,-10.9),Vector3(7,0.5,-10.9),Vector3(-14.5,0.6,5),Vector3(14.5,2.6,4)]
const S_POP := [Vector3(-12,1.7,3),Vector3(-5,1.7,-3.5),Vector3(3,1.7,0.5),Vector3(8,2.9,-7),Vector3(12,1.7,-2),Vector3(-1,2.9,-9.5),Vector3(-13,1.7,-9),Vector3(13,2.9,-9.5),Vector3(5,1.55,4),Vector3(1,1.55,-2.5)]
# rails: [centre, direction, half length, speed in m/s]
const S_MOVE := [[Vector3(-6,2.2,-10.8),Vector3(1,0,0),5.0,2.2],[Vector3(7,2.2,-10.8),Vector3(1,0,0),5.0,3.0],[Vector3(0,3.2,-4),Vector3(1,0,0),6.0,2.6],[Vector3(-14.5,1.8,-2),Vector3(0,0,1),4.0,2.0],
	[Vector3(14.5,2.4,0),Vector3(0,0,1),4.0,3.2],[Vector3(0,0.5,-8),Vector3(1,0,0),7.0,3.6],[Vector3(0,4.2,1),Vector3(1,0,0),5.0,1.8],[Vector3(0,1.4,-2),Vector3(0,0,1),3.0,2.4]]
const S_FAR := [Vector3(-12,5.2,-11.0),Vector3(-4,5.4,-11.0),Vector3(4,5.3,-11.0),Vector3(12,5.2,-11.0),Vector3(-14.7,4.8,-8),Vector3(14.7,4.9,-9),Vector3(-9,5.4,-2),Vector3(9,5.4,-5)]

var g
var root: Node3D
var door: Node3D
var armed := true
var mats := {}
var t := 0.0
var was_in := false

var day := ""
var tier_day := 0                # best medal today (0 none .. 3 gold)
var gold_day := ""               # the day you last won gold (boss damage bonus that day)
var best_left := -1.0            # most seconds ever left after hitting all 20
var runs := 0
var test_day := ""

var on := false
var time_left := 0.0
var shots := 0
var hits := 0
var targets: Array = []
var cd := 0.0
var prev_view := -1
var result := ""                 # text of the last run, shown on the card
var key_was := false
var flash := 0.0

var layer: CanvasLayer
var hud: Label
var hud_box: PanelContainer
var cross: Control
var fire_btn: Button
var card: PanelContainer
var card_col: VBoxContainer
var card_key := ""
var board: Label3D

func _init(main) -> void:
	g = main

func live() -> bool:
	return test_day != "" or OS.get_cmdline_user_args().is_empty()

func today() -> String:
	return test_day if test_day != "" else Time.get_date_string_from_system()

func day_num(d: String) -> int:
	return int(Time.get_unix_time_from_datetime_string(d+"T00:00:00")/86400.0)

func gold_today() -> bool:
	return gold_day != "" and gold_day == today()

# ---------------- building helpers ----------------

func m(col: Color, rough := 0.7, metal := 0.0, emit := 0.0) -> StandardMaterial3D:
	var key := "%s/%.2f/%.2f/%.2f" % [col.to_html(true),rough,metal,emit]
	if mats.has(key):
		return mats[key]
	var mat := StandardMaterial3D.new()
	mat.albedo_color = col
	mat.roughness = rough
	mat.metallic = metal
	if col.a < 0.99:
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	if emit > 0.0:
		mat.emission_enabled = true
		mat.emission = col
		mat.emission_energy_multiplier = emit
	mats[key] = mat
	return mat

func bx(pos: Vector3, size: Vector3, mat: Material, parent: Node3D = null, yaw := 0.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = mat
	mi.position = pos
	mi.rotation.y = yaw
	(parent if parent != null else root).add_child(mi)
	return mi

func cyl(pos: Vector3, r_top: float, r_bot: float, h: float, mat: Material, parent: Node3D = null) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = r_top
	cm.bottom_radius = r_bot
	cm.height = h
	cm.radial_segments = 20
	mi.mesh = cm
	mi.material_override = mat
	mi.position = pos
	(parent if parent != null else root).add_child(mi)
	return mi

func solid(pos: Vector3, size: Vector3, yaw := 0.0) -> void:
	var body := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = size
	cs.shape = bs
	body.position = pos
	body.rotation.y = yaw
	body.add_child(cs)
	root.add_child(body)

func quad(pos: Vector3, size: Vector2, yaw: float, mat: Material, tilt := 0.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var qm := QuadMesh.new()
	qm.size = size
	mi.mesh = qm
	mi.material_override = mat
	mi.position = pos
	mi.rotation = Vector3(tilt,yaw,0)
	root.add_child(mi)
	return mi

func tex_mat(kind: String, tint: Color, rough: float) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = tint
	mat.roughness = rough
	g._real_setup(mat,kind,tint)
	return mat

func label3(text: String, pos: Vector3, size: int, col: Color, yaw := 0.0, px := 0.005, parent: Node3D = null) -> Label3D:
	var lb := Label3D.new()
	lb.text = text
	lb.font_size = size
	lb.pixel_size = px
	lb.modulate = col
	lb.outline_size = 8
	lb.outline_modulate = Color(0,0,0,0.7)
	lb.position = pos
	lb.rotation.y = yaw
	(parent if parent != null else root).add_child(lb)
	return lb

func shadow(pos: Vector3, size: Vector2) -> void:
	var mi := MeshInstance3D.new()
	var qm := QuadMesh.new()
	qm.size = size
	mi.mesh = qm
	var mat: StandardMaterial3D = mats.get("shadow")
	if mat == null:
		mat = StandardMaterial3D.new()
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		var gr := Gradient.new()
		gr.set_color(0,Color(0.02,0.02,0.03,0.45))
		gr.set_color(1,Color(0.02,0.02,0.03,0.0))
		var gt := GradientTexture2D.new()
		gt.gradient = gr
		gt.fill = GradientTexture2D.FILL_RADIAL
		gt.fill_from = Vector2(0.5,0.5)
		gt.fill_to = Vector2(1.0,0.5)
		gt.width = 64
		gt.height = 64
		mat.albedo_texture = gt
		mats["shadow"] = mat
	mi.material_override = mat
	mi.position = Vector3(pos.x,0.03,pos.z)
	mi.rotation.x = -PI/2.0
	root.add_child(mi)

# ---------------- the doorway beside the Police Station ----------------

func build_door() -> void:
	if door != null:
		return
	door = Node3D.new()
	door.name = "RangeDoor"
	door.position = DOOR_AT
	door.rotation.y = PI          # the front faces the street
	g.add_child(door)
	var conc := tex_mat("concrete",Color("9aa3ad"),0.9)
	var steel := m(Color("2c3540"),0.45,0.5)
	bx(Vector3(-1.75,1.7,0),Vector3(1.3,3.4,0.5),conc,door)
	bx(Vector3(1.75,1.7,0),Vector3(1.3,3.4,0.5),conc,door)
	bx(Vector3(0,3.15,0),Vector3(4.8,0.7,0.55),conc,door)
	bx(Vector3(-1.05,1.3,0.05),Vector3(0.14,2.6,0.55),steel,door)
	bx(Vector3(1.05,1.3,0.05),Vector3(0.14,2.6,0.55),steel,door)
	bx(Vector3(0,2.62,0.05),Vector3(2.24,0.14,0.55),steel,door)
	bx(Vector3(0,1.3,-0.05),Vector3(2.0,2.6,0.06),m(Color("bfe2ff"),0.4,0.0,1.5),door)
	bx(Vector3(0,3.75,0.22),Vector3(4.4,0.55,0.08),m(Color("12203a"),0.6),door)
	bx(Vector3(0,0.03,1.2),Vector3(2.0,0.05,1.3),m(Color("f2c230"),0.9),door)
	label3("POLICE TRAINING RANGE",Vector3(0,3.75,0.28),52,Color("cfe2ff"),0.0,0.005,door)
	label3("20 targets  ·  2 minutes  ·  $%d a run" % FEE,Vector3(0,3.1,0.32),32,Color("ffe9a8"),0.0,0.005,door)

# ---------------- the hall ----------------

func build() -> void:
	if root != null:
		return
	root = Node3D.new()
	root.name = "RangeInside"
	root.position = C
	g.add_child(root)
	var hw := W*0.5
	var hd := D*0.5
	bx(Vector3(0,-0.25,0),Vector3(W+10.0,0.5,D+10.0),tex_mat("concrete",Color("c9ced4"),0.85))
	solid(Vector3(0,-0.25,0),Vector3(W+10.0,0.5,D+10.0))
	# lane lines on the floor
	for k in 5:
		bx(Vector3(-12.0+float(k)*6.0,0.012,-2.5),Vector3(0.12,0.02,16.0),m(Color("f2c230"),0.7))
		label3(str(k+1),Vector3(-12.0+float(k)*6.0,4.2,-hd+0.06),160,Color("f2c230"),0.0,0.006)
	var wall := tex_mat("concrete",Color("b9c0c8"),0.9)
	var lower := m(Color("2b3644"),0.7)
	quad(Vector3(0,H*0.5,-hd),Vector2(W,H),0.0,m(Color("24282d"),0.95))
	quad(Vector3(0,H*0.5,hd),Vector2(W,H),PI,wall)
	quad(Vector3(-hw,H*0.5,0),Vector2(D,H),PI/2.0,wall)
	quad(Vector3(hw,H*0.5,0),Vector2(D,H),-PI/2.0,wall)
	var top_q := quad(Vector3(0,H,0),Vector2(W,D),0.0,m(Color("1d2126"),0.9),PI/2.0)
	top_q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_DOUBLE_SIDED
	quad(Vector3(0,0.65,hd-0.01),Vector2(W,1.3),PI,lower)
	quad(Vector3(-hw+0.01,0.65,0),Vector2(D,1.3),PI/2.0,lower)
	quad(Vector3(hw-0.01,0.65,0),Vector2(D,1.3),-PI/2.0,lower)
	var stripe := m(Color("f2c230"),0.6)
	quad(Vector3(0,1.36,hd-0.012),Vector2(W,0.12),PI,stripe)
	quad(Vector3(-hw+0.012,1.36,0),Vector2(D,0.12),PI/2.0,stripe)
	quad(Vector3(hw-0.012,1.36,0),Vector2(D,0.12),-PI/2.0,stripe)
	for wp in [[Vector3(0,H*0.5,-hd-0.3),Vector3(W+1.0,H,0.6)],[Vector3(0,H*0.5,hd+0.3),Vector3(W+1.0,H,0.6)],[Vector3(-hw-0.3,H*0.5,0),Vector3(0.6,H,D+1.0)],[Vector3(hw+0.3,H*0.5,0),Vector3(0.6,H,D+1.0)],[Vector3(0,H+0.2,0),Vector3(W,0.3,D)]]:
		solid(wp[0],wp[1])
	# strip lights and a few real lights
	for lx: float in [-10.0,0.0,10.0]:
		for lz: float in [-7.0,1.0,8.5]:
			bx(Vector3(lx,H-0.12,lz),Vector3(4.0,0.08,0.3),m(Color("eef4ff"),0.4,0.0,2.6))
	for lp in [Vector3(-9,4.6,-6),Vector3(9,4.6,-6),Vector3(0,4.6,-1),Vector3(-9,4.6,3),Vector3(9,4.6,3),Vector3(0,4.2,9)]:
		var ol := OmniLight3D.new()
		ol.light_color = Color("e6efff")
		ol.light_energy = 1.9
		ol.omni_range = 15.0
		ol.omni_attenuation = 1.2
		ol.shadow_enabled = false
		ol.position = lp
		root.add_child(ol)
	course()
	lobby(hd)

func course() -> void:
	for cv in COVER:
		var p: Vector3 = cv[0]
		var s: Vector3 = cv[1]
		bx(p,s,tex_mat("concrete",Color(String(cv[2])),0.9),null,float(cv[3]))
		bx(p+Vector3(0,s.y*0.5+0.03,0),Vector3(s.x+0.06,0.06,s.z+0.08),m(Color("f2c230"),0.6),null,float(cv[3]))
		solid(p,s,float(cv[3]))
		shadow(p,Vector2(4.2,2.2) if is_zero_approx(float(cv[3])) else Vector2(2.2,4.2))
	var woods := [Color("b98a55"),Color("a67a48"),Color("c59960")]
	for ci in CRATES.size():
		var cp: Vector3 = CRATES[ci][0]
		var n := int(CRATES[ci][1])
		for k in n:
			var c := bx(cp+Vector3(0,0.6+float(k)*1.2,0),Vector3(1.2,1.2,1.2),m(woods[(ci+k) % 3],0.8),null,0.18*float((ci*3+k) % 5)-0.3)
			for e: float in [-0.56,0.56]:
				bx(Vector3(e,0,0.61),Vector3(0.1,1.2,0.03),m(Color("7a5a36"),0.8),c)
				bx(Vector3(0,e,0.61),Vector3(1.2,0.1,0.03),m(Color("7a5a36"),0.8),c)
		solid(cp+Vector3(0,0.6*float(n),0),Vector3(1.3,1.2*float(n),1.3))
		shadow(cp,Vector2(2.4,2.4))
	for bi in BARRELS.size():
		var bp: Vector3 = BARRELS[bi]
		for k in 2:
			var q := bp+Vector3(float(k)*0.75-0.37,0,0.12*float(k))
			cyl(q+Vector3(0,0.55,0),0.33,0.33,1.1,m(Color("b23b32") if (bi+k) % 2 == 0 else Color("2f5f9e"),0.5,0.3))
			cyl(q+Vector3(0,1.11,0),0.34,0.34,0.03,m(Color("1d2126"),0.5,0.4))
		solid(bp+Vector3(0,0.55,0.06),Vector3(1.5,1.1,0.8))
		shadow(bp,Vector2(2.4,1.8))
	# rails the moving targets ride on
	for r in S_MOVE:
		var rc: Vector3 = r[0]
		var ax: Vector3 = r[1]
		var half := float(r[2])+0.5
		var sz := Vector3(half*2.0,0.06,0.06) if absf(ax.x) > 0.5 else Vector3(0.06,0.06,half*2.0)
		bx(rc+Vector3(0,0.5,0),sz,m(Color("3a424c"),0.4,0.7))

func lobby(hd: float) -> void:
	# The waiting area by the door: a counter with the range officer, the rules board, a bench and lockers.
	var steel := m(Color("3a424c"),0.4,0.6)
	for sx: float in [-1.0,1.0]:
		bx(Vector3(sx*8.6,0.55,6.6),Vector3(12.8,1.1,0.25),m(Color("2b3644"),0.7))
		bx(Vector3(sx*8.6,1.13,6.6),Vector3(12.8,0.06,0.35),m(Color("f2c230"),0.6))
		solid(Vector3(sx*8.6,0.6,6.6),Vector3(12.8,1.2,0.3))
	bx(Vector3(7.5,0.52,9.3),Vector3(4.0,1.04,0.8),m(Color("2b3644"),0.6))
	bx(Vector3(7.5,1.07,9.3),Vector3(4.2,0.06,1.0),m(Color("c9cdd2"),0.3,0.5))
	solid(Vector3(7.5,0.6,9.3),Vector3(4.2,1.2,1.0))
	shadow(Vector3(7.5,0,9.3),Vector2(5.0,2.0))
	for k in 6:
		bx(Vector3(-13.6+float(k)*0.72,1.0,hd-0.3),Vector3(0.66,2.0,0.5),m(Color("3f6f73") if k % 2 == 0 else Color("35606a"),0.5,0.3))
	solid(Vector3(-11.8,1.0,hd-0.3),Vector3(4.5,2.0,0.6))
	bx(Vector3(-8.0,0.45,9.6),Vector3(2.6,0.08,0.5),m(Color("7a5536"),0.5))
	for sx: float in [-1.1,1.1]:
		bx(Vector3(-8.0+sx,0.22,9.6),Vector3(0.08,0.44,0.44),steel)
	solid(Vector3(-8.0,0.25,9.6),Vector3(2.6,0.5,0.5))
	bx(Vector3(0,0.035,MAT.z),Vector3(1.9,0.03,1.1),m(Color("f2c230"),0.9))
	label3("EXIT",Vector3(0,3.0,hd-0.1),44,Color("ffe9a8"),PI,0.004)
	bx(Vector3(-5.2,2.3,hd-0.06),Vector3(5.6,2.2,0.06),m(Color("12203a"),0.8))
	board = label3("",Vector3(-5.2,2.3,hd-0.11),30,Color("eaf2ff"),PI,0.0042)
	bx(Vector3(START.x,0.02,START.z),Vector3(2.6,0.03,1.2),m(Color("3ddc84"),0.6,0.0,0.6))
	label3("START",Vector3(START.x,2.9,6.6),72,Color("7bd88f"),0.0,0.005)
	var look := {"Shirt":Color("1f3b6e"),"Pants":Color("1c2330"),"Skin":Color("c99a72"),"Hair":Color("1c1410"),"Shoes":Color("1a1a1a"),"Eye":Color("1c1c22")}
	var person: Dictionary = g._make_person(root,1,look)
	if not person.is_empty():
		var pr: Node3D = person["root"]
		pr.position = Vector3(7.5,0,10.1)
		pr.rotation.y = 0.0
		var lb := label3("Range officer",Vector3(0,2.15,0),40,Color("ffe9a8"),0.0,0.005,pr)
		lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED

func board_text() -> String:
	var lines: Array = []
	lines.append("TRAINING RANGE")
	lines.append("%d targets  ·  %d seconds  ·  %d shots" % [NEED,int(RUN_TIME),SHOTS])
	lines.append("Blue targets are friends: -%d s each" % int(PENALTY))
	lines.append("BRONZE %d hits   SILVER all %d   GOLD all with %d s left" % [BRONZE,NEED,int(GOLD_LEFT)])
	lines.append("Today: %s     Best ever: %s" % [TIER_NAME[tier_day],("%d s left" % int(best_left)) if best_left >= 0.0 else "not cleared yet"])
	lines.append("New layout every day. Gold = +10% boss damage today.")
	return "\n".join(PackedStringArray(lines))

# ---------------- targets ----------------

func make_target(kind: String, friendly: bool, r: float) -> Node3D:
	var n := Node3D.new()
	root.add_child(n)
	var a := Color("d8342c") if not friendly else Color("2f6fd0")
	var w := Color("f4f4f0")
	var rings := [[1.0,w],[0.74,a],[0.48,w],[0.22,a]]
	for i in rings.size():
		var mi := cyl(Vector3(0,0,0.012*float(i)),r*float(rings[i][0]),r*float(rings[i][0]),0.03,m(rings[i][1],0.6,0.0,0.35),n)
		mi.rotation.x = PI/2.0
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	bx(Vector3(0,0,-0.03),Vector3(r*2.1,r*2.1,0.03),m(Color("1d2126"),0.7),n)
	if friendly:
		for rot: float in [0.785,-0.785]:
			var bar := bx(Vector3(0,0,0.07),Vector3(r*1.5,r*0.22,0.02),m(Color("f4f4f0"),0.6,0.0,0.6),n)
			bar.rotation.z = rot
	if kind == "static" or kind == "far":
		bx(Vector3(0,-r-0.25,-0.04),Vector3(0.05,0.5,0.05),m(Color("3a424c"),0.4,0.6),n)
	elif kind == "move":
		bx(Vector3(0,r+0.22,-0.04),Vector3(0.04,0.5,0.04),m(Color("3a424c"),0.4,0.6),n)
	return n

func pick(rng: RandomNumberGenerator, n: int, count: int) -> Array:
	var idx: Array = []
	for i in n:
		idx.append(i)
	for i in range(n-1,0,-1):
		var j := rng.randi_range(0,i)
		var tmp = idx[i]
		idx[i] = idx[j]
		idx[j] = tmp
	return idx.slice(0,count)

func spawn_targets() -> void:
	clear_targets()
	var rng := RandomNumberGenerator.new()
	rng.seed = day_num(today())*7919+13
	var st := pick(rng,S_STATIC.size(),8)       # 6 real + 2 friendly
	var pp := pick(rng,S_POP.size(),7)          # 5 real + 2 friendly
	var mv := pick(rng,S_MOVE.size(),5)
	var fr := pick(rng,S_FAR.size(),4)
	for k in st.size():
		add_target("static",S_STATIC[int(st[k])],k >= 6,0.34,rng)
	for k in pp.size():
		add_target("pop",S_POP[int(pp[k])],k >= 5,0.36,rng)
	for k in mv.size():
		var r: Array = S_MOVE[int(mv[k])]
		var d := add_target("move",r[0],false,0.33,rng)
		d["axis"] = r[1]
		d["amp"] = float(r[2])
		d["w"] = float(r[3])/float(r[2])
	for k in fr.size():
		add_target("far",S_FAR[int(fr[k])],false,0.21,rng)

func add_target(kind: String, pos: Vector3, friendly: bool, r: float, rng: RandomNumberGenerator) -> Dictionary:
	var d := {"kind":kind,"base":pos,"pos":pos,"friendly":friendly,"r":r,"alive":true,"up":1.0,"ph":rng.randf()*TAU,"node":make_target(kind,friendly,r)}
	(d["node"] as Node3D).position = pos
	targets.append(d)
	return d

func clear_targets() -> void:
	for d in targets:
		var n = d.get("node")
		if n != null and is_instance_valid(n):
			(n as Node3D).queue_free()
	targets = []

func move_targets(delta: float) -> void:
	var cam: Vector3 = g.camera.global_position-C
	for d in targets:
		var n: Node3D = d["node"]
		if not is_instance_valid(n):
			continue
		if not bool(d["alive"]):
			n.scale = n.scale.move_toward(Vector3(0.01,0.01,0.01),delta*6.0)
			n.visible = n.scale.x > 0.03
			continue
		var p: Vector3 = d["base"]
		if String(d["kind"]) == "move":
			p += (d["axis"] as Vector3)*float(d["amp"])*sin(t*float(d["w"])+float(d["ph"]))
		elif String(d["kind"]) == "pop":
			var c := fmod(t+float(d["ph"]),POP_CYCLE)
			var want := 1.0 if c < POP_UP else 0.0
			d["up"] = move_toward(float(d["up"]),want,delta*5.0)
			p.y -= (1.0-float(d["up"]))*0.9
			n.scale = Vector3.ONE*maxf(0.02,float(d["up"]))
			n.visible = float(d["up"]) > 0.05
		d["pos"] = p
		n.position = p
		n.rotation.y = atan2(cam.x-p.x,cam.z-p.z)

# ---------------- coming and going ----------------

func inside() -> bool:
	if g.player == null or root == null:
		return false
	var p: Vector3 = g.player.position-C
	return absf(p.x) < W*0.5+3.0 and absf(p.z) < D*0.5+3.0 and absf(p.y) < 30.0

func go() -> void:
	if g.player == null or g.paris == null or (g.paris.list as Array).is_empty():
		return
	if inside():
		leave()
		return
	if g.driving or int(g.seat_id) >= 0:
		g._show_toast("Get out of your vehicle or seat first.")
		return
	build()
	g.paris.list[0].move_player(C+Vector3(0,0.9,9.4))
	g.player.rotation.y = 0.0
	g.cam_yaw = 0.0
	armed = false
	g._refresh_hud()

func leave() -> void:
	if g.player == null or (g.paris.list as Array).is_empty():
		return
	if on:
		end_run("left")
	g.paris.list[0].move_player(DOOR_AT+Vector3(0,0.9,-2.6))
	armed = false
	g._refresh_hud()

# ---------------- a run ----------------

func start_run() -> void:
	if on or not inside():
		return
	if day != today():
		day = today()
		tier_day = 0
	if live():
		if int(g.cash) < FEE:
			g._show_toast("A run costs %s. You have %s." % [g._money(FEE),g._money(int(g.cash))])
			return
		g.cash -= FEE
	runs += 1
	on = true
	time_left = RUN_TIME
	shots = SHOTS
	hits = 0
	cd = 0.4
	result = ""
	spawn_targets()
	prev_view = int(g.walk_view)
	g.walk_view = 3
	g.look_pitch = 0.0
	g._apply_view()
	g.player.rotation.y = 0.0
	g._play_coin()
	g._show_toast("GO! %d targets, %d shots. Aim with the cross and tap FIRE. Blue targets are friends: do not hit them." % [NEED,SHOTS])
	g._refresh_hud()
	card_key = ""

func fire() -> void:
	if not on or cd > 0.0 or shots <= 0 or g.paused:
		return
	cd = FIRE_CD
	shots -= 1
	flash = 0.12
	var cam: Camera3D = g.camera
	var i := shoot_ray(cam.global_position,-cam.global_basis.z)
	if i >= 0:
		hit_target(i)
	if hits >= NEED:
		end_run("clear")
	elif shots <= 0:
		end_run("shots")

func shoot_ray(from: Vector3, dir: Vector3) -> int:
	# The target the shot hits (-1 = a miss). A little aim help on phones; walls and crates block shots.
	var dn := dir.normalized()
	var assist := 1.35 if (OS.has_feature("android") or OS.has_feature("web")) else 1.1
	var best := -1
	var bt := 1e9
	for i in targets.size():
		var d: Dictionary = targets[i]
		if not bool(d["alive"]) or float(d["up"]) < 0.6:
			continue
		var v: Vector3 = C+(d["pos"] as Vector3)-from
		var along := v.dot(dn)
		if along <= 0.3 or along >= bt:
			continue
		if (v-dn*along).length() > float(d["r"])*assist:
			continue
		var q := PhysicsRayQueryParameters3D.create(from,from+dn*(along-0.25),1)
		var skip: Array[RID] = [g.player.get_rid()]
		q.exclude = skip
		if not g.get_world_3d().direct_space_state.intersect_ray(q).is_empty():
			continue
		best = i
		bt = along
	return best

func hit_target(i: int) -> void:
	var d: Dictionary = targets[i]
	d["alive"] = false
	if bool(d["friendly"]):
		time_left = maxf(0.0,time_left-PENALTY)
		g._show_toast("That was a friend! -%d seconds." % int(PENALTY))
	else:
		hits += 1
		g._play_coin()

func medal(h: int, left: float) -> int:
	if h >= NEED:
		return 3 if left >= GOLD_LEFT else 2
	return 1 if h >= BRONZE else 0

func end_run(why: String) -> void:
	if not on:
		return
	on = false
	var left := maxf(0.0,time_left)
	var tier := medal(hits,left) if why != "left" else 0
	if why != "left" and g.round_day != null:
		g.round_day.mark("range")
	var pay := 0
	var xp := 0
	if tier > tier_day:
		pay = int(TIER_PAY[tier])-int(TIER_PAY[tier_day])
		xp = int(TIER_XP[tier])-int(TIER_XP[tier_day])
		tier_day = tier
	elif tier >= 2:
		pay = REPEAT_PAY
	if tier == 3:
		gold_day = today()
	if hits >= NEED and left > best_left:
		best_left = left
	if live() and pay > 0:
		g.cash += pay
		if not g.legacy_rules:
			g.bonus_xp += xp
	var head := {"clear":"ALL %d TARGETS DOWN with %d s left!" % [NEED,int(left)],"time":"TIME'S UP.","shots":"OUT OF SHOTS.","left":"Run abandoned."}
	result = "%s\n%d of %d targets  ·  %s%s" % [String(head.get(why,"")),hits,NEED,TIER_NAME[tier],("  ·  +%s%s" % [g._money(pay),(" and %d XP" % xp) if xp > 0 else ""]) if pay > 0 else ""]
	if tier == 3:
		result += "\nGOLD: your boss damage is +10% for the rest of today."
		g._feed_add("Gold medal at the Police Training Range","")
	clear_targets()
	if prev_view >= 0:
		g.walk_view = prev_view
		g.look_pitch = 0.0
		g._apply_view()
	prev_view = -1
	if why != "left":
		g._show_toast(result.replace("\n","  "))
		g._play_coin()
	if board != null and is_instance_valid(board):
		board.text = board_text()
	g._refresh_hud()
	if test_day == "" and live():
		g._save_progress()
	card_key = ""

# ---------------- every frame ----------------

func tick(delta: float) -> void:
	if g.player == null:
		return
	t += delta
	if door == null:
		build_door()
	var p: Vector3 = g.player.position
	if not inside():
		var dd := Vector2(p.x-DOOR_AT.x,p.z-DOOR_AT.z).length()
		if dd > 3.5:
			armed = true
		elif dd < 1.3 and armed and absf(p.y-DOOR_AT.y) < 3.0 and not g.driving and not g.paused:
			go()
			return
		if was_in:
			was_in = false
			if on:
				end_run("left")
		if layer != null:
			layer.visible = false
		return
	if not was_in:
		was_in = true
		if day != today():
			day = today()
			tier_day = 0
		if board != null:
			board.text = board_text()
		g._show_toast("POLICE TRAINING RANGE. Step on the green START line: %d targets, 2 minutes, %s a run. Today's layout is new." % [NEED,g._money(FEE)])
	var lp := p-C
	var on_mat := Vector2(lp.x-MAT.x,lp.z-MAT.z).length() < 0.8
	if not on_mat and lp.z < 9.0:
		armed = true
	elif on_mat and armed and not g.paused:
		leave()
		return
	build_ui()
	layer.visible = not g.paused
	var near_start := Vector2(lp.x-START.x,lp.z-START.z).length() < 1.7
	if on:
		cd = maxf(0.0,cd-delta)
		flash = maxf(0.0,flash-delta)
		time_left -= delta
		move_targets(delta)
		var key := Input.is_key_pressed(KEY_F)
		if key and not key_was:
			fire()
		key_was = key
		if on and time_left <= 0.0:
			time_left = 0.0
			end_run("time")
	hud_box.visible = on
	cross.visible = on
	fire_btn.visible = on
	if on:
		hud.text = "%d:%02d     TARGETS %d/%d     SHOTS %d" % [int(time_left)/60,int(time_left) % 60,hits,NEED,shots]
		hud.add_theme_color_override("font_color",Color("ff8a7a") if time_left < 20.0 else Color("fff5dc"))
		cross.modulate = Color("ffd23f") if flash > 0.0 else Color(1,1,1,0.9)
		var vs: Vector2 = g.get_viewport().get_visible_rect().size
		hud_box.reset_size()
		hud_box.position = Vector2(vs.x*0.5-hud_box.size.x*0.5,186.0)
		cross.position = vs*0.5
		fire_btn.position = Vector2(vs.x-248.0-14.0-190.0,vs.y-124.0-110.0)
	show_card(near_start and not on)

# ---------------- screen ----------------

func build_ui() -> void:
	if layer != null:
		return
	layer = CanvasLayer.new()
	layer.layer = 6
	g.add_child(layer)
	hud_box = PanelContainer.new()
	hud_box.add_theme_stylebox_override("panel",g._panel(Color(0.05,0.08,0.14,0.86),14))
	hud_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(hud_box)
	hud = g._label("",28,Color("fff5dc"))
	hud_box.add_child(hud)
	cross = Control.new()
	cross.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(cross)
	for r in [[Vector2(-14,-1.5),Vector2(9,3)],[Vector2(5,-1.5),Vector2(9,3)],[Vector2(-1.5,-14),Vector2(3,9)],[Vector2(-1.5,5),Vector2(3,9)]]:
		var cr := ColorRect.new()
		cr.position = r[0]
		cr.size = r[1]
		cr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cross.add_child(cr)
	fire_btn = g._button("FIRE",fire)
	fire_btn.size = Vector2(190,104)
	fire_btn.add_theme_font_size_override("font_size",30)
	fire_btn.add_theme_stylebox_override("normal",g._panel(Color("12a58a"),22))
	fire_btn.add_theme_stylebox_override("hover",g._panel(Color("18c2a2"),22))
	fire_btn.add_theme_stylebox_override("pressed",g._panel(Color("0c7a66"),22))
	layer.add_child(fire_btn)
	card = PanelContainer.new()
	card.add_theme_stylebox_override("panel",g._panel(Color(0.07,0.11,0.18,0.94),18))
	card.position = Vector2(360,150)
	layer.add_child(card)
	var mg := MarginContainer.new()
	for side in ["left","right","top","bottom"]:
		mg.add_theme_constant_override("margin_"+side,12)
	card.add_child(mg)
	card_col = VBoxContainer.new()
	card_col.add_theme_constant_override("separation",8)
	mg.add_child(card_col)
	card.hide()
	hud_box.hide()
	cross.hide()
	fire_btn.hide()

func show_card(show: bool) -> void:
	if not show:
		if card.visible:
			card.hide()
		card_key = ""
		return
	var key := "%s/%d/%d" % [result,tier_day,int(int(g.cash) >= FEE)]
	if key == card_key and card.visible:
		return
	card_key = key
	for c in card_col.get_children():
		if c is Button:
			g.touch_buttons.erase(c)
		c.queue_free()
	var txt := result if result != "" else "Find and hit %d targets in %d seconds with %d shots.\nSome pop up, some move, some are small and far. Blue targets are friends.\nToday: %s" % [NEED,int(RUN_TIME),SHOTS,TIER_NAME[tier_day]]
	var lb: Label = g._label(txt,19,Color("fff5dc"))
	lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lb.custom_minimum_size.x = 500
	card_col.add_child(lb)
	var b: Button = g._button(("RUN AGAIN  ·  %s" if result != "" else "START RUN  ·  %s") % g._money(FEE),start_run)
	b.custom_minimum_size = Vector2(500,58)
	b.add_theme_font_size_override("font_size",21)
	var c2 := Color("2f7d4f") if int(g.cash) >= FEE else Color("3a2a2a")
	b.add_theme_stylebox_override("normal",g._panel(c2,14))
	b.add_theme_stylebox_override("hover",g._panel(c2.lightened(0.12),14))
	card_col.add_child(b)
	card.show()
	card.reset_size()

# ---------------- save ----------------

func save_state(file: ConfigFile) -> void:
	file.set_value("range_in","day",day)
	file.set_value("range_in","tier_day",tier_day)
	file.set_value("range_in","gold_day",gold_day)
	file.set_value("range_in","best_left",best_left)
	file.set_value("range_in","runs",runs)

func load_state(file: ConfigFile) -> void:
	day = String(file.get_value("range_in","day",""))
	tier_day = clampi(int(file.get_value("range_in","tier_day",0)),0,3)
	gold_day = String(file.get_value("range_in","gold_day",""))
	best_left = float(file.get_value("range_in","best_left",-1.0))
	runs = maxi(0,int(file.get_value("range_in","runs",0)))
