extends RefCounted
# v0.84: DAY JOBS. You leave your home (My World) and go to work in the real, shared city: a short,
# hands-on shift that pays coins and XP. Three jobs, each its own little game:
#   Barista (Harbor Dome cafe): tap the ingredients of each drink in the right order.
#   Market Seller (Westside Market): fill the customer's basket, then give the right change.
#   Office Clerk (Grand Central): clear the inbox by replying, filing or binning each message.
# Every job has its own XP and five ranks; a higher rank pays more and gets harder.

const JOBS := [
	{"id":"barista","name":"Barista","place":"Chit Chat Roastery","at":Vector3.INF,"rounds":6,"time":14.0,"desc":"Make each drink in the right order before the customer gives up."},
	{"id":"market","name":"Shop Assistant","place":"Civic Mall","at":Vector3(-140,0,93),"rounds":6,"time":22.0,"desc":"Fill the basket, then hand back the right change."},
	{"id":"office","name":"Office Clerk","place":"Civic Tower","at":Vector3(-162.5,0,52),"rounds":20,"time":7.0,"desc":"Clear the inbox: reply, file or bin each message."},
	{"id":"teacher","name":"Teacher","place":"Harbor School","at":Vector3(-207.5,0,48),"rounds":20,"time":7.0,"desc":"Mark the homework: is each answer right or wrong?"},
	{"id":"library","name":"Librarian","place":"City Library","at":Vector3(-123.5,0,134),"rounds":18,"time":8.0,"desc":"Put every returned book on the right shelf."},
	{"id":"nurse","name":"Nurse","place":"Harbor Hospital","at":Vector3(-114,0,52),"rounds":18,"time":8.0,"desc":"Send each patient to the right room."},
	{"id":"gym","name":"Workout","place":"Hotel Fitness Club","at":Vector3(-74,0,93),"rounds":14,"time":9.0,"desc":"Finish every set before the timer runs out."},
]
const RANKS := [["Trainee",0,1.0],["Junior",60,1.25],["Senior",180,1.5],["Manager",400,1.8],["Boss",800,2.2]]
const BASE_PAY := 140
const XP_ROUND := 12
const JOB_XP_ROUND := 10
const DAY_BONUS := 1000
const CAFE_FALLBACK := Vector3(10,0.9,27)

const INGREDIENTS := ["Coffee beans","Hot water","Milk","Foam","Chocolate","Ice","Tea leaves","Matcha"]
const ING_COL := ["6b4a32","5fa8d8","e9e4d8","cfc8b8","7a4a2a","8fd0e8","5f8f4a","7fae4a"]
# name, steps (indexes into INGREDIENTS), lowest rank that gets it
const DRINKS := [
	["Espresso",[0,1],0],["Tea",[6,1],0],["Latte",[0,1,2],0],["Cappuccino",[0,1,2,3],0],
	["Mocha",[0,1,4,2],1],["Iced Latte",[5,0,1,2],1],["Matcha Latte",[7,1,2],1],
	["Iced Mocha",[5,0,1,4,2],2],["Matcha Cappuccino",[7,1,2,3],2],["Double Mocha Foam",[0,0,1,4,2,3],3],
]
const GOODS := [["Apple",10,"d94a3a"],["Banana",5,"e8c83a"],["Mango",20,"f09a3a"],["Lime",8,"6fb84a"],["Grapes",15,"8a5fc8"],["Coconut",25,"8a6a4a"]]
# subject, right tray: 0 reply, 1 file, 2 bin
const MAILS := [
	["Boss: can you send the report today?",0],["Customer: where is my order?",0],["Team: are you joining the 3pm meeting?",0],
	["Client: please confirm the price",0],["HR: please reply with your leave dates",0],["Supplier: can we move the delivery?",0],
	["Receipt: your payment was received",1],["Invoice #2231 (paid)",1],["Minutes of Monday's meeting",1],
	["Monthly newsletter",1],["Your ticket has been closed",1],["Contract copy for your records",1],
	["YOU WON A FREE PHONE!!! click now",2],["Hot singles in your area",2],["Prince needs your bank details",2],
	["Lose 20 kg in 2 days",2],["Final notice: claim your prize",2],["Cheap watches, 90% off",2],
]
const TRAYS := ["REPLY","FILE","BIN"]
const TRAY_COL := ["2f7d4f","2f6f9f","8a3a3a"]
const WARDS := ["FIRST AID","X-RAY","PHARMACY","EMERGENCY"]
const WARD_COL := ["2f7d4f","2f6f9f","7a4a8a","8a3a3a"]
const CASES := [
	["Small cut on a finger",0],["Scraped knee from a fall",0],["Bee sting, a little swollen",0],["Blister from new shoes",0],["Nosebleed that has stopped",0],
	["Twisted ankle, cannot stand on it",1],["Fell off a bike, arm looks bent",1],["Swallowed a coin (the child is fine)",1],["Wrist hurts after a fall",1],["Bumped head, wants a scan",1],
	["Needs a refill of allergy tablets",2],["Picking up cough syrup",2],["Collecting vitamins",2],["Wants plasters and sunscreen",2],["Prescription for eye drops",2],
	["Chest pain and short of breath",3],["Not waking up after a crash",3],["Bad burn on the whole hand",3],["Bleeding that will not stop",3],["Cannot breathe after eating nuts",3],
]
const SETS := ["Push-ups","Squats","Sit-ups","Jumping jacks","Lunges","Burpees","Bicep curls","Plank taps"]
const SHELVES := ["A - F","G - L","M - R","S - Z"]
const SHELF_COL := ["8a5a3a","2f6f9f","5f7f3a","7a4a8a"]
const BOOKS := ["The Amber Lighthouse","A Bridge of Kites","Cloud Harbor","The Dragon's Postcard","Echoes of Rain","A Field of Lanterns","Ghost Train to Nowhere","The Hidden Orchard","Islands of Glass","The Jade Compass","Kingdom of Paper","A Letter from the Moon","Midnight Noodles","The Night Market","Ocean of Stars","The Painted Tiger","Quiet Thunder","River of Clocks","The Silver Mango","A Tale of Two Robots","Under the Banyan","The Velvet Storm","Whispering Dunes","The Yellow Umbrella","Zero Gravity Cafe"]

var g
var job_xp := {}                # id -> xp
var shifts := {}                # id -> shifts worked
var bonus_day := ""
var on := false
var job := {}
var round_i := 0
var done_ok := 0
var earned := 0
var streak := 0
var t_left := 0.0
var t_max := 1.0
var wait := 0.0                 # short pause between rounds
var need: Array = []            # barista: ingredient indexes still to tap, in order
var got := 0
var hide_at := -1.0
var drink := ""
var want := {}                  # market: good index -> count wanted
var have := {}
var phase := ""                 # market: "fill" or "change"
var change_ok := 0
var mail: Array = []            # choice jobs: [question, index of the right button]
var opts: Array = []            # choice jobs: the button labels
var pads: Array = []            # [{"id","pos","label"}] work spots out in the city
var pads_built := false
var pad_in := ""
var pad_t := 0.0
var mail_order: Array = []
var from_home := false
var rng := RandomNumberGenerator.new()
var layer: CanvasLayer
var pick: PanelContainer
var pick_col: VBoxContainer
var play: PanelContainer
var title_lb: Label
var rank_lb: Label
var bar_bg: ColorRect
var bar_fill: ColorRect
var prompt_lb: Label
var steps_lb: Label
var grid: GridContainer
var note_lb: Label
var foot_lb: Label
var sum: PanelContainer
var sum_lb: Label
var clockt := 0.0
# hands-on barista: you walk between the stations behind the counter instead of tapping a card
const HS := [Vector3(-3,0.24,-4.2),Vector3(-1,0.24,-4.2),Vector3(1,0.24,-4.2),Vector3(3,0.24,-4.2),Vector3(-5.8,0.24,-4.0),Vector3(-5.8,0.24,-2.5),Vector3(5.8,0.24,-4.0),Vector3(5.8,0.24,-2.5),Vector3(0,0.24,-1.75)]
var card_only := false
var hand_mode := false
var ready := false
var hset: Node3D
var strip: PanelContainer
var strip_lb: Label
var strip_fill: ColorRect
var dwell_i := -1
var dwell_t := 0.0
var latched := false
var hint: MeshInstance3D

func _init(main) -> void:
	g = main
	rng.randomize()

func dry() -> bool:
	return g.paris != null and g.paris.dry

func today() -> String:
	return Time.get_date_string_from_system()

func rank(id: String) -> int:
	var r := 0
	for k in RANKS.size():
		if int(job_xp.get(id,0)) >= int(RANKS[k][1]):
			r = k
	return r

func rank_name(id: String) -> String:
	return String(RANKS[rank(id)][0])

func next_line(id: String) -> String:
	var r := rank(id)
	if r >= RANKS.size()-1:
		return "top rank"
	return "%d / %d XP to %s" % [int(job_xp.get(id,0)),int(RANKS[r+1][1]),String(RANKS[r+1][0])]

func save_state(file: ConfigFile) -> void:
	file.set_value("dayjobs","xp",job_xp)
	file.set_value("dayjobs","shifts",shifts)
	file.set_value("dayjobs","bonus_day",bonus_day)

func load_state(file: ConfigFile) -> void:
	var x = file.get_value("dayjobs","xp",{})
	job_xp = x if x is Dictionary else {}
	var s = file.get_value("dayjobs","shifts",{})
	shifts = s if s is Dictionary else {}
	bonus_day = String(file.get_value("dayjobs","bonus_day",""))

# ---------------- screen ----------------
func build_ui() -> void:
	if layer != null:
		return
	layer = CanvasLayer.new()
	layer.layer = 7
	g.add_child(layer)
	pick = PanelContainer.new()
	pick.add_theme_stylebox_override("panel",g._panel(Color("132b3a"),24))
	pick.custom_minimum_size = Vector2(760,0)
	pick.position = Vector2(260,40)
	layer.add_child(pick)
	pick_col = VBoxContainer.new()
	pick_col.add_theme_constant_override("separation",7)
	pick.add_child(pick_col)
	pick.hide()
	play = PanelContainer.new()
	play.add_theme_stylebox_override("panel",g._panel(Color("132b3a"),24))
	play.custom_minimum_size = Vector2(760,0)
	play.position = Vector2(260,56)
	layer.add_child(play)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",8)
	play.add_child(col)
	var head := HBoxContainer.new()
	col.add_child(head)
	title_lb = g._label("",26,Color("f0bd62"))
	title_lb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(title_lb)
	rank_lb = g._label("",18,Color("9fe0b0"))
	head.add_child(rank_lb)
	bar_bg = ColorRect.new()
	bar_bg.color = Color("0c1a24")
	bar_bg.custom_minimum_size = Vector2(720,16)
	col.add_child(bar_bg)
	bar_fill = ColorRect.new()
	bar_fill.color = Color("5fd08a")
	bar_fill.size = Vector2(720,16)
	bar_bg.add_child(bar_fill)
	prompt_lb = g._label("",28,Color("ffffff"))
	prompt_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	prompt_lb.custom_minimum_size = Vector2(720,44)
	col.add_child(prompt_lb)
	steps_lb = g._label("",20,Color("cbd8df"))
	steps_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	steps_lb.custom_minimum_size = Vector2(720,56)
	col.add_child(steps_lb)
	grid = GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation",10)
	grid.add_theme_constant_override("v_separation",10)
	col.add_child(grid)
	note_lb = g._label("",22,Color("ffd23f"))
	note_lb.custom_minimum_size = Vector2(720,30)
	col.add_child(note_lb)
	var foot := HBoxContainer.new()
	col.add_child(foot)
	foot_lb = g._label("",18,Color("cbd8df"))
	foot_lb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(foot_lb)
	var end_b: Button = g._button("End shift",finish)
	foot.add_child(end_b)
	play.hide()
	sum = PanelContainer.new()
	sum.add_theme_stylebox_override("panel",g._panel(Color("132b3a"),24))
	sum.custom_minimum_size = Vector2(640,0)
	sum.position = Vector2(320,120)
	layer.add_child(sum)
	var sc := VBoxContainer.new()
	sc.add_theme_constant_override("separation",12)
	sum.add_child(sc)
	sc.add_child(g._label("SHIFT OVER",28,Color("f0bd62")))
	sum_lb = g._label("",21,Color("ffffff"))
	sum_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sum_lb.custom_minimum_size = Vector2(600,0)
	sc.add_child(sum_lb)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",10)
	sc.add_child(row)
	for b: Array in [["Work again",again],["Go home",go_home],["Stay here",close_all]]:
		var bt: Button = g._button(String(b[0]),b[1])
		bt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(bt)
	sum.hide()

func btn(text: String, cb: Callable, col: String, w := 170.0, h := 64.0) -> Button:
	var b: Button = g._button(text,cb)
	b.custom_minimum_size = Vector2(w,h)
	b.add_theme_font_size_override("font_size",20)
	var c := Color(col)
	b.add_theme_stylebox_override("normal",g._panel(c,16))
	b.add_theme_stylebox_override("hover",g._panel(c.lightened(0.12),16))
	b.add_theme_stylebox_override("pressed",g._panel(c.darkened(0.2),16))
	if c.get_luminance() > 0.6:
		b.add_theme_color_override("font_color",Color("1a2a33"))
	return b

func clear(n: Node) -> void:
	for ch in n.get_children():
		n.remove_child(ch)
		ch.queue_free()

func close_all() -> void:
	if layer == null:
		return
	pick.hide()
	play.hide()
	sum.hide()

func busy() -> bool:
	return layer != null and (pick.visible or play.visible or sum.visible or (strip != null and strip.visible))

func cafe_ok() -> bool:
	return g.cafe != null and g.cafe.root != null and is_instance_valid(g.cafe.root)

func hs_world(i: int) -> Vector3:
	return (g.cafe.root as Node3D).to_global(HS[i])

func build_set() -> void:
	# Eight ingredient stations behind the Roastery counter, and the spot where you hand the cup over.
	if hset != null and is_instance_valid(hset):
		hset.visible = true
		return
	hset = Node3D.new()
	hset.name = "BaristaStations"
	(g.cafe.root as Node3D).add_child(hset)
	for i in HS.size():
		var col := Color("ffd23f") if i == 8 else Color(String(ING_COL[i])).lightened(0.25)
		var ring := MeshInstance3D.new()
		var tm := TorusMesh.new()
		tm.inner_radius = 0.5
		tm.outer_radius = 0.64
		ring.mesh = tm
		var mat := StandardMaterial3D.new()
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.albedo_color = col
		ring.material_override = mat
		ring.position = HS[i]
		hset.add_child(ring)
		var tag := Label3D.new()
		tag.text = "SERVE HERE" if i == 8 else String(INGREDIENTS[i]).to_upper()
		tag.font_size = 40
		tag.pixel_size = 0.003
		tag.outline_size = 10
		tag.modulate = col.lightened(0.3)
		tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		tag.no_depth_test = true
		tag.position = HS[i]+Vector3(0,2.15 if i != 8 else 1.9,0)
		hset.add_child(tag)
	hint = MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.38
	cm.bottom_radius = 0.0
	cm.height = 0.8
	hint.mesh = cm
	var hm := StandardMaterial3D.new()
	hm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	hm.albedo_color = Color("ffd23f")
	hint.material_override = hm
	hset.add_child(hint)

func next_station() -> int:
	# The station the recipe wants now: -1 when the recipe is hidden (Senior and up) or between rounds.
	if not hand_mode or not on or wait > 0.0:
		return -1
	if ready:
		return 8
	if hide_at > 0.0 and clockt > hide_at:
		return -1
	return int(need[got]) if got < need.size() else -1

func guide() -> Variant:
	var n := next_station()
	return hs_world(n) if n >= 0 and cafe_ok() else null

func build_strip() -> void:
	if strip != null:
		return
	strip = PanelContainer.new()
	strip.add_theme_stylebox_override("panel",g._panel(Color(0.07,0.15,0.2,0.9),16))
	strip.position = Vector2(330,150)
	layer.add_child(strip)
	var m := MarginContainer.new()
	for side in ["left","right","top","bottom"]:
		m.add_theme_constant_override("margin_"+side,10)
	strip.add_child(m)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",6)
	m.add_child(col)
	strip_lb = g._label("",17,Color("e8f0f3"))
	strip_lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	strip_lb.custom_minimum_size.x = 600
	col.add_child(strip_lb)
	var bg := ColorRect.new()
	bg.color = Color("0d1a22")
	bg.custom_minimum_size = Vector2(600,10)
	col.add_child(bg)
	strip_fill = ColorRect.new()
	strip_fill.color = Color("5fd08a")
	strip_fill.size = Vector2(600,10)
	bg.add_child(strip_fill)
	var e := btn("End shift",finish,"22384a",150.0,40.0)
	e.add_theme_font_size_override("font_size",15)
	e.size_flags_horizontal = Control.SIZE_SHRINK_END
	col.add_child(e)
	strip.hide()

func serve() -> void:
	if ready:
		ready = false
		win("%s served!" % drink)
	else:
		note_lb.modulate = Color("f0bd62")
		note_lb.text = "Make the drink first, then bring it here."

# ---------------- where to? ----------------
func open_where(home := false) -> void:
	build_ui()
	from_home = home
	on = false
	play.hide()
	sum.hide()
	clear(pick_col)
	pick_col.add_child(g._label("WHERE TO?",28,Color("f0bd62")))
	var help: Label = g._label("Pick a destination. Each one has a quest of a few minutes that pays money and XP.",17,Color("cbd8df"))
	help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	help.custom_minimum_size.x = 720
	pick_col.add_child(help)
	var jg := GridContainer.new()
	jg.columns = 2
	jg.add_theme_constant_override("h_separation",8)
	jg.add_theme_constant_override("v_separation",8)
	pick_col.add_child(jg)
	for J: Dictionary in JOBS:
		var id := String(J.id)
		var b := btn("%s  ·  %s\n%s  ·  %s" % [String(J.place),String(J.name),rank_name(id),next_line(id)],start.bind(id),"24506a",356.0,60.0)
		b.add_theme_font_size_override("font_size",15)
		jg.add_child(b)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",10)
	pick_col.add_child(row)
	row.add_child(btn("Drive a taxi",taxi,"8a6a1f",230.0,58.0))
	row.add_child(btn("Just go to the city",city,"2f6f9f",250.0,58.0))
	row.add_child(btn("Stay" if home else "Close",close_all,"3a2a2a",220.0,58.0))
	if bonus_day != today():
		pick_col.add_child(g._label("First shift of the day: +$%d bonus" % DAY_BONUS,18,Color("ffd23f")))
	pick.show()

func offer(id: String) -> void:
	# You walked onto a work spot: one card for that job.
	build_ui()
	on = false
	play.hide()
	sum.hide()
	clear(pick_col)
	for J: Dictionary in JOBS:
		if String(J.id) != id:
			continue
		pick_col.add_child(g._label("%s  ·  %s" % [String(J.place).to_upper(),String(J.name)],28,Color("f0bd62")))
		var d: Label = g._label("%s\nYour rank: %s (%s). %d tasks a shift." % [String(J.desc),rank_name(id),next_line(id),int(J.rounds)],19,Color("cbd8df"))
		d.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		d.custom_minimum_size.x = 720
		pick_col.add_child(d)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",10)
	pick_col.add_child(row)
	row.add_child(btn("Start shift",start.bind(id,false),"2f7d4f",240.0,64.0))
	row.add_child(btn("Other jobs",open_where.bind(false),"24506a",230.0,64.0))
	row.add_child(btn("Not now",close_all,"3a2a2a",230.0,64.0))
	pick.show()

func move(to: Vector3) -> void:
	if g.player == null or g.paris == null or g.paris.list.is_empty():
		return
	g.paris.list[0].move_player(to)
	g._refresh_hud()

func spot_of(J: Dictionary) -> Vector3:
	# Where you stand to do this job: on the pavement in front of the building.
	var at: Vector3 = J.at
	if at == Vector3.INF:
		if g.cafe != null and (g.cafe.spot as Vector3) != Vector3.INF:
			return (g.cafe.spot as Vector3)+Vector3(0,0,3.0)
		return CAFE_FALLBACK
	var p: Vector3 = at+Vector3(0,0,-15.5)			# the fronts face the street to the north
	if g.road_barrier != null and g.road_barrier.has_method("kerb_spot"):
		p = g.road_barrier.kerb_spot(p)
	return p

func place_of(id: String) -> Vector3:
	for J: Dictionary in JOBS:
		if String(J.id) == id:
			var p := spot_of(J)
			return Vector3(p.x,0.9,p.z)
	return CAFE_FALLBACK

func build_pads() -> void:
	# A glowing spot and a sign in front of each workplace: walk onto it to start a shift there.
	pads_built = true
	for J: Dictionary in JOBS:
		var p := spot_of(J)
		var ring := MeshInstance3D.new()
		ring.mesh = g._fc_torus(1.3,1.7)
		ring.material_override = g._fc_glow(Color("ffd23f"))
		ring.scale = Vector3(1,0.2,1)
		ring.position = Vector3(p.x,0.16,p.z)
		g.add_child(ring)
		var lb: Label3D = g._sign("",Vector3(p.x,3.4,p.z),Color("fff3c4"),44)
		lb.pixel_size = 0.011
		pads.append({"id":String(J.id),"pos":Vector3(p.x,0,p.z),"label":lb,"job":J})
	sign_pads()

func sign_pads() -> void:
	for P: Dictionary in pads:
		var J: Dictionary = P.job
		(P.label as Label3D).text = "%s\nWork here: %s (%s)" % [String(J.place).to_upper(),String(J.name),rank_name(String(J.id))]

func city() -> void:
	close_all()
	move(Vector3(-150,0.9,23))
	g._show_toast("You are at the Civic Center: school, library, mall, offices and the hospital are all here. Walk onto a yellow spot to work. Menu > GO > My World takes you home.")

func taxi() -> void:
	close_all()
	move(g.SPAWN_FOOD_COURT)
	if g.careers != null:
		g.careers._career_start(0)

func go_home() -> void:
	close_all()
	if g.my_world != null and not g.my_world.at():
		g.my_world.go()

func again() -> void:
	if not job.is_empty():
		start(String(job.id),false)

# ---------------- a shift ----------------
func start(id: String, travel := true) -> void:
	build_ui()
	for J: Dictionary in JOBS:
		if String(J.id) == id:
			job = J
	if job.is_empty():
		return
	pick.hide()
	sum.hide()
	if travel:
		move(place_of(id))
	on = true
	round_i = 0
	done_ok = 0
	earned = 0
	streak = 0
	wait = 0.0
	mail_order = range(BOOKS.size() if id == "library" else (CASES.size() if id == "nurse" else MAILS.size()))
	mail_order.shuffle()
	title_lb.text = "%s  ·  %s" % [String(job.name).to_upper(),String(job.place)]
	play.show()
	hand_mode = id == "barista" and not card_only and cafe_ok()
	if hand_mode:
		build_set()
		build_strip()
		play.hide()
		strip.show()
		move((g.cafe.root as Node3D).to_global(Vector3(0,1.1,-2.8)))
		dwell_i = -1
		latched = false
	next_round()

func mult() -> float:
	return float(RANKS[rank(String(job.id))][2])

func next_round() -> void:
	if round_i >= int(job.rounds):
		finish()
		return
	var id := String(job.id)
	var r := rank(id)
	rank_lb.text = "%s  ·  x%.2f pay" % [rank_name(id),mult()]
	t_max = maxf(4.0,float(job.time)-1.2*float(r))
	if hand_mode:
		t_max = maxf(12.0,26.0-1.5*float(r))
	ready = false
	t_left = t_max
	note_lb.text = ""
	foot_lb.text = "Task %d of %d   ·   earned $%d   ·   streak %d" % [round_i+1,int(job.rounds),earned,streak]
	clear(grid)
	if id == "barista":
		var pool: Array = []
		for D: Array in DRINKS:
			if int(D[2]) <= r:
				pool.append(D)
		var D2: Array = pool[rng.randi() % pool.size()]
		drink = String(D2[0])
		need = (D2[1] as Array).duplicate()
		got = 0
		hide_at = clockt+2.6 if r >= 2 else -1.0
		prompt_lb.text = "Order: %s" % drink
		grid.columns = 4
		for i in INGREDIENTS.size():
			grid.add_child(btn(String(INGREDIENTS[i]),tap.bind(i),String(ING_COL[i])))
		show_steps()
	elif id == "market":
		want = {}
		have = {}
		var kinds := 2 if r < 2 else 3
		var idx: Array = range(GOODS.size())
		idx.shuffle()
		for k in kinds:
			want[int(idx[k])] = rng.randi_range(1,2 if r < 1 else 3)
		phase = "fill"
		market_fill()
	elif id == "office":
		var M: Array = MAILS[int(mail_order[round_i % mail_order.size()])]
		mail = [String(M[0]),int(M[1])]
		opts = TRAYS
		choice("REPLY to people who need an answer.  FILE things to keep.  BIN the spam.",TRAY_COL)
	elif id == "teacher":
		var a := rng.randi_range(2,9+3*r)
		var b := rng.randi_range(2,9+2*r)
		var op := rng.randi_range(0,2 if r >= 1 else 1)
		var real := a+b if op == 0 else (maxi(a,b)-mini(a,b) if op == 1 else a*b)
		var shown := real
		if rng.randf() < 0.5:
			shown = real+[1,-1,2,10,-10][rng.randi() % 5]
			if shown < 0:
				shown = real+1
		var text := "%d + %d = %d" % [a,b,shown] if op == 0 else ("%d - %d = %d" % [maxi(a,b),mini(a,b),shown] if op == 1 else "%d x %d = %d" % [a,b,shown])
		mail = ["A pupil wrote:   "+text,0 if shown == real else 1]
		opts = ["RIGHT","WRONG"]
		choice("Tick it if it is right, cross it if it is wrong.",["2f7d4f","8a3a3a"])
	elif id == "nurse":
		var Cs: Array = CASES[int(mail_order[round_i % mail_order.size()]) % CASES.size()]
		mail = ["Patient:   "+String(Cs[0]),int(Cs[1])]
		opts = WARDS
		choice("Small things: FIRST AID.  Bones and scans: X-RAY.  Medicine: PHARMACY.  Life in danger: EMERGENCY.",WARD_COL)
	elif id == "gym":
		need = [rng.randi_range(8,10)+2*r]
		got = 0
		drink = String(SETS[rng.randi() % SETS.size()])
		prompt_lb.text = "%s  x%d" % [drink,int(need[0])]
		steps_lb.text = "0 / %d   Tap fast!" % int(need[0])
		grid.columns = 1
		grid.add_child(btn("PUSH!",tap.bind(0),"c2572f",700.0,110.0))
	else:
		var title := String(BOOKS[int(mail_order[round_i % mail_order.size()]) % BOOKS.size()])
		var key := title
		for art: String in ["The ","A "]:
			if key.begins_with(art):
				key = key.substr(art.length())
		var ch := key.unicode_at(0)-65
		mail = ["Returned book:   "+title,0 if ch <= 5 else (1 if ch <= 11 else (2 if ch <= 17 else 3))]
		opts = SHELVES
		choice("Shelve it by the first letter of the title. Skip \"The\" and \"A\".",SHELF_COL)

func choice(help: String, cols: Array) -> void:
	prompt_lb.text = String(mail[0])
	steps_lb.text = help
	grid.columns = opts.size()
	for i in opts.size():
		grid.add_child(btn(String(opts[i]),tap.bind(i),String(cols[i]),700.0/float(opts.size()),84.0))

func show_steps() -> void:
	var parts: Array = []
	for i in need.size():
		var nm := String(INGREDIENTS[int(need[i])])
		if i < got:
			parts.append("[done] "+nm)
		elif hide_at > 0.0 and clockt > hide_at:
			parts.append("?")
		else:
			parts.append(nm)
	if hand_mode:
		parts.append("SERVE")
	steps_lb.text = "  >  ".join(parts)+("\n(remember it: the recipe hides!)" if hide_at > 0.0 and clockt <= hide_at else "")

func market_fill() -> void:
	var parts: Array = []
	for k: int in want.keys():
		parts.append("%d x %s" % [int(want[k]),String(GOODS[k][0])])
	prompt_lb.text = "Customer wants: "+",  ".join(parts)
	var b2: Array = []
	for k2: int in have.keys():
		if int(have[k2]) > 0:
			b2.append("%d x %s" % [int(have[k2]),String(GOODS[k2][0])])
	steps_lb.text = "Basket: "+(",  ".join(b2) if not b2.is_empty() else "empty")+"\nTap the crates, then HAND OVER."
	clear(grid)
	grid.columns = 4
	for i in GOODS.size():
		grid.add_child(btn("%s\n$%d" % [String(GOODS[i][0]),int(GOODS[i][1])],tap.bind(i),String(GOODS[i][2])))
	grid.add_child(btn("Empty basket",tap.bind(90),"3a2a2a"))
	grid.add_child(btn("HAND OVER",tap.bind(91),"2f7d4f"))

func market_change() -> void:
	var total := 0
	for k: int in want.keys():
		total += int(want[k])*int(GOODS[k][1])
	var paid := int(ceil(float(total)/50.0))*50
	if paid == total:
		paid += 50
	change_ok = paid-total
	prompt_lb.text = "That is $%d. The customer gives you $%d." % [total,paid]
	steps_lb.text = "How much change do you give back?"
	var opts: Array = [change_ok]
	for d: int in [5,-5,10,-10,20]:
		if opts.size() < 3 and change_ok+d > 0 and not opts.has(change_ok+d):
			if rng.randf() < 0.6 or opts.size() < 3:
				opts.append(change_ok+d)
	opts.shuffle()
	clear(grid)
	grid.columns = 3
	for o: int in opts:
		grid.add_child(btn("$%d" % o,tap.bind(1000+o),"24506a",232.0,84.0))

func tap(i: int) -> void:
	# Every button of every job comes here.
	if not on or wait > 0.0:
		return
	var id := String(job.id)
	if id == "barista":
		if got < need.size() and int(need[got]) == i:
			got += 1
			show_steps()
			if got >= need.size():
				if hand_mode:
					ready = true
					note_lb.modulate = Color("9fe0b0")
					note_lb.text = "Cup ready! Take it to SERVE HERE at the counter."
				else:
					win("%s served!" % drink)
		else:
			miss("Wrong one!",2.0)
	elif id == "market":
		if phase == "fill":
			if i == 90:
				have = {}
				market_fill()
			elif i == 91:
				var same := have.size() == want.size()
				for k: int in want.keys():
					if int(have.get(k,0)) != int(want[k]):
						same = false
				if same:
					phase = "change"
					market_change()
				else:
					miss("That is not what they asked for.",3.0)
			elif i < GOODS.size():
				have[i] = int(have.get(i,0))+1
				market_fill()
		elif i >= 1000:
			if i-1000 == change_ok:
				win("Right change. Thank you!")
			else:
				miss("Wrong change!",4.0)
	elif id == "gym":
		got += 1
		steps_lb.text = "%d / %d   Tap fast!" % [got,int(need[0])]
		if got >= int(need[0]):
			win("%s done!" % drink)
	else:
		if i == int(mail[1]):
			win("Correct.")
		else:
			lose("No: that was %s." % String(opts[int(mail[1])]))

func win(text: String) -> void:
	var speed := clampf(t_left/t_max,0.0,1.0)
	var scale := 1.0 if String(job.id) in ["barista","market"] else 0.55
	var pay := int((float(BASE_PAY)*mult()*(1.0+0.5*speed)+10.0*float(streak))*scale)
	streak += 1
	done_ok += 1
	earned += pay
	g.cash += pay
	if not g.legacy_rules:
		g.bonus_xp += XP_ROUND
	job_xp[String(job.id)] = int(job_xp.get(String(job.id),0))+JOB_XP_ROUND
	note_lb.modulate = Color("9fe0b0")
	note_lb.text = "%s  +$%d%s" % [text,pay,"   streak x%d" % streak if streak >= 3 else ""]
	if not dry():
		g._play_coin()
	after()

func miss(text: String, cost: float) -> void:
	# A slip: you lose time and your streak, but the customer waits.
	streak = 0
	t_left = maxf(0.0,t_left-cost)
	note_lb.modulate = Color("ff9a8a")
	note_lb.text = text

func lose(text: String) -> void:
	streak = 0
	note_lb.modulate = Color("ff9a8a")
	note_lb.text = text
	after()

func after() -> void:
	round_i += 1
	wait = 0.8
	foot_lb.text = "Task %d of %d   ·   earned $%d   ·   streak %d" % [mini(round_i+1,int(job.rounds)),int(job.rounds),earned,streak]
	g._refresh_hud()

func finish() -> void:
	if job.is_empty() or layer == null:
		return
	var was_on := on
	on = false
	play.hide()
	if hand_mode:
		hand_mode = false
		strip.hide()
		if hset != null and is_instance_valid(hset):
			hset.visible = false
		move(place_of("barista"))
	var id := String(job.id)
	var text := "%s shift: %d of %d done.\nEarned $%d." % [String(job.name),done_ok,int(job.rounds),earned]
	if was_on and done_ok > 0:
		shifts[id] = int(shifts.get(id,0))+1
		if bonus_day != today():
			bonus_day = today()
			g.cash += DAY_BONUS
			text += "\nFirst shift of the day: +$%d bonus." % DAY_BONUS
	text += "\nRank: %s (%s)." % [rank_name(id),next_line(id)]
	sum_lb.text = text
	sum.show()
	sign_pads()
	if not dry():
		g._save_progress()
	g._refresh_hud()

func tick(delta: float) -> void:
	if not pads_built and g.player != null:
		build_pads()
	pad_t += delta
	if pad_t > 0.25 and g.player != null and not g.paused:
		pad_t = 0.0
		var pp: Vector3 = g.player.position
		var now_in := ""
		if not g.driving and absf(pp.y) < 6.0:
			for P: Dictionary in pads:
				var q: Vector3 = P.pos
				if Vector2(pp.x-q.x,pp.z-q.z).length() < 1.9:
					now_in = String(P.id)
		if now_in != "" and now_in != pad_in and not busy():
			offer(now_in)
		pad_in = now_in
	if layer == null:
		return
	layer.visible = not g.paused
	if not on or g.paused:
		return
	clockt += delta
	if hand_mode and hint != null and is_instance_valid(hint):
		var ns := next_station()
		hint.visible = ns >= 0
		if ns >= 0:
			hint.position = HS[ns]+Vector3(0,1.25+0.18*sin(clockt*6.0),0)
	if hand_mode and strip != null:
		var ns2 := next_station()
		var go_to := "" if ns2 < 0 else ("   >>  GO TO: "+("SERVE HERE" if ns2 == 8 else String(INGREDIENTS[ns2]).to_upper()))
		strip_lb.text = "%s   ·   %s%s\n%s\n%s" % [prompt_lb.text,rank_lb.text,go_to,steps_lb.text.split("\n")[0],note_lb.text if note_lb.text != "" else foot_lb.text]
		strip_fill.size = Vector2(600.0*clampf(t_left/t_max,0.0,1.0),10)
	if wait > 0.0:
		wait -= delta
		if wait <= 0.0:
			next_round()
		return
	t_left -= delta
	var f := clampf(t_left/t_max,0.0,1.0)
	bar_fill.size = Vector2(720.0*f,16)
	bar_fill.color = Color("5fd08a") if f > 0.4 else Color("f0bd62") if f > 0.2 else Color("e0604a")
	if String(job.id) == "barista" and hide_at > 0.0 and clockt > hide_at and clockt-delta <= hide_at:
		show_steps()
	if hand_mode and g.player != null and cafe_ok():
		var hp: Vector3 = g.player.global_position
		var hit := -1
		for i in HS.size():
			var w := hs_world(i)
			if Vector2(hp.x-w.x,hp.z-w.z).length() < 0.75:
				hit = i
		if hit != dwell_i:
			dwell_i = hit
			dwell_t = 0.0
			latched = false
		elif hit >= 0 and not latched:
			dwell_t += delta
			if dwell_t >= 0.3:
				latched = true
				if hit == 8:
					serve()
				else:
					tap(hit)
				if not on:
					return
	if t_left <= 0.0:
		lose("Too slow: the customer left." if String(job.id) in ["barista","market"] else "Too slow: on to the next one.")
