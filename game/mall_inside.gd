extends RefCounted
# v0.89 CIVIC MALL, INSIDE. The third building you can walk into, and the place to spend what you earn.
# A bright atrium with five stops: GIFTBOX (a new collectible plush every day), BITES (snacks with a small perk),
# PAWS (two pets sold nowhere else), NEST (furniture that appears in My Home) and the INFO desk with the deal of the day.
# Walking in starts today's mall quests: three a day from a pool of six, in the same style as the Roastery.
# Entry: the doorway at Civic Mall in the Civic Center, or Menu > GO > Mall. Built far from the city like the Roastery.
# State is saved in the "mall_in" section.

const C := Vector3(-14000,300,-2200)
const W := 26.0
const D := 18.0
const H := 5.0
const PAY := 2000
const XP := 80
const ALL_PAY := 6000
const ALL_XP := 250
const REACH := 1.6
const DOOR_AT := Vector3(-130.0,0,78.4)
const MAT := Vector3(0,0,8.2)
const DEAL_OFF := 0.3
const PLUSH_PRICE := 8000
const PLUSH_SET_PAY := 100000
const PLUSH := [["Dumpling","f3ecdf"],["Mango","f2a23a"],["Night Owl","5a4a8a"],["Jelly","7fd6e8"],["Cactus","6fae5c"],["Cherry","e0566b"],["Storm","7a8a9a"],["Honey","f0c75e"]]
# id, name, price, where it shows
const HOME := [["tv","Big-screen TV",60000],["fish","Aquarium",90000],["arcade","Arcade cabinet",150000],["piano","Grand piano",250000]]
# pet index in main PETS, price, needs a range gold medal
const PETS := [[6,300000,false],[7,400000,true]]
const SNACKS := [["Bubble Tea",150,"speed","Run 20% faster for 90 s"],["Mango Sticky Rice",200,"xp","+15 XP (once an hour)"],["Crispy Pork Bun",180,"xp","+15 XP (once an hour)"]]
const NAMES := {"gift":"A gift for Mia","bag":"The lost bag","taste":"Taste test","errands":"Shopping list","deal":"Deal hunter","pets":"Pet shop helper"}
const ORDER := ["gift","pets","taste","bag","errands","deal"]
const SPOTS := {
	"gift":Vector3(-8.2,0,-5.4),"bites":Vector3(0,0,-5.4),"paws":Vector3(8.2,0,-5.4),"nest":Vector3(-9.8,0,1.5),"info":Vector3(9.6,0,1.5),
	"mia":Vector3(0.2,0,2.6),"b1":Vector3(-4.5,0,4.6),"b2":Vector3(4.8,0,5.0),"b3":Vector3(-5.0,0,-1.6),"b4":Vector3(5.2,0,-1.8),
	"f1":Vector3(5.4,0,-6.2),"f2":Vector3(7.4,0,-6.9),"f3":Vector3(10.8,0,-6.2),"wrap":Vector3(9.6,0,-0.6),
}
const SHOPS := ["gift","bites","paws","nest","info"]

var g
var root: Node3D
var door: Node3D
var armed := true
var mats := {}
var staff: Array = []
var t := 0.0
var was_in := false

var plush := 0                   # mask of plushies owned
var plush_day := ""              # the day you last bought one (one a day)
var set_paid := false
var home := 0                    # mask of furniture owned
var snack_hour := {}
var day := ""
var ids: Array = []
var done: Array = []
var all_paid := false
var visits := 0
var q := ""
var steps: Array = []
var si := 0
var phase := 0
var act_t := 0.0
var act_len := 1.0
var pick := {}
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
var deal_lb: Label3D

func _init(main) -> void:
	g = main

func live() -> bool:
	return test_day != "" or OS.get_cmdline_user_args().is_empty()

func today() -> String:
	return test_day if test_day != "" else Time.get_date_string_from_system()

func day_num(d: String) -> int:
	return int(Time.get_unix_time_from_datetime_string(d+"T00:00:00")/86400.0)

# ---------------- what is for sale ----------------

func plush_today() -> int:
	return day_num(today()) % PLUSH.size()

func plush_count() -> int:
	var n := 0
	for i in PLUSH.size():
		if plush & (1 << i):
			n += 1
	return n

func deal() -> Array:
	# The deal of the day: [kind, index] over the four home items and the two pets.
	var k := day_num(today()) % (HOME.size()+PETS.size())
	return ["home",k] if k < HOME.size() else ["pet",k-HOME.size()]

func home_price(i: int) -> int:
	var p := int(HOME[i][2])
	var dl := deal()
	return int(round(float(p)*(1.0-DEAL_OFF))) if (String(dl[0]) == "home" and int(dl[1]) == i) else p

func pet_price(i: int) -> int:
	var p := int(PETS[i][1])
	var dl := deal()
	return int(round(float(p)*(1.0-DEAL_OFF))) if (String(dl[0]) == "pet" and int(dl[1]) == i) else p

func pet_name(i: int) -> String:
	return String(g.PETS[int(PETS[i][0])][0])

func deal_text() -> String:
	var dl := deal()
	if String(dl[0]) == "home":
		return "%s  %s  (was %s)" % [String(HOME[int(dl[1])][1]),g._money(home_price(int(dl[1]))),g._money(int(HOME[int(dl[1])][2]))]
	return "%s  %s  (was %s)" % [pet_name(int(dl[1])),g._money(pet_price(int(dl[1]))),g._money(int(PETS[int(dl[1])][1]))]

func home_sig() -> int:
	return home*1000+plush

func spend(price: int, what: String) -> bool:
	if not live():
		return true
	if int(g.cash) < price:
		g._show_toast("%s costs %s. You have %s." % [what,g._money(price),g._money(int(g.cash))])
		return false
	g.cash -= price
	g._play_coin()
	g._refresh_hud()
	return true

func buy_plush() -> void:
	var i := plush_today()
	if plush & (1 << i):
		g._show_toast("You already have %s. A different plush is on the shelf tomorrow." % String(PLUSH[i][0]))
		return
	if not spend(PLUSH_PRICE,"The %s plush" % String(PLUSH[i][0])):
		return
	plush |= 1 << i
	plush_day = today()
	var msg := "You bought the %s plush: %d of %d. It sits on the shelf in My Home." % [String(PLUSH[i][0]),plush_count(),PLUSH.size()]
	if plush_count() >= PLUSH.size() and not set_paid:
		set_paid = true
		if live():
			g.cash += PLUSH_SET_PAY
		msg += " THE WHOLE SET! Collector's bonus +%s." % g._money(PLUSH_SET_PAY)
		g._feed_add("Collected all %d Civic Mall plushies" % PLUSH.size(),"")
	g._show_toast(msg)
	after_buy()

func buy_home(i: int) -> void:
	if home & (1 << i):
		return
	if not spend(home_price(i),String(HOME[i][1])):
		return
	home |= 1 << i
	g._show_toast("Bought the %s. It is waiting for you in My Home (Menu > GO > My World)." % String(HOME[i][1]))
	after_buy()

func buy_pet(i: int) -> void:
	var idx := int(PETS[i][0])
	if int(g.pet_own) & (1 << idx):
		g.pet_on = idx
		g._market_apply()
		g._show_toast("%s is with you now." % pet_name(i))
		after_buy()
		return
	if bool(PETS[i][2]) and not (g.range_in != null and String(g.range_in.gold_day) != ""):
		g._show_toast("%s only goes home with a gold medallist. Win gold at the Police Training Range first." % pet_name(i))
		return
	if not spend(pet_price(i),pet_name(i)):
		return
	g.pet_own = int(g.pet_own) | (1 << idx)
	g.pet_on = idx
	g._market_apply()
	g._show_toast("%s is yours! Swap pets any time at the Pet Palace in the Harbor Dome." % pet_name(i))
	after_buy()

func buy_snack(i: int) -> void:
	var s: Array = SNACKS[i]
	if not spend(int(s[1]),String(s[0])):
		return
	if String(s[2]) == "speed":
		if g.cafe != null:
			g.cafe.boost_until = Time.get_ticks_msec()/1000.0+90.0
		g._show_toast("%s: you run 20%% faster for 90 seconds." % String(s[0]))
	else:
		var hr := int(Time.get_unix_time_from_system()/3600.0)
		if int(snack_hour.get(String(s[0]),-1)) != hr:
			snack_hour[String(s[0])] = hr
			if live() and not g.legacy_rules:
				g.bonus_xp += 15
			g._show_toast("%s: delicious. +15 XP." % String(s[0]))
		else:
			g._show_toast("%s: delicious. (The XP comes once an hour.)" % String(s[0]))
	after_buy()

func after_buy() -> void:
	act_key = ""
	g._refresh_hud()
	if test_day == "" and live():
		g._save_progress()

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
	lb.outline_modulate = Color(0,0,0,0.6)
	lb.position = pos
	lb.rotation.y = yaw
	(parent if parent != null else root).add_child(lb)
	return lb

func shadow(pos: Vector3, size: Vector2, parent: Node3D = null) -> void:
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
		gr.set_color(0,Color(0.05,0.05,0.08,0.34))
		gr.set_color(1,Color(0.05,0.05,0.08,0.0))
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
	mi.position = Vector3(pos.x,pos.y+0.03,pos.z)
	mi.rotation.x = -PI/2.0
	(parent if parent != null else root).add_child(mi)

func plush_toy(pos: Vector3, i: int, parent: Node3D, sc := 1.0) -> void:
	var col := Color(String(PLUSH[i][1]))
	var n := Node3D.new()
	n.position = pos
	n.scale = Vector3.ONE*sc
	parent.add_child(n)
	ball(Vector3(0,0.16,0),Vector3(0.3,0.3,0.26),m(col,0.95),n)
	ball(Vector3(0,0.38,0),Vector3(0.24,0.22,0.22),m(col,0.95),n)
	for sx: float in [-1.0,1.0]:
		ball(Vector3(sx*0.09,0.5,0),Vector3(0.09,0.09,0.06),m(col.darkened(0.15),0.95),n)
		ball(Vector3(sx*0.05,0.4,0.1),Vector3(0.035,0.035,0.03),m(Color("1c1c22"),0.4),n)
		ball(Vector3(sx*0.15,0.12,0.06),Vector3(0.1,0.1,0.1),m(col.darkened(0.1),0.95),n)

# ---------------- the doorway at Civic Mall ----------------

func build_door() -> void:
	if door != null:
		return
	door = Node3D.new()
	door.name = "MallDoor"
	door.position = DOOR_AT
	door.rotation.y = PI
	g.add_child(door)
	var stone := m(Color("f1e9e2"),0.5)
	var trim := m(Color("d9567a"),0.5)
	bx(Vector3(-1.9,1.8,0),Vector3(1.4,3.6,0.5),stone,door)
	bx(Vector3(1.9,1.8,0),Vector3(1.4,3.6,0.5),stone,door)
	bx(Vector3(0,3.3,0),Vector3(5.2,0.8,0.55),stone,door)
	bx(Vector3(0,3.75,0.05),Vector3(5.4,0.12,0.65),trim,door)
	bx(Vector3(-1.15,1.35,0.05),Vector3(0.12,2.7,0.55),m(Color("c9cdd2"),0.3,0.7),door)
	bx(Vector3(1.15,1.35,0.05),Vector3(0.12,2.7,0.55),m(Color("c9cdd2"),0.3,0.7),door)
	bx(Vector3(0,1.35,-0.05),Vector3(2.2,2.7,0.06),m(Color("fff0d8"),0.4,0.0,1.6),door)
	bx(Vector3(0,0.03,1.2),Vector3(2.2,0.05,1.3),trim,door)
	label3("CIVIC MALL  ·  WALK IN",Vector3(0,3.3,0.3),56,Color("7a1f3a"),0.0,0.005,door).outline_modulate = Color(1,1,1,0.5)
	label3("Shops  ·  deal of the day  ·  mall quests",Vector3(0,2.84,0.32),30,Color("3a2a2e"),0.0,0.005,door).outline_size = 0

# ---------------- the atrium ----------------

func build() -> void:
	if root != null:
		return
	root = Node3D.new()
	root.name = "MallInside"
	root.position = C
	g.add_child(root)
	var hw := W*0.5
	var hd := D*0.5
	bx(Vector3(0,-0.25,0),Vector3(W+10.0,0.5,D+10.0),m(Color("e9e4dc"),0.25))
	solid(Vector3(0,-0.25,0),Vector3(W+10.0,0.5,D+10.0))
	# polished tiles: a soft checker with a darker walkway band
	for ix in 13:
		for iz in 9:
			if (ix+iz) % 2 == 0:
				bx(Vector3(-hw+1.0+float(ix)*2.0,0.006,-hd+1.0+float(iz)*2.0),Vector3(1.96,0.012,1.96),m(Color("f6f2ec"),0.18))
	bx(Vector3(0,0.012,-3.6),Vector3(W-1.0,0.014,0.5),m(Color("c9a15a"),0.3,0.4))
	var wall := m(Color("f7f3ee"),0.85)
	quad(Vector3(0,H*0.5,-hd),Vector2(W,H),0.0,wall)
	quad(Vector3(0,H*0.5,hd),Vector2(W,H),PI,wall)
	quad(Vector3(-hw,H*0.5,0),Vector2(D,H),PI/2.0,wall)
	quad(Vector3(hw,H*0.5,0),Vector2(D,H),-PI/2.0,wall)
	var top_q := quad(Vector3(0,H,0),Vector2(W,D),0.0,m(Color("e8ecf2"),0.9),PI/2.0)
	top_q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_DOUBLE_SIDED
	# a glowing skylight grid
	var sky := m(Color("dff1ff"),0.4,0.0,1.5)
	for sx in 4:
		for sz in 2:
			var sp := quad(Vector3(-7.5+float(sx)*5.0,H-0.02,-1.0+float(sz)*4.5-1.2),Vector2(3.8,3.2),0.0,sky,PI/2.0)
			sp.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for wp in [[Vector3(0,H*0.5,-hd-0.3),Vector3(W+1.0,H,0.6)],[Vector3(0,H*0.5,hd+0.3),Vector3(W+1.0,H,0.6)],[Vector3(-hw-0.3,H*0.5,0),Vector3(0.6,H,D+1.0)],[Vector3(hw+0.3,H*0.5,0),Vector3(0.6,H,D+1.0)],[Vector3(0,H+0.2,0),Vector3(W,0.3,D)]]:
		solid(wp[0],wp[1])
	for lp in [Vector3(-8,3.8,-4),Vector3(0,3.8,-4),Vector3(8,3.8,-4),Vector3(-8,3.8,3),Vector3(0,4.0,3),Vector3(8,3.8,3)]:
		var ol := OmniLight3D.new()
		ol.light_color = Color("fff3e0")
		ol.light_energy = 1.5
		ol.omni_range = 12.0
		ol.omni_attenuation = 1.2
		ol.shadow_enabled = false
		ol.position = lp
		root.add_child(ol)
	entrance(hd)
	centre()
	shop_front(-8.2,"GIFTBOX","e0566b","a plush a day")
	shop_front(0.0,"BITES","f2a23a","snacks")
	shop_front(8.2,"PAWS","4fb58a","pets")
	giftbox()
	bites()
	paws()
	nest(hw)
	info(hw)

func entrance(hd: float) -> void:
	var steel := m(Color("c9cdd2"),0.3,0.7)
	bx(Vector3(-1.15,1.35,hd-0.06),Vector3(0.12,2.7,0.12),steel)
	bx(Vector3(1.15,1.35,hd-0.06),Vector3(0.12,2.7,0.12),steel)
	bx(Vector3(0,2.72,hd-0.06),Vector3(2.42,0.12,0.12),steel)
	bx(Vector3(0,1.35,hd-0.03),Vector3(2.2,2.7,0.04),m(Color("bfe2ff"),0.2,0.0,1.1))
	bx(Vector3(0,0.035,MAT.z),Vector3(2.0,0.03,1.1),m(Color("d9567a"),0.9))
	label3("EXIT",Vector3(0,3.1,hd-0.1),48,Color("7a1f3a"),PI,0.004)
	for sx: float in [-1.0,1.0]:
		planter(Vector3(sx*3.2,0,7.9),1.3)

func planter(pos: Vector3, tall: float) -> void:
	cyl(pos+Vector3(0,0.3,0),0.42,0.34,0.6,m(Color("f1e9e2"),0.5))
	cyl(pos+Vector3(0,0.6,0),0.38,0.38,0.03,m(Color("3a2a1e"),0.95))
	cyl(pos+Vector3(0,0.6+tall*0.3,0),0.035,0.05,tall*0.6,m(Color("6a5238"),0.8))
	var greens := [Color("3f8a52"),Color("4f9c5e"),Color("2f7444")]
	for k in 7:
		var a := float(k)*0.9
		ball(pos+Vector3(sin(a)*0.3,0.75+tall*(0.45+0.1*float(k % 3)),cos(a)*0.3),Vector3(0.62,0.44,0.62),m(greens[k % 3],0.75))
	solid(pos+Vector3(0,0.5,0),Vector3(0.7,1.0,0.7))
	shadow(pos,Vector2(1.7,1.7))

func bench(pos: Vector3, yaw: float) -> void:
	var h := Node3D.new()
	h.position = pos
	h.rotation.y = yaw
	root.add_child(h)
	bx(Vector3(0,0.44,0),Vector3(1.9,0.07,0.5),m(Color("b98a55"),0.5),h)
	for sx: float in [-0.8,0.8]:
		bx(Vector3(sx,0.21,0),Vector3(0.08,0.42,0.44),m(Color("c9cdd2"),0.3,0.7),h)
	shadow(Vector3.ZERO,Vector2(2.6,1.2),h)

func centre() -> void:
	# The heart of the atrium: a round planter with a tree, ringed by benches. Mia waits here.
	cyl(Vector3(0,0.3,0.6),1.5,1.5,0.6,m(Color("f1e9e2"),0.4))
	cyl(Vector3(0,0.61,0.6),1.38,1.38,0.03,m(Color("3a2a1e"),0.95))
	cyl(Vector3(0,1.7,0.6),0.12,0.18,2.2,m(Color("6a5238"),0.8))
	var greens := [Color("3f8a52"),Color("4f9c5e"),Color("2f7444"),Color("5aa868")]
	for k in 11:
		var a := float(k)*0.63
		ball(Vector3(sin(a)*0.9,2.9+0.35*float(k % 3),0.6+cos(a)*0.9),Vector3(1.5,1.1,1.5),m(greens[k % 4],0.75))
	solid(Vector3(0,0.6,0.6),Vector3(2.6,1.2,2.6))
	shadow(Vector3(0,0,0.6),Vector2(5.0,5.0))
	bench(Vector3(0,0,2.9),0.0)
	bench(Vector3(-4.5,0,5.2),0.0)
	bench(Vector3(4.8,0,5.6),0.0)
	planter(Vector3(-5.0,0,-2.2),1.1)
	planter(Vector3(5.2,0,-2.4),1.1)
	var look := {"Shirt":Color("d98a5a"),"Pants":Color("2a2a2e"),"Skin":Color("e6c2a0"),"Hair":Color("2a1a12"),"Shoes":Color("2a2a2a"),"Eye":Color("1c1c22")}
	person(2,look,Vector3(0.9,0,2.9),PI,0.44,"Mia")

func person(variant: int, look: Dictionary, pos: Vector3, yaw: float, sit_h := -1.0, name := "") -> Dictionary:
	var pp: Dictionary = g._make_person(root,variant,look)
	if pp.is_empty():
		return {}
	var pr: Node3D = pp["root"]
	pr.position = pos
	pr.rotation.y = yaw
	if sit_h >= 0.0:
		g._sit_pose(pp,sit_h,0.0)
	if name != "":
		var lb := label3(name,Vector3(0,2.15 if sit_h < 0.0 else 1.7,0),40,Color("ffe9a8"),0.0,0.005,pr)
		lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	return pp

func keeper(variant: int, shirt: String, pos: Vector3, yaw := PI) -> void:
	var look := {"Shirt":Color(shirt),"Pants":Color("2a2a2e"),"Skin":[Color("ac7552"),Color("e0b48c"),Color("8c5a3a"),Color("d9a878")][variant % 4],"Hair":Color("1e140e"),"Shoes":Color("2a2a2a"),"Eye":Color("1c1c22")}
	var pp := person(variant,look,pos,yaw)
	if not pp.is_empty():
		staff.append({"person":pp,"ph":float(variant)*1.9,"yaw":yaw})

func shop_front(x: float, name: String, col: String, sub: String) -> void:
	# A shop bay on the back wall: coloured back panel, a lit sign, side fins and a counter.
	var c := Color(col)
	var hd := D*0.5
	quad(Vector3(x,H*0.5,-hd+0.01),Vector2(7.2,H),0.0,m(c.lightened(0.55),0.85))
	bx(Vector3(x,3.75,-hd+0.35),Vector3(7.2,0.9,0.7),m(c,0.5))
	label3(name,Vector3(x,3.82,-hd+0.72),88,Color("ffffff"),0.0,0.005).outline_modulate = Color(c.darkened(0.5),0.9)
	label3(sub,Vector3(x,3.42,-hd+0.72),30,Color("fff5dc"),0.0,0.005)
	for sx: float in [-3.6,3.6]:
		bx(Vector3(x+sx,H*0.5,-hd+1.0),Vector3(0.16,H,2.0),m(Color("f1e9e2"),0.6))
	bx(Vector3(x,0.5,-6.6),Vector3(4.6,1.0,0.7),m(Color("fbf8f3"),0.5))
	bx(Vector3(x,1.03,-6.6),Vector3(4.8,0.06,0.9),m(c.darkened(0.1),0.35))
	bx(Vector3(x,0.06,-6.22),Vector3(4.6,0.12,0.04),m(c,0.5,0.0,0.5))
	solid(Vector3(x,0.6,-6.6),Vector3(4.8,1.2,0.9))
	shadow(Vector3(x,0,-6.2),Vector2(5.6,1.8))
	bx(Vector3(x,0.014,-5.2),Vector3(6.6,0.016,1.6),m(c.lightened(0.35),0.3))

func giftbox() -> void:
	var x := -8.2
	var hd := D*0.5
	# shelves of plushies behind the counter: today's one stands on the counter under a spotlight
	for row in 3:
		bx(Vector3(x,1.2+float(row)*0.75,-hd+0.3),Vector3(6.2,0.06,0.5),m(Color("f1e9e2"),0.5))
		for k in 8:
			plush_toy(Vector3(x-2.7+float(k)*0.77,1.23+float(row)*0.75,-hd+0.3),(k+row*3) % PLUSH.size(),root,0.9)
	var i := plush_today()
	cyl(Vector3(x+1.3,1.12,-6.6),0.32,0.36,0.12,m(Color("ffd86a"),0.3,0.5))
	plush_toy(Vector3(x+1.3,1.18,-6.6),i,root,1.5)
	label3("TODAY\n%s" % String(PLUSH[i][0]),Vector3(x+1.3,2.25,-6.5),34,Color("7a1f3a"),0.0,0.004).outline_modulate = Color(1,1,1,0.6)
	for k in 3:
		bx(Vector3(x-1.6+float(k)*0.5,1.2,-6.6),Vector3(0.34,0.28,0.34),m([Color("e0566b"),Color("5a8fb0"),Color("d9b84a")][k],0.6))
		bx(Vector3(x-1.6+float(k)*0.5,1.2,-6.6),Vector3(0.36,0.06,0.36),m(Color("fbf8f3"),0.6))
	keeper(0,"e0566b",Vector3(x-0.3,0,-7.6))

func bites() -> void:
	var hd := D*0.5
	bx(Vector3(0,2.2,-hd+0.2),Vector3(5.6,1.4,0.08),m(Color("2a2420"),0.85))
	var lines := "BITES\n"
	for s in SNACKS:
		lines += "%s   $%d\n" % [String(s[0]),int(s[1])]
	label3(lines,Vector3(0,2.2,-hd+0.26),30,Color("fff5dc"),0.0,0.0045)
	var cols := [Color("e8c9a0"),Color("f2a23a"),Color("d98a5a")]
	for k in 3:
		cyl(Vector3(-1.2+float(k)*1.2,1.08,-6.6),0.26,0.26,0.02,m(Color("fbf8f3"),0.3))
		for j in 3:
			ball(Vector3(-1.2+float(k)*1.2+0.12*float(j-1),1.15,-6.6+0.06*float(j % 2)),Vector3(0.13,0.1,0.13),m(cols[k],0.8))
	cyl(Vector3(1.9,1.3,-6.7),0.14,0.11,0.5,m(Color(0.95,0.8,0.6,0.7),0.2))
	keeper(1,"f2a23a",Vector3(0.4,0,-7.6))

func paws() -> void:
	var x := 8.2
	# two podiums with the pets sold only here, and three little pens for the helper quest
	for k in 2:
		var px := x-1.2+float(k)*2.4
		cyl(Vector3(px,1.14,-6.6),0.4,0.44,0.16,m(Color("ffd86a"),0.3,0.5))
		var pn := Node3D.new()
		pn.position = Vector3(px,1.22,-6.6)
		pn.scale = Vector3.ONE*0.75
		root.add_child(pn)
		g._build_pet(pn,int(PETS[k][0]))
	for k in 3:
		var fp: Vector3 = SPOTS["f%d" % (k+1)]
		var pc := fp+Vector3(0,0,-1.25)
		bx(pc+Vector3(0,0.03,0),Vector3(1.3,0.04,1.1),m(Color("e8d9b8"),0.9))
		for e in [[Vector3(0,0.28,0.55),Vector3(1.3,0.5,0.05)],[Vector3(-0.65,0.28,0),Vector3(0.05,0.5,1.1)],[Vector3(0.65,0.28,0),Vector3(0.05,0.5,1.1)]]:
			bx(pc+(e[0] as Vector3),e[1],m(Color(0.85,0.95,1.0,0.3),0.1))
		var pn2 := Node3D.new()
		pn2.position = pc+Vector3(0,0.05,-0.1)
		pn2.scale = Vector3.ONE*0.8
		root.add_child(pn2)
		g._build_pet(pn2,[1,2,4][k])
		cyl(pc+Vector3(0.4,0.08,0.35),0.11,0.09,0.07,m(Color("d9567a"),0.5))
		solid(pc+Vector3(0,0.3,0),Vector3(1.3,0.6,1.1))
	keeper(2,"4fb58a",Vector3(x+0.4,0,-7.6))

func home_model(id: String, parent: Node3D, at: Vector3, yaw: float) -> void:
	# The same four pieces stand in the NEST showroom and, once bought, in My Home.
	var n := Node3D.new()
	n.position = at
	n.rotation.y = yaw
	parent.add_child(n)
	if id == "tv":
		bx(Vector3(0,0.3,0),Vector3(2.0,0.6,0.45),m(Color("3b2a1f"),0.5),n)
		bx(Vector3(0,1.25,-0.08),Vector3(1.9,1.1,0.07),m(Color("15171c"),0.3),n)
		bx(Vector3(0,1.25,-0.04),Vector3(1.78,0.98,0.02),m(Color("6fb7ff"),0.3,0.0,1.2),n)
		bx(Vector3(0,0.65,-0.05),Vector3(0.3,0.12,0.12),m(Color("15171c"),0.4),n)
	elif id == "fish":
		bx(Vector3(0,0.4,0),Vector3(1.5,0.8,0.5),m(Color("2b2622"),0.5),n)
		bx(Vector3(0,1.15,0),Vector3(1.45,0.7,0.46),m(Color(0.35,0.75,0.95,0.45),0.05,0.0,0.4),n)
		bx(Vector3(0,0.84,0),Vector3(1.4,0.06,0.42),m(Color("d9c7a8"),0.9),n)
		for k in 5:
			ball(Vector3(-0.5+float(k)*0.25,1.0+0.12*float(k % 3),0.05*float(k % 2)),Vector3(0.12,0.07,0.04),m([Color("ff8a3a"),Color("ffd23f"),Color("e0566b")][k % 3],0.4,0.0,0.6),n)
		bx(Vector3(-0.5,0.98,0),Vector3(0.04,0.25,0.04),m(Color("3f8a52"),0.8),n)
	elif id == "arcade":
		bx(Vector3(0,0.9,0),Vector3(0.8,1.8,0.8),m(Color("2a1f4a"),0.5),n)
		var scr := bx(Vector3(0,1.35,0.36),Vector3(0.62,0.5,0.06),m(Color("7bffb0"),0.3,0.0,1.4),n)
		scr.rotation.x = -0.25
		bx(Vector3(0,0.98,0.44),Vector3(0.7,0.08,0.3),m(Color("15171c"),0.4),n)
		cyl(Vector3(-0.15,1.08,0.46),0.02,0.02,0.14,m(Color("e0566b"),0.4),n)
		bx(Vector3(0,1.72,0.3),Vector3(0.8,0.2,0.24),m(Color("ff5fd2"),0.4,0.0,1.2),n)
	elif id == "piano":
		var black := m(Color("101114"),0.12,0.2)
		bx(Vector3(0,0.82,0),Vector3(1.5,0.24,1.9),black,n)
		bx(Vector3(0,0.86,1.02),Vector3(1.5,0.1,0.3),black,n)
		bx(Vector3(0,0.93,1.02),Vector3(1.36,0.02,0.2),m(Color("fbf8f3"),0.3),n)
		for lg in [Vector3(-0.65,0.35,0.85),Vector3(0.65,0.35,0.85),Vector3(0,0.35,-0.8)]:
			bx(lg,Vector3(0.09,0.7,0.09),black,n)
		var lid := bx(Vector3(0.2,1.3,-0.1),Vector3(1.45,0.04,1.7),black,n)
		lid.rotation.z = 0.5
		bx(Vector3(0,0.3,1.6),Vector3(0.7,0.08,0.34),m(Color("3b2a1f"),0.5),n)

func nest(hw: float) -> void:
	# The furniture showroom along the left wall.
	quad(Vector3(-hw+0.01,H*0.5,1.0),Vector2(9.0,H),PI/2.0,m(Color("e3ecf5"),0.85))
	bx(Vector3(-hw+0.35,3.75,1.0),Vector3(0.7,0.9,6.4),m(Color("5a8fb0"),0.5))
	label3("NEST",Vector3(-hw+0.72,3.82,1.0),88,Color("ffffff"),PI/2.0,0.005).outline_modulate = Color("2f4f66")
	label3("for your home",Vector3(-hw+0.72,3.42,1.0),30,Color("fff5dc"),PI/2.0,0.005)
	bx(Vector3(-11.3,0.02,1.0),Vector3(3.0,0.02,8.4),m(Color("cfdcea"),0.9))
	var zs := [-2.2,-0.2,1.9,4.2]
	for i in HOME.size():
		home_model(String(HOME[i][0]),root,Vector3(-12.0 if i != 3 else -11.5,0.03,float(zs[i])),PI/2.0)
		label3("%s" % String(HOME[i][1]),Vector3(-10.2,0.25,float(zs[i])),26,Color("2f4f66"),PI/2.0,0.004).outline_size = 0
	solid(Vector3(-11.9,0.9,1.0),Vector3(1.8,1.8,8.4))
	keeper(3,"5a8fb0",Vector3(-10.9,0,3.0),-PI/2.0)

func info(hw: float) -> void:
	quad(Vector3(hw-0.01,H*0.5,1.0),Vector2(7.0,H),-PI/2.0,m(Color("f6e7ee"),0.85))
	bx(Vector3(hw-0.35,3.75,1.0),Vector3(0.7,0.9,5.2),m(Color("d9567a"),0.5))
	label3("INFO",Vector3(hw-0.72,3.82,1.0),88,Color("ffffff"),-PI/2.0,0.005).outline_modulate = Color("7a1f3a")
	bx(Vector3(11.0,0.5,1.0),Vector3(0.8,1.0,3.6),m(Color("fbf8f3"),0.5))
	bx(Vector3(11.0,1.03,1.0),Vector3(1.0,0.06,3.8),m(Color("d9567a"),0.35))
	solid(Vector3(11.0,0.6,1.0),Vector3(1.0,1.2,3.8))
	shadow(Vector3(10.7,0,1.0),Vector2(2.0,4.6))
	bx(Vector3(hw-0.08,2.2,1.0),Vector3(0.08,1.5,4.4),m(Color("2a2420"),0.85))
	deal_lb = label3("",Vector3(hw-0.14,2.2,1.0),32,Color("fff5dc"),-PI/2.0,0.0045)
	deal_lb.text = "DEAL OF THE DAY  -%d%%\n%s\nPlush of the day: %s" % [int(DEAL_OFF*100.0),deal_text(),String(PLUSH[plush_today()][0])]
	bx(Vector3(10.9,1.12,-0.6),Vector3(0.5,0.1,0.6),m(Color("e0566b"),0.6))
	keeper(1,"d9567a",Vector3(12.0,0,1.0),PI/2.0)

func home_items(h: Node3D) -> void:
	# Called by My Home when it builds the house: what you bought at NEST, and your plush shelf.
	var spots := {"tv":[Vector3(8.55,0.06,2.6),-PI/2.0],"fish":[Vector3(-3.6,0.06,5.5),PI],"arcade":[Vector3(3.2,0.06,5.4),PI],"piano":[Vector3(-5.6,0.08,0.6),PI/2.0]}
	for i in HOME.size():
		if home & (1 << i):
			var s: Array = spots[String(HOME[i][0])]
			home_model(String(HOME[i][0]),h,s[0],float(s[1]))
	if plush != 0:
		bx(Vector3(-8.55,1.1,-0.6),Vector3(0.34,0.06,2.8),m(Color("7a5536"),0.5),h)
		bx(Vector3(-8.55,0.55,-0.6),Vector3(0.34,0.06,2.8),m(Color("7a5536"),0.5),h)
		for i in PLUSH.size():
			if plush & (1 << i):
				var n := Node3D.new()
				n.position = Vector3(-8.5,(1.13 if i < 4 else 0.58),-1.6+float(i % 4)*0.66)
				n.rotation.y = PI/2.0
				h.add_child(n)
				plush_toy(Vector3.ZERO,i,n,0.95)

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
	g.paris.list[0].move_player(C+Vector3(0,0.9,6.8))
	g.player.rotation.y = 0.0
	g.cam_yaw = 0.0
	armed = false
	g._refresh_hud()

func leave() -> void:
	if g.player == null or (g.paris.list as Array).is_empty():
		return
	g.paris.list[0].move_player(DOOR_AT+Vector3(0,0.9,-2.8))
	armed = false
	g._refresh_hud()

# ---------------- today's quests ----------------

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
	if id == "gift":
		var gifts := [["A silk scarf",220],["A scented candle",160],["A tiny cactus",120],["A box of mochi",180],["A notebook",140]]
		var opts: Array = []
		for k in 3:
			var gk: Array = gifts[(n+k*2) % gifts.size()]
			opts.append(["%s  $%d" % [gk[0],int(gk[1])],gk])
		out = [
			{"at":"gift","text":"It is Mia's birthday. Choose a gift at GIFTBOX","opts":opts,"set":"item","ask":"What would Mia like?"},
			{"at":"","text":"Pay for {item}","btn":"PAY ${price}","pay":"item"},
			{"at":"wrap","text":"Have it gift-wrapped at the INFO desk","btn":"WRAP IT, PLEASE","t":3.0,"busy":"Wrapping {item}..."},
			{"at":"mia","text":"Give Mia her present. She is on the bench by the tree","btn":"HAPPY BIRTHDAY!","say":"Mia: You remembered! I love it. Thank you!"},
		]
	elif id == "bag":
		var look: Array = ["b1","b2","b3","b4"]
		var a := n % 4
		out = [{"at":"info","text":"Someone at the INFO desk has lost a shopping bag. Ask about it","btn":"CAN I HELP?","say":"Info desk: A blue shopping bag, left somewhere in the atrium. Thank you!"}]
		for k in 3:
			out.append({"at":look[(a+k) % 4],"text":"Look for the blue shopping bag","btn":"LOOK HERE","t":1.8,"busy":"Looking...","pose":"wipe","say":"There it is: the blue bag!" if k == 2 else "Not here. Try the next spot."})
		out.append({"at":"info","text":"Hand the bag in at the INFO desk","btn":"HERE IT IS","say":"Info desk: The owner will be so relieved. Thank you!"})
	elif id == "taste":
		out = [{"at":"bites","text":"BITES is testing new snacks. Ask to try them","btn":"I'LL TRY THEM","say":"BITES: Three samples coming up. Tell us your favourite!"}]
		for k in 3:
			out.append({"at":"","text":"Try sample %d of 3" % (k+1),"btn":"TASTE IT","t":2.2,"busy":["Sweet and creamy.","Crunchy, a little spicy.","Sticky, warm, perfect."][k],"pose":"sip"})
		out.append({"at":"","text":"Which one was best?","opts":[["Sample 1: sweet and creamy",0],["Sample 2: crunchy and spicy",0],["Sample 3: sticky and warm",0]],"set":"fav","say":"BITES: Noted! That one goes on the menu."})
	elif id == "errands":
		var list := [["gift","a birthday card",60],["bites","a box of buns",120],["paws","a bag of pet treats",90],["nest","a desk lamp bulb",40]]
		out = []
		for k in 3:
			var e: Array = list[(n+k) % list.size()]
			out.append({"at":String(e[0]),"text":"Shopping list %d of 3: buy %s" % [k+1,String(e[1])],"btn":"BUY  $%d" % int(e[2]),"cost":int(e[2])})
		out.append({"at":"mia","text":"Show Mia you got everything","btn":"ALL DONE","say":"Mia: Faster than me. Next time you do my list too!"})
	elif id == "deal":
		var dl := deal()
		var where := "nest" if String(dl[0]) == "home" else "paws"
		out = [
			{"at":"info","text":"Read the deal of the day on the INFO board","btn":"READ THE BOARD","say":"Deal of the day: %s." % deal_text()},
			{"at":where,"text":"Go and look at it in the shop","btn":"TAKE A LOOK","t":2.5,"busy":"Hmm. That is a good price."},
			{"at":"gift","text":"Check today's plush at GIFTBOX too","btn":"TAKE A LOOK","t":2.0,"busy":"Today's plush: %s." % String(PLUSH[plush_today()][0])},
		]
	elif id == "pets":
		out = [{"at":"paws","text":"PAWS needs a hand at feeding time. Offer to help","btn":"I CAN HELP","say":"PAWS: Lovely! A scoop of food for each of the three pens."}]
		for k in 3:
			out.append({"at":"f%d" % (k+1),"text":"Feed the pet in pen %d" % (k+1),"btn":"FILL THE BOWL","t":2.4,"busy":"Munch munch...","pose":"water"})
		out.append({"at":"paws","text":"Tell PAWS they are all fed","btn":"ALL FED!","say":"PAWS: They adore you already. Thank you!"})
	return out

func fmt(text: String) -> String:
	var s := text
	var it = pick.get("item")
	if it is Array:
		s = s.replace("{item}",String(it[0]).to_lower()).replace("{price}",str(int(it[1])))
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
	g._show_toast("MALL QUEST %d of 3: %s. Follow the yellow arrow." % [done.size()+1,String(NAMES[q])])

func drop_quest() -> void:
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
	var price := int(S.get("cost",0))
	if S.has("pay"):
		var pk = pick.get(String(S["pay"]))
		price = int(pk[1]) if pk is Array else 0
	if price > 0:
		if live():
			if int(g.cash) >= price:
				g.cash -= price
			else:
				g._show_toast("You are a little short today, so this one is on the house.")
		g._play_coin()
		g._refresh_hud()
	if float(S.get("t",0.0)) > 0.0:
		act_len = float(S["t"])
		act_t = act_len
		phase = 2
		act_key = ""
	else:
		complete()

func complete() -> void:
	var S: Dictionary = steps[si]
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
		g.round_day.mark("mall")
	if live():
		g.cash += PAY
		if not g.legacy_rules:
			g.bonus_xp += XP
		g._play_coin()
	var msg := "MALL QUEST DONE: %s  +%s and %d XP." % [String(NAMES[id]),g._money(PAY),XP]
	if left_today().is_empty() and not all_paid:
		all_paid = true
		if live():
			g.cash += ALL_PAY
			if not g.legacy_rules:
				g.bonus_xp += ALL_XP
		msg += " ALL THREE DONE TODAY: bonus +%s and %d XP. New quests tomorrow!" % [g._money(ALL_PAY),ALL_XP]
		g._feed_add("All three mall quests finished at Civic Mall.","")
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
	if not inside():
		var dd := Vector2(p.x-DOOR_AT.x,p.z-DOOR_AT.z).length()
		if dd > 3.5:
			armed = true
		elif dd < 1.3 and armed and absf(p.y-DOOR_AT.y) < 3.0 and not g.driving and not g.paused:
			go()
			return
		if was_in:
			was_in = false
			drop_quest()
		if layer != null:
			layer.visible = false
		hide_ring()
		return
	if not was_in:
		was_in = true
		enter()
	for s in staff:
		g._pose_person(s["person"],t*2.0+float(s["ph"]),0.0)
		((s["person"] as Dictionary)["root"] as Node3D).rotation.y = float(s["yaw"])+sin(t*0.35+float(s["ph"]))*0.4
	var lp := p-C
	var on_mat := Vector2(lp.x-MAT.x,lp.z-MAT.z).length() < 0.8
	if not on_mat and lp.z < 6.2:
		armed = true
	elif on_mat and armed and not g.paused:
		leave()
		return
	quest_tick(delta)

func enter() -> void:
	if day != today():
		roll(today())
	visits += 1
	var busy_day: bool = (g.day_run != null and int(g.day_run.step) >= 0) or (g.day_jobs != null and bool(g.day_jobs.on))
	if left_today().is_empty():
		g._show_toast("Welcome back to Civic Mall. Today's mall quests are done. Deal of the day: %s." % deal_text())
	elif busy_day:
		g._show_toast("Welcome to Civic Mall. Finish your day first, then come back for today's mall quests.")
	else:
		start_next()

func near_shop() -> String:
	var lp: Vector3 = g.player.position-C
	for s in SHOPS:
		var sp: Vector3 = SPOTS[s]
		if Vector2(lp.x-sp.x,lp.z-sp.z).length() < REACH:
			return String(s)
	return ""

func quest_tick(delta: float) -> void:
	build_ui()
	var busy_day: bool = (g.day_run != null and int(g.day_run.step) >= 0) or (g.day_jobs != null and bool(g.day_jobs.on))
	layer.visible = not g.paused
	var shop := near_shop()
	if q == "" or busy_day:
		hide_ring()
		if next_t > 0.0 and not busy_day:
			next_t -= delta
			if next_t <= 0.0:
				start_next()
		head_lb.text = "MALL QUESTS  ·  %d/3" % done.size()
		step_lb.text = ("All three done today. New quests tomorrow.\nDeal: %s" % deal_text()) if left_today().is_empty() else ("Finish your day first." if busy_day else "Next quest coming up...")
		shop_card(shop)
		return
	var S: Dictionary = steps[si]
	head_lb.text = "MALL QUESTS  ·  %d/3  ·  %s" % [done.size()+1,String(NAMES[q])]
	var hint := "Follow the yellow arrow."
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
			if Vector2(pp.x-tg.x,pp.z-tg.z).length() < REACH:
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
	if phase == 0:
		shop_card(shop)
	else:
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

# ---------------- screen ----------------

func build_ui() -> void:
	if layer != null:
		return
	layer = CanvasLayer.new()
	layer.layer = 5
	g.add_child(layer)
	box = PanelContainer.new()
	box.add_theme_stylebox_override("panel",g._panel(Color(0.2,0.08,0.13,0.9),16))
	box.position = Vector2(18,246)
	layer.add_child(box)
	var mg := MarginContainer.new()
	for side in ["left","right","top","bottom"]:
		mg.add_theme_constant_override("margin_"+side,12)
	box.add_child(mg)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",6)
	mg.add_child(col)
	head_lb = g._label("MALL QUESTS",18,Color("ffc2d4"))
	col.add_child(head_lb)
	step_lb = g._label("",17,Color("fdf3f6"))
	step_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	step_lb.custom_minimum_size.x = 270
	col.add_child(step_lb)
	act_box = PanelContainer.new()
	act_box.add_theme_stylebox_override("panel",g._panel(Color(0.2,0.08,0.13,0.94),18))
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
	b.custom_minimum_size = Vector2(480,52)
	b.add_theme_font_size_override("font_size",18)
	var c := Color(col)
	b.add_theme_stylebox_override("normal",g._panel(c,14))
	b.add_theme_stylebox_override("hover",g._panel(c.lightened(0.12),14))
	b.add_theme_stylebox_override("pressed",g._panel(c.darkened(0.2),14))
	return b

func clear_card() -> void:
	for c in act_col.get_children():
		if c is Button:
			g.touch_buttons.erase(c)
		act_col.remove_child(c)
		c.queue_free()

func head(text: String) -> void:
	var lb: Label = g._label(text,19,Color("fff5dc"))
	lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lb.custom_minimum_size.x = 480
	act_col.add_child(lb)

func card() -> void:
	if q == "" or phase == 0:
		return
	var S: Dictionary = steps[si]
	var key := "q/%s/%d/%d" % [q,si,phase]
	if key == act_key:
		return
	act_key = key
	clear_card()
	if phase == 2:
		head(fmt(String(S.get("busy","..."))))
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
		head(fmt(String(S.get("ask",S["text"]))))
		var opts: Array = S["opts"]
		for i in opts.size():
			act_col.add_child(big(String(opts[i][0]),tap.bind(i),"8a3a55"))
	else:
		act_col.add_child(big(fmt(String(S.get("btn","OK"))),tap.bind(-1),"2f7d4f"))
	act_box.show()
	act_box.size = Vector2.ZERO
	act_box.reset_size()

func shop_card(shop: String) -> void:
	# What the shop you are standing at sells.
	if shop == "":
		if act_box.visible:
			act_box.hide()
		act_key = ""
		return
	var key := "s/%s/%d/%d/%d/%d" % [shop,plush,home,int(g.pet_own),int(g.cash)/50]
	if key == act_key and act_box.visible:
		return
	act_key = key
	clear_card()
	var green := "2f7d4f"
	var grey := "3a3038"
	if shop == "gift":
		var i := plush_today()
		var have := (plush & (1 << i)) != 0
		head("GIFTBOX  ·  plush of the day: %s\nYou have %d of %d. A different one every day; the whole set pays %s." % [String(PLUSH[i][0]),plush_count(),PLUSH.size(),g._money(PLUSH_SET_PAY)])
		act_col.add_child(big("YOU HAVE THIS ONE  ✓" if have else "BUY %s  ·  %s" % [String(PLUSH[i][0]).to_upper(),g._money(PLUSH_PRICE)],buy_plush,grey if have else green))
	elif shop == "bites":
		head("BITES  ·  a quick snack")
		for i in SNACKS.size():
			act_col.add_child(big("%s  ·  $%d  ·  %s" % [String(SNACKS[i][0]),int(SNACKS[i][1]),String(SNACKS[i][3])],buy_snack.bind(i),green))
	elif shop == "paws":
		head("PAWS  ·  pets sold nowhere else")
		for i in PETS.size():
			var own := (int(g.pet_own) & (1 << int(PETS[i][0]))) != 0
			var lock: bool = bool(PETS[i][2]) and not (g.range_in != null and String(g.range_in.gold_day) != "")
			var txt := "%s  ·  %s" % [pet_name(i),g._money(pet_price(i))]
			if own:
				txt = "%s  ·  yours: BRING" % pet_name(i)
			elif lock:
				txt += "  ·  needs a range gold medal"
			act_col.add_child(big(txt,buy_pet.bind(i),grey if (lock and not own) else green))
	elif shop == "nest":
		head("NEST  ·  furniture that appears in My Home")
		for i in HOME.size():
			var own2 := (home & (1 << i)) != 0
			act_col.add_child(big(("%s  ·  in your home  ✓" % String(HOME[i][1])) if own2 else ("%s  ·  %s" % [String(HOME[i][1]),g._money(home_price(i))]),buy_home.bind(i),grey if own2 else green))
	elif shop == "info":
		head("INFO  ·  DEAL OF THE DAY  -%d%%\n%s\nPlush of the day: %s (GIFTBOX)\nMall quests today: %d of 3 done." % [int(DEAL_OFF*100.0),deal_text(),String(PLUSH[plush_today()][0]),done.size()])
	act_box.show()
	act_box.size = Vector2.ZERO
	act_box.reset_size()

func place_ring(pos: Vector3, text: String) -> void:
	if ring == null or not is_instance_valid(ring):
		var mat := StandardMaterial3D.new()
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.albedo_color = Color("ffb300")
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
		tag.modulate = Color("fff0c0")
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
	file.set_value("mall_in","plush",plush)
	file.set_value("mall_in","plush_day",plush_day)
	file.set_value("mall_in","set_paid",set_paid)
	file.set_value("mall_in","home",home)
	file.set_value("mall_in","day",day)
	file.set_value("mall_in","ids",ids)
	file.set_value("mall_in","done",done)
	file.set_value("mall_in","all_paid",all_paid)
	file.set_value("mall_in","visits",visits)

func load_state(file: ConfigFile) -> void:
	plush = int(file.get_value("mall_in","plush",0)) & ((1 << PLUSH.size())-1)
	plush_day = String(file.get_value("mall_in","plush_day",""))
	set_paid = bool(file.get_value("mall_in","set_paid",false))
	home = int(file.get_value("mall_in","home",0)) & ((1 << HOME.size())-1)
	day = String(file.get_value("mall_in","day",""))
	var a: Array = file.get_value("mall_in","ids",[])
	ids = a.duplicate()
	var b: Array = file.get_value("mall_in","done",[])
	done = b.duplicate()
	all_paid = bool(file.get_value("mall_in","all_paid",false))
	visits = maxi(0,int(file.get_value("mall_in","visits",0)))
	for id in ids:
		if not NAMES.has(id):
			ids = []
			done = []
			day = ""
			break
