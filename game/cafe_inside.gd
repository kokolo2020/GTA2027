extends RefCounted
# v0.87 THE ROASTERY, INSIDE. The first building you can walk into and live in: a warm brick-and-wood coffee house
# with a counter, a pastry case, tables, a window bar, a sofa corner and a bookshelf. Walk through the door beside the
# Roastery in the Harbor Dome (or Menu > GO > Cafe). Stepping in starts today's cafe quests: three a day from a pool
# of seven, different every day (order, pay, sit and drink; meet a friend; help in the rush; and so on).
# The room is built far from the city (like My Home). Its walls and ceiling only show from the inside, so the camera
# can always see in. State is saved in the "cafe_in" section.

const C := Vector3(-14000,300,-900)
const W := 16.0
const D := 12.0
const H := 3.6
const PAY := 2000
const XP := 80
const ALL_PAY := 6000
const ALL_XP := 250
const REACH := 1.5
const DRINKS := [["Flat White",90],["Honey Latte",110],["Iced Mango Cloud",130],["Cardamom Cold Brew",120],["Lantern Matcha",130],["Hot Chocolate",100],["Midnight Cortado",120]]
const PASTRY := [["Butter Croissant",60],["Cinnamon Swirl",70],["Lemon Tart",80],["Banana Bread",60],["Almond Cookie",50]]
const BOOKS := ["The Lighthouse Keeper's Atlas","Recipes From a Small Kitchen","A Short History of Rain","The Night Bus to Nowhere","How Bees Decide"]
const READS := [
	"Coffee beans are the seeds of a small red fruit called a coffee cherry.",
	"Espresso is Italian for 'pressed out': hot water pushed through fine coffee.",
	"A latte is mostly steamed milk. A flat white has less milk and a thinner foam.",
	"Tea and coffee plants both grow best on cool, misty hillsides.",
	"A croissant gets its layers from butter folded into the dough again and again.",
	"Decaf still has a little caffeine: just far less than a normal cup.",
]
const CHAT := [
	["Hey, you made it! How is your day going?",["Busy, but good","Slow and sleepy","Better now"]],
	["I almost gave up waiting. What kept you?",["The bus was late","I lost track of time","A boss fight, honestly"]],
	["I have news. Guess what happened at work?",["You got promoted?","You quit?","Free cake again?"]],
	["I can't decide where to go this weekend.",["The Biosphere","The Fruit Garden","Stay in and nap"]],
]
const NAMES := {"usual":"Your usual","tidy":"Rush hour","friend":"Coffee with Mia","special":"Today's special","plants":"Green fingers","book":"Quiet corner","wallet":"Lost wallet"}
const ORDER := ["usual","tidy","friend","special","plants","book","wallet"]
const SPOTS := {
	"register":Vector3(-1.6,0,-1.9),"pickup":Vector3(-3.2,0,-1.9),"ask":Vector3(-4.7,0,-1.9),"case":Vector3(-6.3,0,-1.9),
	"board":Vector3(-4.0,0,-0.4),"t1s":Vector3(1.6,0,-1.5),"t2s":Vector3(4.6,0,1.7),"t3s":Vector3(1.6,0,4.1),
	"shelf":Vector3(-6.6,0,0.0),"p1":Vector3(6.3,0,4.6),"p2":Vector3(0.3,0,-4.4),"p3":Vector3(3.0,0,4.6),
	"winbar":Vector3(5.9,0,1.0),"sam":Vector3(-3.5,0,4.2),"sofa":Vector3(-5.9,0,1.3),"mat":Vector3(0,0,5.3),
}
# seat name -> [position, facing, seat height]
const SEATS := {
	"t1a":[Vector3(0.72,0,-2.6),-PI/2.0,0.45],"t2a":[Vector3(3.72,0,0.6),-PI/2.0,0.45],
	"win":[Vector3(6.75,0,-1.0),-PI/2.0,0.62],"sofa":[Vector3(-6.45,0,3.0),-PI/2.0,0.4],
}

var g
var root: Node3D
var door: Node3D                 # the doorway in the Harbor Dome
var door_at := Vector3.INF
var armed := true
var mats := {}
var staff: Array = []
var seats := {}                  # seat name -> index in main's hub_seats
var t := 0.0
var was_in := false
var seat0 := 999999             # main's seats from here on are ours (other players are not told about them)
var sat_from := Vector3.INF      # where you stood before sitting down
var was_sat := false

var day := ""
var ids: Array = []              # today's three quests
var done: Array = []             # the ones finished today
var all_paid := false
var visits := 0
var q := ""                      # the quest being played
var steps: Array = []
var si := 0
var phase := 0                   # 0 walk to the spot, 1 tap the card, 2 doing it
var act_t := 0.0
var act_len := 1.0
var pick := {}                   # choices made in this quest
var next_t := 0.0
var test_day := ""

var layer: CanvasLayer
var box: PanelContainer
var head_lb: Label
var step_lb: Label
var act_box: PanelContainer
var act_col: VBoxContainer
var act_key := ""
var ring: MeshInstance3D
var arrow: MeshInstance3D
var ring_for := ""

func _init(main) -> void:
	g = main

# ---------------- small helpers ----------------

func live() -> bool:
	return test_day != "" or OS.get_cmdline_user_args().is_empty()

func today() -> String:
	return test_day if test_day != "" else Time.get_date_string_from_system()

func day_num(d: String) -> int:
	return int(Time.get_unix_time_from_datetime_string(d+"T00:00:00")/86400.0)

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

func ball(pos: Vector3, scale: Vector3, mat: Material, parent: Node3D = null) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.5
	sm.height = 1.0
	sm.radial_segments = 16
	sm.rings = 8
	mi.mesh = sm
	mi.material_override = mat
	mi.position = pos
	mi.scale = scale
	(parent if parent != null else root).add_child(mi)
	return mi

func solid(pos: Vector3, size: Vector3) -> void:
	var body := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = size
	cs.shape = bs
	body.position = pos
	body.add_child(cs)
	root.add_child(body)

func quad(pos: Vector3, size: Vector2, yaw: float, mat: Material, tilt := 0.0) -> MeshInstance3D:
	# A one-sided panel: it only shows from the side it faces, so walls never hide the room from the camera.
	var mi := MeshInstance3D.new()
	var qm := QuadMesh.new()
	qm.size = size
	mi.mesh = qm
	mi.material_override = mat
	mi.position = pos
	mi.rotation = Vector3(tilt,yaw,0)
	root.add_child(mi)
	return mi

func tex_mat(kind: String, tint: Color, rough: float, scale := -1.0) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = tint
	mat.roughness = rough
	g._real_setup(mat,kind,tint,scale)
	return mat

func label3(text: String, pos: Vector3, size: int, col: Color, yaw := 0.0, bill := false, px := 0.005) -> Label3D:
	var lb := Label3D.new()
	lb.text = text
	lb.font_size = size
	lb.pixel_size = px
	lb.modulate = col
	lb.outline_size = 8
	lb.outline_modulate = Color(0,0,0,0.7)
	lb.position = pos
	lb.rotation.y = yaw
	if bill:
		lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(lb)
	return lb

func shadow(pos: Vector3, size: Vector2) -> void:
	# A soft dark patch on the floor so furniture sits on the ground instead of floating.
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
		gr.set_color(0,Color(0.05,0.03,0.02,0.42))
		gr.set_color(1,Color(0.05,0.03,0.02,0.0))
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
	mi.position = Vector3(pos.x,0.035,pos.z)
	mi.rotation.x = -PI/2.0
	root.add_child(mi)

# ---------------- the doorway in the Harbor Dome ----------------

func build_door() -> void:
	if door != null or g.cafe == null or g.cafe.root == null:
		return
	var cr: Node3D = g.cafe.root
	door_at = cr.global_transform*Vector3(9.4,0,4.6)
	door = Node3D.new()
	door.name = "RoasteryDoor"
	door.position = door_at
	var to_hub: Vector3 = g.HUB_C-door_at
	door.rotation.y = atan2(to_hub.x,to_hub.z)
	g.add_child(door)
	var wood := m(Color("6b4630"),0.6)
	var brick := tex_mat("brick",Color("c98f78"),0.9)
	# a slice of brick shopfront with a lit doorway
	bx(Vector3(-1.75,1.6,0),Vector3(1.3,3.2,0.45),brick,door)
	bx(Vector3(1.75,1.6,0),Vector3(1.3,3.2,0.45),brick,door)
	bx(Vector3(0,3.0,0),Vector3(4.8,0.7,0.5),brick,door)
	bx(Vector3(-1.05,1.3,0.05),Vector3(0.14,2.6,0.5),wood,door)
	bx(Vector3(1.05,1.3,0.05),Vector3(0.14,2.6,0.5),wood,door)
	bx(Vector3(0,2.62,0.05),Vector3(2.24,0.14,0.5),wood,door)
	bx(Vector3(0,1.3,-0.05),Vector3(2.0,2.6,0.06),m(Color("ffd9a0"),0.4,0.0,1.6),door)
	bx(Vector3(0,3.55,0.2),Vector3(3.6,0.5,0.08),m(Color("1e1a17"),0.6),door)
	bx(Vector3(0,0.03,1.2),Vector3(2.0,0.05,1.3),m(Color("7a3b2e"),0.95),door)
	var lb := Label3D.new()
	lb.text = "THE ROASTERY  ·  WALK IN"
	lb.font_size = 56
	lb.pixel_size = 0.005
	lb.modulate = Color("ffe2a8")
	lb.position = Vector3(0,3.55,0.26)
	door.add_child(lb)
	var lb2 := Label3D.new()
	lb2.text = "Today's cafe quests inside"
	lb2.font_size = 34
	lb2.pixel_size = 0.005
	lb2.modulate = Color("fff5dc")
	lb2.outline_size = 8
	lb2.position = Vector3(0,2.95,0.3)
	door.add_child(lb2)
	for sx: float in [-1.0,1.0]:
		cyl(Vector3(sx*1.7,0.3,0.9),0.3,0.24,0.6,m(Color("d8cfc0"),0.8),door)
		for k in 4:
			ball(Vector3(sx*1.7+sin(float(k)*1.7)*0.18,0.85+float(k)*0.17,0.9+cos(float(k)*1.7)*0.18),Vector3(0.5,0.42,0.5),m(Color("3f8a52"),0.8),door)

# ---------------- the room ----------------

func build() -> void:
	if root != null:
		return
	root = Node3D.new()
	root.name = "RoasteryInside"
	root.position = C
	g.add_child(root)
	var hw := W*0.5
	var hd := D*0.5
	# floor: warm planks over a solid slab
	bx(Vector3(0,-0.25,0),Vector3(W+10.0,0.5,D+10.0),m(Color("5d4630"),0.8))
	solid(Vector3(0,-0.25,0),Vector3(W+10.0,0.5,D+10.0))
	var tones := [Color("9a744c"),Color("8c6842"),Color("a37c53"),Color("93703f")]
	for i in 40:
		var z := -hd+0.15+float(i)*0.3
		bx(Vector3(0,0.012,z),Vector3(W,0.024,0.285),m(tones[(i*7+i/3) % 4],0.45))
	# walls and ceiling, seen only from inside
	var plaster := tex_mat("plaster",Color("efe4d2"),0.9)
	var brick := tex_mat("brick",Color("cf9a82"),0.9)
	var dado := m(Color("4c3a2c"),0.6)
	quad(Vector3(0,H*0.5,-hd),Vector2(W,H),0.0,brick)
	quad(Vector3(0,H*0.5,hd),Vector2(W,H),PI,plaster)
	quad(Vector3(-hw,H*0.5,0),Vector2(D,H),PI/2.0,plaster)
	quad(Vector3(hw,H*0.5,0),Vector2(D,H),-PI/2.0,plaster)
	var top_q := quad(Vector3(0,H,0),Vector2(W,D),0.0,m(Color("3a3029"),0.9),PI/2.0)
	top_q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_DOUBLE_SIDED
	# a dark wood skirting on the plaster walls
	quad(Vector3(0,0.5,hd-0.01),Vector2(W,1.0),PI,dado)
	quad(Vector3(-hw+0.01,0.5,0),Vector2(D,1.0),PI/2.0,dado)
	quad(Vector3(hw-0.01,0.5,0),Vector2(D,1.0),-PI/2.0,dado)
	for wp in [[Vector3(0,H*0.5,-hd-0.3),Vector3(W+1.0,H,0.6)],[Vector3(0,H*0.5,hd+0.3),Vector3(W+1.0,H,0.6)],[Vector3(-hw-0.3,H*0.5,0),Vector3(0.6,H,D+1.0)],[Vector3(hw+0.3,H*0.5,0),Vector3(0.6,H,D+1.0)],[Vector3(0,H+0.2,0),Vector3(W,0.3,D)]]:
		solid(wp[0],wp[1])
	windows(hw)
	front(hd)
	counter(hd)
	seating()
	corner(hw,hd)
	lamps()
	people()
	seat0 = (g.hub_seats as Array).size()
	for name in SEATS:
		var s: Array = SEATS[name]
		seats[name] = g._hub_seat(C+(s[0] as Vector3),float(s[1]),"lounge",0,0,float(s[2]))

func windows(hw: float) -> void:
	# Three tall daylight windows on the right wall, with light spilling onto the floor.
	var gr := Gradient.new()
	gr.set_color(0,Color("8fc4f5"))
	gr.set_color(1,Color("fff3da"))
	var gt := GradientTexture2D.new()
	gt.gradient = gr
	gt.fill_from = Vector2(0,0)
	gt.fill_to = Vector2(0,1)
	gt.width = 8
	gt.height = 64
	var sky := StandardMaterial3D.new()
	sky.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	sky.albedo_texture = gt
	var frame := m(Color("2b2622"),0.5,0.3)
	var spill := StandardMaterial3D.new()
	spill.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	spill.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	spill.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	spill.albedo_color = Color(1.0,0.86,0.6,0.1)
	for z: float in [-3.6,0.0,3.6]:
		quad(Vector3(hw-0.02,1.95,z),Vector2(2.7,2.3),-PI/2.0,sky)
		bx(Vector3(hw-0.05,1.95,z),Vector3(0.08,2.3,0.06),frame)
		bx(Vector3(hw-0.05,1.95,z-1.35),Vector3(0.1,2.42,0.08),frame)
		bx(Vector3(hw-0.05,1.95,z+1.35),Vector3(0.1,2.42,0.08),frame)
		bx(Vector3(hw-0.05,3.12,z),Vector3(0.1,0.08,2.78),frame)
		bx(Vector3(hw-0.05,2.3,z),Vector3(0.08,0.05,2.7),frame)
		bx(Vector3(hw-0.12,0.78,z),Vector3(0.24,0.06,2.86),m(Color("6b4630"),0.5))
		var sp := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(3.4,2.5)
		sp.mesh = qm
		sp.material_override = spill
		sp.position = Vector3(hw-2.6,0.04,z+0.5)
		sp.rotation = Vector3(-PI/2.0,0.25,0)
		root.add_child(sp)

func front(hd: float) -> void:
	# The street door (the way out) and two framed prints on the front wall.
	var wood := m(Color("6b4630"),0.55)
	bx(Vector3(-1.05,1.3,hd-0.06),Vector3(0.14,2.6,0.12),wood)
	bx(Vector3(1.05,1.3,hd-0.06),Vector3(0.14,2.6,0.12),wood)
	bx(Vector3(0,2.62,hd-0.06),Vector3(2.24,0.14,0.12),wood)
	bx(Vector3(0,1.3,hd-0.03),Vector3(2.0,2.6,0.04),m(Color("bfe2ff"),0.2,0.0,1.1))
	bx(Vector3(0,0.035,hd-0.75),Vector3(1.9,0.03,1.1),m(Color("7a3b2e"),0.95))
	label3("EXIT",Vector3(0,2.95,hd-0.1),44,Color("ffe2a8"),PI,false,0.004)
	var art := [Color("d98a5a"),Color("5a8fb0"),Color("d9b84a"),Color("7aa37c")]
	for k in 4:
		var x := -6.2+float(k)*1.5 if k < 2 else 3.4+float(k-2)*1.6
		bx(Vector3(x,1.95,hd-0.05),Vector3(1.0,1.3,0.06),m(Color("2b2622"),0.5))
		bx(Vector3(x,1.95,hd-0.09),Vector3(0.84,1.14,0.03),m(Color("f3ecdf"),0.9))
		bx(Vector3(x,1.85+0.12*float(k % 2),hd-0.11),Vector3(0.5,0.5,0.02),m(art[k],0.8))

func counter(hd: float) -> void:
	var wood := m(Color("5a3b26"),0.55)
	var top := m(Color("ece6da"),0.25)
	var steel := m(Color("c9cdd2"),0.25,0.85)
	var dark := m(Color("1f1c1a"),0.5)
	# the serving counter
	bx(Vector3(-4.0,0.52,-3.0),Vector3(6.6,1.04,0.8),wood)
	bx(Vector3(-4.0,0.06,-2.58),Vector3(6.6,0.12,0.06),dark)
	bx(Vector3(-4.0,1.07,-3.0),Vector3(6.8,0.06,1.0),top)
	for k in 9:
		bx(Vector3(-7.0+float(k)*0.75,0.56,-2.59),Vector3(0.04,0.8,0.02),m(Color("4a2f1e"),0.6))
	solid(Vector3(-4.0,0.6,-3.0),Vector3(6.8,1.2,1.0))
	shadow(Vector3(-4.0,0,-2.5),Vector2(7.6,1.8))
	# pastry case (left), espresso machine, pick-up shelf, register (right)
	bx(Vector3(-6.3,1.14,-3.0),Vector3(1.3,0.08,0.7),dark)
	bx(Vector3(-6.3,1.4,-3.0),Vector3(1.26,0.5,0.66),m(Color(0.8,0.93,1.0,0.22),0.05))
	bx(Vector3(-6.3,1.4,-3.0),Vector3(1.2,0.02,0.6),m(Color("f3ecdf"),0.5))
	var bake := [Color("d9a05a"),Color("b8763a"),Color("f0d27a"),Color("8a5a34"),Color("e8b98a")]
	for k in 5:
		ball(Vector3(-6.78+float(k)*0.24,1.25,-2.9),Vector3(0.2,0.12,0.16),m(bake[k],0.8))
		ball(Vector3(-6.78+float(k)*0.24,1.49,-3.05),Vector3(0.18,0.11,0.15),m(bake[(k+2) % 5],0.8))
	bx(Vector3(-4.7,1.38,-3.05),Vector3(1.0,0.56,0.55),steel)
	bx(Vector3(-4.7,1.69,-3.05),Vector3(1.04,0.06,0.6),dark)
	for sx: float in [-0.25,0.25]:
		cyl(Vector3(-4.7+sx,1.3,-2.75),0.05,0.05,0.12,dark)
		cyl(Vector3(-4.7+sx,1.16,-2.72),0.045,0.035,0.09,m(Color("f6f2ea"),0.4))
	cyl(Vector3(-5.5,1.3,-3.1),0.11,0.09,0.4,dark)
	cyl(Vector3(-5.5,1.58,-3.1),0.13,0.06,0.18,m(Color(0.25,0.18,0.12,0.75),0.2))
	bx(Vector3(-3.2,1.12,-3.0),Vector3(0.9,0.04,0.6),m(Color("8a6744"),0.5))
	for k in 3:
		cyl(Vector3(-3.45+float(k)*0.25,1.2,-3.0),0.05,0.04,0.12,m(Color("f6f2ea"),0.4))
	bx(Vector3(-1.6,1.2,-3.05),Vector3(0.42,0.2,0.36),dark)
	var scr := bx(Vector3(-1.6,1.42,-3.12),Vector3(0.4,0.28,0.03),m(Color("8fd8ff"),0.3,0.0,1.2))
	scr.rotation.x = -0.35
	cyl(Vector3(-0.95,1.18,-2.85),0.07,0.06,0.16,m(Color(0.85,0.95,1.0,0.35),0.1))
	for hs in [["ORDER HERE",-1.6],["PICK UP",-3.2]]:
		var hx := float(hs[1])
		bx(Vector3(hx,2.3,-2.62),Vector3(1.05,0.3,0.04),m(Color("1c1a18"),0.8))
		for sx: float in [-0.42,0.42]:
			cyl(Vector3(hx+sx,2.95,-2.62),0.008,0.008,1.3,m(Color("1f1c1a"),0.6))
		label3(String(hs[0]),Vector3(hx,2.3,-2.59),44,Color("ffe2a8"),0.0,false,0.003)
	# back bar: cabinets, two shelves of cups, jars and bottles, and the menu board on the brick
	bx(Vector3(-4.0,0.46,-5.62),Vector3(6.6,0.92,0.7),wood)
	bx(Vector3(-4.0,0.95,-5.62),Vector3(6.7,0.05,0.76),top)
	solid(Vector3(-4.0,0.6,-5.6),Vector3(6.8,1.2,0.8))
	for sy: float in [1.55,2.05]:
		bx(Vector3(-4.0,sy,-5.82),Vector3(6.2,0.05,0.3),m(Color("7a5536"),0.5))
	var jar := [Color("f6f2ea"),Color("c98f5a"),Color("3d2a1c"),Color("7fae5c"),Color("e8c36a"),Color("b5553a")]
	for k in 16:
		var x := -6.9+float(k)*0.39
		cyl(Vector3(x,1.67,-5.82),0.07,0.06,0.18,m(jar[k % 6],0.4))
		if k % 3 != 1:
			cyl(Vector3(x,2.2,-5.82),0.055,0.065,0.26,m(jar[(k+3) % 6],0.3))
	bx(Vector3(-4.0,2.88,-5.94),Vector3(5.6,1.0,0.06),m(Color("1c1a18"),0.85))
	bx(Vector3(-4.0,2.88,-5.96),Vector3(5.76,1.16,0.04),wood)
	var special: Array = DRINKS[special_i()]
	var lines := "THE ROASTERY\n"
	for k in 4:
		var dk: Array = DRINKS[(special_i()+1+k) % DRINKS.size()]
		lines += "%s  $%d      " % [dk[0],int(dk[1])]
		if k == 1:
			lines += "\n"
	label3(lines,Vector3(-4.9,2.9,-5.9),30,Color("f6f2ea"),0.0,false,0.004)
	label3("TODAY'S SPECIAL\n%s\n$%d" % [special[0],int(special[1])-30],Vector3(-2.0,2.88,-5.9),30,Color("ffd27a"),0.0,false,0.004)
	shadow(Vector3(-4.0,0,-5.2),Vector2(7.4,1.6))

func chair(pos: Vector3, yaw: float, col: Color) -> void:
	var h := Node3D.new()
	h.position = pos
	h.rotation.y = yaw
	root.add_child(h)
	var wood := m(Color("3b2a1f"),0.5)
	bx(Vector3(0,0.45,0),Vector3(0.44,0.05,0.44),m(col,0.7),h)
	bx(Vector3(0,0.78,0.2),Vector3(0.42,0.5,0.04),m(col,0.7),h)
	for sx: float in [-0.19,0.19]:
		for sz: float in [-0.19,0.19]:
			bx(Vector3(sx,0.22,sz),Vector3(0.04,0.44,0.04),wood,h)
	shadow(pos,Vector2(0.9,0.9))

func table(pos: Vector3, mark: bool) -> void:
	cyl(pos+Vector3(0,0.74,0),0.52,0.52,0.045,m(Color("7a5536"),0.35))
	cyl(pos+Vector3(0,0.715,0),0.5,0.5,0.01,m(Color("2b2622"),0.5))
	cyl(pos+Vector3(0,0.37,0),0.045,0.045,0.7,m(Color("2b2622"),0.4,0.6))
	cyl(pos+Vector3(0,0.02,0),0.26,0.3,0.04,m(Color("2b2622"),0.4,0.6))
	solid(pos+Vector3(0,0.4,0),Vector3(0.5,0.8,0.5))
	shadow(pos,Vector2(1.9,1.9))
	cyl(pos+Vector3(0.12,0.8,0.08),0.05,0.04,0.07,m(Color("f6f2ea"),0.4))
	if mark:
		cyl(pos+Vector3(-0.15,0.78,-0.1),0.09,0.09,0.012,m(Color("f6f2ea"),0.4))
		cyl(pos+Vector3(-0.18,0.82,-0.1),0.035,0.03,0.07,m(Color(0.85,0.95,1.0,0.4),0.1))

func plant(pos: Vector3, tall: float) -> void:
	cyl(pos+Vector3(0,0.28,0),0.3,0.22,0.56,m(Color("c9643f"),0.85))
	cyl(pos+Vector3(0,0.55,0),0.27,0.27,0.03,m(Color("3a2a1e"),0.95))
	cyl(pos+Vector3(0,0.55+tall*0.3,0),0.03,0.04,tall*0.6,m(Color("5a4630"),0.8))
	var greens := [Color("3f8a52"),Color("4f9c5e"),Color("2f7444")]
	for k in 6:
		var a := float(k)*1.05
		ball(pos+Vector3(sin(a)*0.26,0.7+tall*(0.45+0.1*float(k % 3)),cos(a)*0.26),Vector3(0.55,0.4,0.55),m(greens[k % 3],0.75))
	solid(pos+Vector3(0,0.5,0),Vector3(0.5,1.0,0.5))
	shadow(pos,Vector2(1.3,1.3))

func seating() -> void:
	var cols := [Color("b5553a"),Color("3f6f73"),Color("c99a3f")]
	var tps := [Vector3(1.6,0,-2.6),Vector3(4.6,0,0.6),Vector3(1.6,0,3.0)]
	for k in 3:
		table(tps[k],k != 0)
		chair(tps[k]+Vector3(-0.88,0,0),-PI/2.0,cols[k])
		chair(tps[k]+Vector3(0.88,0,0),PI/2.0,cols[k])
	# the window bar: a long oak shelf with stools, facing the daylight
	bx(Vector3(7.45,1.02,-0.5),Vector3(0.6,0.06,8.6),m(Color("7a5536"),0.35))
	for z: float in [-4.6,-2.2,0.2,2.6]:
		bx(Vector3(7.6,0.5,z),Vector3(0.05,1.0,0.05),m(Color("2b2622"),0.4,0.6))
	for z: float in [-3.0,-1.0,1.0,3.0]:
		cyl(Vector3(6.75,0.62,z),0.2,0.2,0.05,m(Color("3b2a1f"),0.5))
		cyl(Vector3(6.75,0.31,z),0.03,0.03,0.6,m(Color("2b2622"),0.4,0.6))
		cyl(Vector3(6.75,0.02,z),0.18,0.2,0.03,m(Color("2b2622"),0.4,0.6))
		shadow(Vector3(6.75,0,z),Vector2(0.8,0.8))
	solid(Vector3(7.5,0.55,-0.5),Vector3(0.6,1.1,8.6))
	plant(Vector3(7.2,0,5.2),1.5)
	plant(Vector3(-0.3,0,-5.3),1.2)
	plant(Vector3(3.0,0,5.4),0.9)

func corner(hw: float, hd: float) -> void:
	# sofa corner with a rug, a low table and an armchair, and the bookshelf on the left wall
	var fab := m(Color("3f6f73"),0.95)
	bx(Vector3(-4.9,0.03,3.5),Vector3(4.4,0.02,3.6),m(Color("b5553a"),0.98))
	bx(Vector3(-4.9,0.035,3.5),Vector3(3.9,0.02,3.1),m(Color("d9c7a8"),0.98))
	bx(Vector3(-6.85,0.22,3.0),Vector3(1.0,0.44,2.6),fab)
	bx(Vector3(-7.3,0.62,3.0),Vector3(0.3,0.76,2.6),fab)
	for sz: float in [-1.4,1.4]:
		bx(Vector3(-6.85,0.42,3.0+sz),Vector3(1.0,0.5,0.26),fab)
	for k in 2:
		bx(Vector3(-6.95,0.56,2.4+float(k)*1.2),Vector3(0.14,0.4,0.5),m(Color("d9b84a") if k == 0 else Color("e8dccb"),0.95)).rotation.z = 0.25
	solid(Vector3(-7.15,0.5,3.0),Vector3(0.6,1.0,2.8))
	shadow(Vector3(-6.8,0,3.0),Vector2(1.8,3.4))
	bx(Vector3(-4.9,0.36,3.3),Vector3(0.9,0.05,1.4),m(Color("7a5536"),0.35))
	for sx: float in [-0.38,0.38]:
		for sz: float in [-0.62,0.62]:
			bx(Vector3(-4.9+sx,0.17,3.3+sz),Vector3(0.05,0.34,0.05),m(Color("2b2622"),0.5))
	bx(Vector3(-4.8,0.41,3.1),Vector3(0.3,0.04,0.22),m(Color("5a8fb0"),0.8))
	cyl(Vector3(-5.0,0.42,3.7),0.05,0.04,0.07,m(Color("f6f2ea"),0.4))
	solid(Vector3(-4.9,0.2,3.3),Vector3(0.9,0.4,1.4))
	shadow(Vector3(-4.9,0,3.3),Vector2(1.5,2.0))
	# armchair facing the sofa corner (Sam sits here)
	var ac := m(Color("c99a3f"),0.95)
	bx(Vector3(-4.3,0.22,5.0),Vector3(0.9,0.44,0.9),ac)
	bx(Vector3(-4.3,0.62,5.38),Vector3(0.9,0.76,0.24),ac)
	for sx: float in [-0.5,0.5]:
		bx(Vector3(-4.3+sx,0.42,5.0),Vector3(0.18,0.5,0.9),ac)
	solid(Vector3(-4.3,0.5,5.2),Vector3(1.1,1.0,0.8))
	shadow(Vector3(-4.3,0,5.0),Vector2(1.6,1.6))
	# bookshelf
	var wood := m(Color("5a3b26"),0.55)
	bx(Vector3(-7.72,1.2,0.0),Vector3(0.4,2.4,2.6),wood)
	var spines := [Color("b5553a"),Color("3f6f73"),Color("d9b84a"),Color("5a8fb0"),Color("7aa37c"),Color("e8dccb"),Color("8a5a8f")]
	for row in 4:
		bx(Vector3(-7.56,0.5+float(row)*0.55,0.0),Vector3(0.1,0.04,2.5),m(Color("3b2a1f"),0.5))
		for k in 16:
			if (k+row) % 7 == 5:
				continue
			var bh := 0.3+0.1*float((k*5+row*3) % 4)/3.0
			bx(Vector3(-7.54,0.52+float(row)*0.55+bh*0.5,-1.15+float(k)*0.15),Vector3(0.2,bh,0.11),m(spines[(k+row*2) % 7],0.85))
	solid(Vector3(-7.7,1.2,0.0),Vector3(0.5,2.4,2.6))
	shadow(Vector3(-7.4,0,0.0),Vector2(1.2,3.2))
	label3("TAKE A BOOK",Vector3(-7.5,2.62,0.0),40,Color("ffe2a8"),PI/2.0,false,0.004)

func lamps() -> void:
	# Warm pendants over the counter and tables. Only a few real lights, so phones stay smooth.
	var pts := [Vector3(-5.6,2.45,-3.0),Vector3(-2.6,2.45,-3.0),Vector3(1.6,2.35,-2.6),Vector3(4.6,2.35,0.6),Vector3(1.6,2.35,3.0),Vector3(-5.2,2.4,3.4)]
	for k in pts.size():
		var p: Vector3 = pts[k]
		cyl(Vector3(p.x,(H+p.y)*0.5+0.1,p.z),0.012,0.012,H-p.y-0.2,m(Color("1f1c1a"),0.6))
		cyl(p+Vector3(0,0.1,0),0.06,0.26,0.26,m(Color("1f1c1a"),0.45,0.4))
		ball(p+Vector3(0,-0.02,0),Vector3(0.16,0.16,0.16),m(Color("ffd9a0"),0.4,0.0,3.0))
	for lp in [Vector3(-4.0,2.5,-3.2),Vector3(3.0,2.5,-1.0),Vector3(2.0,2.5,3.2),Vector3(-5.2,2.5,3.2)]:
		var ol := OmniLight3D.new()
		ol.light_color = Color("ffcf98")
		ol.light_energy = 1.3
		ol.omni_range = 8.5
		ol.omni_attenuation = 1.3
		ol.shadow_enabled = false
		ol.position = lp
		root.add_child(ol)

func npc(variant: int, look: Dictionary, pos: Vector3, yaw: float, sit_h := -1.0, name := "") -> Dictionary:
	var person: Dictionary = g._make_person(root,variant,look)
	if person.is_empty():
		return {}
	var pr: Node3D = person["root"]
	pr.position = pos
	pr.rotation.y = yaw
	if sit_h >= 0.0:
		g._sit_pose(person,sit_h,0.0)
	if name != "":
		var lb := Label3D.new()
		lb.text = name
		lb.font_size = 40
		lb.pixel_size = 0.005
		lb.outline_size = 8
		lb.modulate = Color("ffe9a8")
		lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		lb.position = Vector3(0,2.15 if sit_h < 0.0 else 1.7,0)
		pr.add_child(lb)
	return person

func people() -> void:
	var dk := {"Pants":Color("2a2a2e"),"Shoes":Color("2a2a2a"),"Eye":Color("1c1c22")}
	var looks := [
		{"Shirt":Color("f3ecdf"),"Skin":Color("ac7552"),"Hair":Color("1e140e")},
		{"Shirt":Color("3f6f73"),"Skin":Color("e0b48c"),"Hair":Color("5a3a22")},
		{"Shirt":Color("d98a5a"),"Skin":Color("e6c2a0"),"Hair":Color("2a1a12")},
		{"Shirt":Color("5a8fb0"),"Skin":Color("8c5a3a"),"Hair":Color("14100c")},
		{"Shirt":Color("7aa37c"),"Skin":Color("d9a878"),"Hair":Color("6b4a2a")},
		{"Shirt":Color("b5553a"),"Skin":Color("c99a72"),"Hair":Color("1c1410")},
	]
	for l in looks:
		(l as Dictionary).merge(dk)
	# two baristas behind the counter
	for k in 2:
		var b := npc(k,looks[k],Vector3(-5.0+float(k)*2.6,0,-4.2),PI)
		if not b.is_empty():
			var pr: Node3D = b["root"]
			bx(Vector3(0,0.82,-0.17),Vector3(0.34,0.56,0.03),m(Color("3b2a1f"),0.8),pr)
			staff.append({"person":b,"ph":float(k)*1.7})
	npc(2,looks[2],Vector3(5.48,0,0.6),PI/2.0,0.45,"Mia")
	npc(3,looks[3],Vector3(-4.3,0,5.0),0.0,0.4,"Sam")
	npc(4,looks[4],Vector3(2.48,0,3.0),PI/2.0,0.45)
	npc(5,looks[5],Vector3(6.75,0,3.0),-PI/2.0,0.62)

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
	g.paris.list[0].move_player(C+Vector3(0,0.9,3.9))
	g.player.rotation.y = 0.0
	g.cam_yaw = 0.0
	g._refresh_hud()

func leave() -> void:
	if g.player == null or (g.paris.list as Array).is_empty():
		return
	if int(g.seat_id) >= 0:
		g._stand_up()
	var out: Vector3 = door_at if door_at != Vector3.INF else g.HUB_C
	var to_hub: Vector3 = (g.HUB_C-out)
	to_hub.y = 0.0
	g.paris.list[0].move_player(out+to_hub.normalized()*2.6+Vector3(0,0.9,0))
	armed = false
	g._refresh_hud()

func seat_camera(weight: float) -> void:
	# Seated inside: a close three-quarter view that stays within the walls (main's seat camera is made for the dome).
	var p: Vector3 = g.player.position
	var yaw: float = g.player.rotation.y
	var f := Vector3(-sin(yaw),0,-cos(yaw))
	var r := Vector3(-f.z,0,f.x)
	var want := p
	for o in [f*2.5+r*1.5,f*2.5-r*1.5,-f*2.6+r*1.3,-f*2.6-r*1.3,r*2.6,-r*2.6]:
		var c: Vector3 = p+(o as Vector3)-C
		want = p+(o as Vector3)
		if absf(c.x) < W*0.5-0.5 and absf(c.z) < D*0.5-0.5:
			break
	want.y = p.y+1.3
	var cam: Camera3D = g.camera
	cam.position = cam.position.lerp(want,minf(weight*3.0,1.0))
	var look := p+Vector3(0,0.35,0)
	if cam.position.distance_to(look) > 0.05:
		cam.look_at(look)

# ---------------- today's quests ----------------

func special_i() -> int:
	return day_num(today()) % DRINKS.size()

func roll(d: String) -> void:
	day = d
	var first := day_num(d) % ORDER.size()
	ids = []
	for i in 3:
		ids.append(ORDER[(first+i*2) % ORDER.size()])
	done = []
	all_paid = false

func steps_for(id: String) -> Array:
	var n := day_num(today())
	var out: Array = []
	if id == "usual":
		var opts: Array = []
		for k in 3:
			var dk: Array = DRINKS[(n+1+k*2) % DRINKS.size()]
			opts.append(["%s  $%d" % [dk[0],int(dk[1])],dk])
		out = [
			{"at":"register","text":"Queue at the register","opts":opts,"set":"drink","ask":"What can I get you?"},
			{"at":"","text":"Pay for your {drink}","btn":"PAY ${price}","pay":"drink"},
			{"at":"pickup","text":"Wait at the pick-up end","btn":"WAIT FOR YOUR ORDER","t":4.0,"busy":"The barista is making your {drink}..."},
			{"at":"","text":"Your {drink} is ready","btn":"TAKE YOUR CUP"},
			{"at":"t1s","text":"Find a free table","btn":"SIT DOWN","sit":"t1a"},
			{"at":"","text":"Enjoy your {drink}","btn":"TAKE A SIP","t":2.2,"busy":"Mmm.","pose":"sip","seated":true},
			{"at":"","text":"Enjoy your {drink}","btn":"ANOTHER SIP","t":2.2,"busy":"Still warm.","pose":"sip","seated":true},
			{"at":"","text":"Finish your {drink}","btn":"LAST SIP","t":2.2,"busy":"All gone.","pose":"sip","seated":true,"stand":true},
		]
	elif id == "tidy":
		out = [{"at":"ask","text":"The baristas look swamped. Ask if you can help","btn":"HOW CAN I HELP?","say":"Barista: You are a star! Could you wipe down three tables?"}]
		for s in ["t1s","t2s","t3s"]:
			out.append({"at":s,"text":"Wipe the table","btn":"WIPE THE TABLE","t":2.6,"busy":"Wiping...","pose":"wipe"})
		out.append({"at":"ask","text":"Tell the barista the tables are clean","btn":"ALL DONE!","say":"Barista: Thank you! Next coffee is on us."})
	elif id == "friend":
		var c1: Array = CHAT[n % CHAT.size()]
		var c2: Array = CHAT[(n+1) % CHAT.size()]
		var po: Array = []
		for k in 3:
			var pk: Array = PASTRY[(n+k*2) % PASTRY.size()]
			po.append(["%s  $%d" % [pk[0],int(pk[1])],pk])
		out = [
			{"at":"t2s","text":"Mia is waiting for you at a table","btn":"SIT WITH MIA","sit":"t2a"},
			{"at":"","text":"Mia: "+String(c1[0]),"opts":[[c1[1][0],0],[c1[1][1],0],[c1[1][2],0]],"set":"c1","seated":true},
			{"at":"","text":"Mia: "+String(c2[0]),"opts":[[c2[1][0],0],[c2[1][1],0],[c2[1][2],0]],"set":"c2","seated":true,"stand":true,"say":"Mia: I am starving. Would you grab me a pastry?"},
			{"at":"case","text":"Choose a pastry for Mia at the pastry case","opts":po,"set":"pastry","ask":"Which one for Mia?"},
			{"at":"","text":"Pay for the {pastry}","btn":"PAY ${pprice}","pay":"pastry"},
			{"at":"t2s","text":"Bring the {pastry} to Mia","btn":"HERE YOU GO","say":"Mia: You are the best. Same time tomorrow?"},
		]
	elif id == "special":
		var sp: Array = DRINKS[special_i()]
		pick["drink"] = [sp[0],int(sp[1])-30]
		out = [
			{"at":"board","text":"Read today's special on the menu board","btn":"READ THE BOARD","say":"Today's special: %s, $%d (30 off)." % [sp[0],int(sp[1])-30]},
			{"at":"register","text":"Order the special at the register","btn":"ORDER: {drink}  ${price}","pay":"drink"},
			{"at":"pickup","text":"Wait at the pick-up end","btn":"WAIT FOR YOUR ORDER","t":4.0,"busy":"The barista is making your {drink}..."},
			{"at":"winbar","text":"Take it to the window bar","btn":"SIT BY THE WINDOW","sit":"win"},
			{"at":"","text":"Taste the {drink}","btn":"TASTE IT","t":2.4,"busy":"Hmm...","pose":"sip","seated":true},
			{"at":"","text":"How was it?","opts":[["★  Not for me",0],["★★  Pretty good",0],["★★★  My new favourite",0]],"set":"rate","seated":true,"stand":true,"say":"Thanks! Your rating goes on the board."},
		]
	elif id == "plants":
		out = [{"at":"ask","text":"The plants look thirsty. Borrow the watering can","btn":"BORROW THE WATERING CAN","say":"Barista: Of course! There are three of them."}]
		for s in ["p2","p1","p3"]:
			out.append({"at":s,"text":"Water the plant","btn":"WATER IT","t":2.4,"busy":"Watering...","pose":"water"})
		out.append({"at":"ask","text":"Bring the watering can back","btn":"HERE IT IS","say":"Barista: They look happier already. Thank you!"})
	elif id == "book":
		var bo: Array = []
		for k in 3:
			bo.append([BOOKS[(n+k*2) % BOOKS.size()],[BOOKS[(n+k*2) % BOOKS.size()],0]])
		out = [
			{"at":"shelf","text":"Pick a book from the shelf","opts":bo,"set":"book","ask":"Which book?"},
			{"at":"sofa","text":"Take it to the sofa","btn":"SIT ON THE SOFA","sit":"sofa"},
			{"at":"","text":"Read {book}","btn":"READ A PAGE","t":3.0,"busy":READS[n % READS.size()],"seated":true,"pose":"read"},
			{"at":"","text":"Read {book}","btn":"TURN THE PAGE","t":3.0,"busy":READS[(n+2) % READS.size()],"seated":true,"pose":"read","stand":true},
			{"at":"shelf","text":"Put the book back","btn":"PUT IT BACK"},
		]
	elif id == "wallet":
		var look: Array = ["t3s","p1","winbar","t1s"]
		var a := n % 4
		out = [{"at":"sam","text":"Sam looks worried. Ask what is wrong","btn":"WHAT'S WRONG?","say":"Sam: I lost my wallet somewhere in here. Could you help me look?"}]
		for k in 3:
			var last := k == 2
			out.append({"at":look[(a+k) % 4],"text":"Look for Sam's wallet","btn":"LOOK HERE","t":1.8,"busy":"Looking...","pose":"wipe","say":"You found the wallet!" if last else "Nothing here. Try the next spot."})
		out.append({"at":"sam","text":"Give the wallet back to Sam","btn":"HERE IS YOUR WALLET","say":"Sam: Thank you so much! Here, take this for your trouble."})
	return out

func fmt(text: String) -> String:
	var s := text
	var dk = pick.get("drink")
	if dk is Array:
		s = s.replace("{drink}",String(dk[0])).replace("{price}",str(int(dk[1])))
	var pk = pick.get("pastry")
	if pk is Array:
		s = s.replace("{pastry}",String(pk[0])).replace("{pprice}",str(int(pk[1])))
	var bk = pick.get("book")
	if bk is Array:
		s = s.replace("{book}",String(bk[0]))
	return s

func left_today() -> Array:
	var out: Array = []
	for id in ids:
		if not done.has(id):
			out.append(id)
	return out

func start_next() -> void:
	var left := left_today()
	if left.is_empty() or q != "":
		return
	q = String(left[0])
	pick = {}
	steps = steps_for(q)
	si = 0
	phase = 0
	act_t = 0.0
	act_key = ""
	ring_for = ""
	g._show_toast("CAFE QUEST %d of 3: %s. Follow the yellow arrow." % [done.size()+1,String(NAMES[q])])

func drop_quest() -> void:
	# You walked out or stood up half way: the quest starts again next time.
	if q == "":
		return
	q = ""
	steps = []
	act_t = 0.0
	hide_ring()

func target() -> Vector3:
	if q == "" or si >= steps.size():
		return Vector3.INF
	var at := String(steps[si].get("at",""))
	if at == "":
		return Vector3.INF
	return C+(SPOTS[at] as Vector3)

func guide() -> Variant:
	if q == "" or phase != 0 or not inside():
		return null
	var tg := target()
	return null if tg == Vector3.INF else tg

func tap(i := -1) -> void:
	if q == "" or si >= steps.size() or phase != 1:
		return
	var S: Dictionary = steps[si]
	if S.has("opts"):
		if i < 0:
			return
		pick[String(S.get("set","x"))] = (S["opts"] as Array)[i][1]
	if S.has("pay"):
		var pk = pick.get(String(S["pay"]))
		var price := int(pk[1]) if pk is Array else 0
		if live():
			if int(g.cash) >= price:
				g.cash -= price
			else:
				g._show_toast("You are a little short today, so this one is on the house.")
		g._play_coin()
		g._refresh_hud()
	if S.has("sit") and seats.has(String(S["sit"])) and int(g.seat_id) < 0:
		sat_from = g.player.position
		g._sit(int(seats[String(S["sit"])]))
	if float(S.get("t",0.0)) > 0.0:
		act_len = float(S["t"])
		act_t = act_len
		phase = 2
		act_key = ""
	else:
		complete()

func complete() -> void:
	var S: Dictionary = steps[si]
	if bool(S.get("stand",false)) and int(g.seat_id) >= 0:
		g._stand_up()
	if S.has("say"):
		g._show_toast(fmt(String(S["say"])))
	si += 1
	phase = 0
	act_t = 0.0
	act_key = ""
	ring_for = ""
	if si >= steps.size():
		finish()

func finish() -> void:
	var id := q
	q = ""
	steps = []
	hide_ring()
	if not done.has(id):
		done.append(id)
	if g.round_day != null:
		g.round_day.mark("cafe")
	if live():
		g.cash += PAY
		if not g.legacy_rules:
			g.bonus_xp += XP
		g._play_coin()
	var msg := "CAFE QUEST DONE: %s  +%s and %d XP." % [String(NAMES[id]),g._money(PAY),XP]
	if left_today().is_empty() and not all_paid:
		all_paid = true
		if live():
			g.cash += ALL_PAY
			if not g.legacy_rules:
				g.bonus_xp += ALL_XP
		msg += " ALL THREE DONE TODAY: bonus +%s and %d XP. New quests tomorrow!" % [g._money(ALL_PAY),ALL_XP]
		g._feed_add("All three cafe quests finished at the Roastery.","")
	g._show_toast(msg)
	g._refresh_hud()
	if test_day == "" and live():
		g._save_progress()
	next_t = 3.0

# ---------------- every frame ----------------

func tick(delta: float) -> void:
	if g.player == null:
		return
	t += delta
	if door == null:
		build_door()
	var p: Vector3 = g.player.position
	# the doorway in the dome: walk through it and you are inside
	if door_at != Vector3.INF and not inside():
		var dd := Vector2(p.x-door_at.x,p.z-door_at.z).length()
		if dd > 3.5:
			armed = true
		elif dd < 1.3 and armed and absf(p.y-door_at.y) < 3.0 and not g.driving and not g.paused:
			go()
			return
	var here := inside()
	if not here:
		if was_in:
			was_in = false
			drop_quest()
		if layer != null:
			layer.visible = false
		hide_ring()
		return
	if not was_in:
		was_in = true
		armed = false
		enter()
	for s in staff:
		g._pose_person(s["person"],t*2.0+float(s["ph"]),0.0)
		((s["person"] as Dictionary)["root"] as Node3D).rotation.y = PI+sin(t*0.35+float(s["ph"]))*0.5
	# the exit mat
	var lp := p-C
	var on_mat := Vector2(lp.x-0.0,lp.z-5.3).length() < 0.8
	if not on_mat and lp.z < 3.6:
		armed = true
	elif on_mat and armed and not g.paused:
		leave()
		return
	# standing up puts you back where you sat down from (never behind the sofa)
	var sat_now := int(g.seat_id) >= seat0
	if was_sat and not sat_now and sat_from != Vector3.INF:
		g.player.position = sat_from
		g.player.velocity = Vector3.ZERO
	was_sat = sat_now
	quest_tick(delta)

func enter() -> void:
	if day != today():
		roll(today())
	visits += 1
	var busy_day: bool = (g.day_run != null and int(g.day_run.step) >= 0) or (g.day_jobs != null and bool(g.day_jobs.on))
	if left_today().is_empty():
		g._show_toast("Welcome back to the Roastery. Today's three cafe quests are done: new ones tomorrow. Stay as long as you like.")
	elif busy_day:
		g._show_toast("Welcome to the Roastery. Finish your day first, then come back for today's cafe quests.")
	else:
		start_next()

func quest_tick(delta: float) -> void:
	build_ui()
	var busy_day: bool = (g.day_run != null and int(g.day_run.step) >= 0) or (g.day_jobs != null and bool(g.day_jobs.on))
	layer.visible = not g.paused and not busy_day
	if busy_day:
		hide_ring()
		return
	if q == "":
		hide_ring()
		act_box.hide()
		if next_t > 0.0:
			next_t -= delta
			if next_t <= 0.0:
				start_next()
		var n := done.size()
		head_lb.text = "CAFE QUESTS  ·  %d/3" % n
		step_lb.text = "All three done today. New quests tomorrow.\nWalk onto the door mat to leave." if left_today().is_empty() else "Next quest coming up..."
		return
	var S: Dictionary = steps[si]
	head_lb.text = "CAFE QUESTS  ·  %d/3  ·  %s" % [done.size()+1,String(NAMES[q])]
	var hint := "Follow the yellow arrow."
	# a seated step, but you stood up: the quest starts over
	if bool(S.get("seated",false)) and int(g.seat_id) < 0 and phase != 0:
		var id := q
		drop_quest()
		g._show_toast("You got up, so '%s' starts again." % String(NAMES[id]))
		next_t = 2.0
		return
	var tg := target()
	if phase == 0:
		if tg == Vector3.INF:
			phase = 1
		else:
			var key := "%s/%d" % [q,si]
			if ring_for != key or ring == null or not is_instance_valid(ring) or not ring.visible:
				place_ring(tg,fmt(String(S["text"])))
				ring_for = key
			ring.scale = Vector3.ONE*(1.0+0.08*sin(t*4.0))
			arrow.position = Vector3(0,2.3+0.3*sin(t*5.0),0)
			var pp: Vector3 = g.player.position
			if Vector2(pp.x-tg.x,pp.z-tg.z).length() < REACH and int(g.seat_id) < 0:
				phase = 1
				hide_ring()
	if phase == 1:
		hint = "Choose on the card." if S.has("opts") else "Tap the green button."
	elif phase == 2:
		hint = "..."
		act_t -= delta
		pose(String(S.get("pose","")))
		var fill = act_col.find_child("Fill",true,false)
		if fill != null:
			(fill as ColorRect).size = Vector2(480.0*clampf(1.0-act_t/act_len,0.0,1.0),14)
		if act_t <= 0.0:
			complete()
			if q == "":
				return
			S = steps[si]
	step_lb.text = "▶ %s\n%s" % [fmt(String(S["text"])),hint]
	card()

func pose(id: String) -> void:
	if g.day_run == null or id == "":
		return
	var dr = g.day_run
	if id == "sip":
		var u := maxf(0.0,sin(t*4.0))
		dr.arm("R",0.6+0.6*u,0.9+1.0*u)
		dr.arm("L",0.5,0.6)
	elif id == "wipe":
		dr.arm("R",1.0+0.12*sin(t*9.0),0.5+0.35*sin(t*9.0+1.0),0.25)
		dr.arm("L",0.4,0.5)
	elif id == "water":
		dr.arm("R",1.15,0.35+0.1*sin(t*3.0),0.2)
		dr.arm("L",0.3,0.4)
	elif id == "read":
		dr.arm("R",0.85,1.15+0.05*sin(t*2.0))
		dr.arm("L",0.85,1.15)

# ---------------- the quest strip and the action card ----------------

func build_ui() -> void:
	if layer != null:
		return
	layer = CanvasLayer.new()
	layer.layer = 5
	g.add_child(layer)
	box = PanelContainer.new()
	box.add_theme_stylebox_override("panel",g._panel(Color(0.16,0.1,0.07,0.9),16))
	box.position = Vector2(18,246)
	layer.add_child(box)
	var mg := MarginContainer.new()
	for side in ["left","right","top","bottom"]:
		mg.add_theme_constant_override("margin_"+side,12)
	box.add_child(mg)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",6)
	mg.add_child(col)
	head_lb = g._label("CAFE QUESTS",18,Color("f0bd62"))
	col.add_child(head_lb)
	step_lb = g._label("",17,Color("f3ecdf"))
	step_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	step_lb.custom_minimum_size.x = 270
	col.add_child(step_lb)
	act_box = PanelContainer.new()
	act_box.add_theme_stylebox_override("panel",g._panel(Color(0.16,0.1,0.07,0.94),18))
	act_box.position = Vector2(360,150)
	layer.add_child(act_box)
	var m2 := MarginContainer.new()
	for side in ["left","right","top","bottom"]:
		m2.add_theme_constant_override("margin_"+side,12)
	act_box.add_child(m2)
	act_col = VBoxContainer.new()
	act_col.add_theme_constant_override("separation",8)
	m2.add_child(act_col)
	act_box.hide()

func big(text: String, cb: Callable, col: String) -> Button:
	var b: Button = g._button(text,cb)
	b.custom_minimum_size = Vector2(480,54)
	b.add_theme_font_size_override("font_size",19)
	var c := Color(col)
	b.add_theme_stylebox_override("normal",g._panel(c,14))
	b.add_theme_stylebox_override("hover",g._panel(c.lightened(0.12),14))
	b.add_theme_stylebox_override("pressed",g._panel(c.darkened(0.2),14))
	return b

func card() -> void:
	if q == "" or phase == 0:
		act_box.hide()
		act_key = ""
		return
	var S: Dictionary = steps[si]
	var key := "%s/%d/%d" % [q,si,phase]
	if key == act_key:
		return
	act_key = key
	for c in act_col.get_children():
		for sub in [c]:
			if sub is Button:
				g.touch_buttons.erase(sub)
		c.queue_free()
	if phase == 2:
		var lb: Label = g._label(fmt(String(S.get("busy","..."))),19,Color("fff5dc"))
		lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lb.custom_minimum_size.x = 480
		act_col.add_child(lb)
		var back := ColorRect.new()
		back.color = Color(0,0,0,0.4)
		back.custom_minimum_size = Vector2(480,14)
		act_col.add_child(back)
		var fill := ColorRect.new()
		fill.name = "Fill"
		fill.color = Color("7bd88f")
		fill.size = Vector2(0,14)
		back.add_child(fill)
	elif S.has("opts"):
		var head: Label = g._label(fmt(String(S.get("ask",S["text"]))),19,Color("fff5dc"))
		head.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		head.custom_minimum_size.x = 480
		act_col.add_child(head)
		var opts: Array = S["opts"]
		for i in opts.size():
			act_col.add_child(big(String(opts[i][0]),tap.bind(i),"7a4a2a"))
	else:
		act_col.add_child(big(fmt(String(S.get("btn","OK"))),tap.bind(-1),"2f7d4f"))
	act_box.show()
	act_box.reset_size()

func place_ring(pos: Vector3, text: String) -> void:
	if ring == null or not is_instance_valid(ring):
		var mat := StandardMaterial3D.new()
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.albedo_color = Color("ffd23f")
		ring = MeshInstance3D.new()
		var tm := TorusMesh.new()
		tm.inner_radius = 0.55
		tm.outer_radius = 0.7
		ring.mesh = tm
		ring.material_override = mat
		g.add_child(ring)
		arrow = MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 0.32
		cm.bottom_radius = 0.0
		cm.height = 0.7
		arrow.mesh = cm
		arrow.material_override = mat
		ring.add_child(arrow)
		var tag := Label3D.new()
		tag.name = "Tag"
		tag.font_size = 40
		tag.pixel_size = 0.005
		tag.outline_size = 10
		tag.modulate = Color("ffe9a0")
		tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		tag.no_depth_test = true
		tag.position = Vector3(0,3.0,0)
		ring.add_child(tag)
	ring.position = pos+Vector3(0,0.1,0)
	(ring.get_node("Tag") as Label3D).text = text
	ring.visible = true

func hide_ring() -> void:
	if ring != null and is_instance_valid(ring):
		ring.visible = false

# ---------------- save ----------------

func save_state(file: ConfigFile) -> void:
	file.set_value("cafe_in","day",day)
	file.set_value("cafe_in","ids",ids)
	file.set_value("cafe_in","done",done)
	file.set_value("cafe_in","all_paid",all_paid)
	file.set_value("cafe_in","visits",visits)

func load_state(file: ConfigFile) -> void:
	day = String(file.get_value("cafe_in","day",""))
	var a: Array = file.get_value("cafe_in","ids",[])
	ids = a.duplicate()
	var b: Array = file.get_value("cafe_in","done",[])
	done = b.duplicate()
	all_paid = bool(file.get_value("cafe_in","all_paid",false))
	visits = maxi(0,int(file.get_value("cafe_in","visits",0)))
	for id in ids:
		if not NAMES.has(id):
			ids = []
			done = []
			day = ""
			break
