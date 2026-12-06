extends RefCounted
# v0.84: MY WORLD. You describe your day in a few lines and the game builds a small world from it:
# one lot for every kind of place you mention (home, cafe, work, gym...), and a copy of you who lives
# that routine round the clock. Every new entry adds places or upgrades the ones you visit most, so the
# world grows with what you tell it. This first slice reads the text with a keyword list, on the device
# only: nothing you type leaves the phone. (Step two: an AI reader and visiting other players' worlds.)

const C := Vector3(-12000,300,700)     # My World floats far from the city, like Raid Island
const PITCH := 34.0                    # distance between lots
const LOT := 22.0                      # size of one lot
const DAY_LEN := 240.0                 # seconds for one 24 h day of the routine
const MAX_TEXT := 500
const RING := 17.0                      # radius of the ring road round the home
const ROAD := 5.0
const HALF := 34.0                    # half the size of the home plot
const AWAY := Vector3(31.0,0,17.0)     # where the car leaves the plot for the city
const HOME_W := 18.0
const HOME_D := 12.0
const HOME_PK := Vector3(4.6,0,11.0)     # the driveway
const HALL := Vector3(0.3,0,2.2)
const DOOR := Vector3(0,0,7.2)
const OUT_PAD := Vector3(0,0,13.2)       # step here to leave for the city
const MAX_ENTRIES := 40
const PAY := 2500
const XP := 120

# kind -> [sign, model, footprint (m), pad colour, keywords]
const KINDS := {
	"home": ["HOME","house_0",13.0,"d9c7a3",["home","house","apartment","condo","my room","woke","wake","sleep","slept","bed","shower","cooked","cook ","laundry","tv","netflix","nap"]],
	"cafe": ["CAFE","kiosk",8.0,"c9a27a",["coffee","cafe","café","latte","espresso","tea","bakery","boba","bubble tea","croissant"]],
	"work": ["WORK","tower_0",14.0,"9fb4c8",["work","office","job","meeting","desk","boss","client","coding","laptop","email","shift","factory","warehouse"]],
	"gym": ["GYM","garage",13.0,"e0a070",["gym","workout","work out","exercise","yoga","swim","run ","ran ","jog","football","soccer","badminton","tennis","basketball","training","cycling","bike"]],
	"food": ["FOOD","shops_0",14.0,"f0b46a",["lunch","dinner","brunch","noodle","restaurant","eat","ate ","food","pizza","sushi","rice","bbq","burger","street food","supper","snack","pad thai"]],
	"shop": ["SHOPS","mall",16.0,"d6a6c8",["shop","mall","market","grocer","supermarket","7-eleven","store","bought","buy "]],
	"park": ["PARK","",0.0,"8fc97a",["park","walk","garden","dog","nature","lake","picnic","playground","sunset"]],
	"school": ["SCHOOL","school",16.0,"e6d58a",["school","class","university","college","study","studied","lesson","homework","lecture","exam"]],
	"care": ["CLINIC","hospital",16.0,"bfe0e6",["hospital","doctor","clinic","dentist","pharmacy"]],
	"library": ["LIBRARY","library",15.0,"c8b8e6",["library","read","book"]],
	"fun": ["FUN","stage",13.0,"f08aa8",["movie","cinema","concert","party","bar ","club","karaoke","game","gaming","friends","hang out","hung out","date","music","dance"]],
	"travel": ["STATION","station",15.0,"a8b0b8",["train","bts","mrt","bus","airport","flight","taxi","commute","drove","drive","grab ","metro","subway"]],
	"bank": ["BANK","bank",13.0,"b8d0b0",["bank","atm"]],
	"stay": ["HOTEL","hotel",15.0,"e6c0a0",["hotel","resort","hostel","airbnb"]],
}
const ACTS := {"home":"sleep","cafe":"counter","work":"desk","gym":"jacks","food":"eat","shop":"browse","park":"bench","school":"read","care":"bench","library":"read","fun":"dance","travel":"wait","bank":"atm","stay":"bench"}
const ORDER := ["home","cafe","work","food","gym","park","shop","fun","travel","school","library","care","bank","stay"]
const EXAMPLE := "Woke up at 7, shower, made coffee at 7:30, drove to the office at 9, lunch with noodles at 12, gym at 6pm, dinner with friends at 8pm, watched TV at home at 9:30pm, sleep at 11pm."

var g
var entries: Array = []          # [[day, text], ...]
var visits := {}                 # kind -> times mentioned, over all entries
var routine: Array = []          # today's day: [[hour, kind, words], ...] sorted by hour
var paid_day := ""
var island: Node3D
var stations := {}               # kind -> {"pos","yaw","mode","zzz"}: where the copy of you does the activity
var lots := {}                   # kind -> Vector3 (local to the island)
var car: Node3D
var me := {}                     # the copy of you: {"pp","node","pos","yaw","phase"}
var me_tag: Label3D
var clock := 0.0
var built_sig := ""
var layer: CanvasLayer
var leave_btn: Button
var tell_btn: Button
var clock_lb: Label
var panel: PanelContainer
var edit: LineEdit
var info: Label
var fall_t := 0.0
var auto_open := false
var on_pad := false

func _init(main) -> void:
	g = main
	clock = DAY_LEN*7.0/24.0

# ---------------- reading the text ----------------
static func clauses(text: String) -> Array:
	var t := text.replace("\n",",").replace(";",",").replace(".",",").replace("!",",")
	for w: String in [" then "," and then "," after that "," afterwards "," later "]:
		t = t.replace(w,",")
	var out: Array = []
	for part: String in t.split(",",false):
		var s := part.strip_edges()
		if s.length() >= 3:
			out.append(s)
	return out

static func kind_of(clause: String) -> String:
	var low := " "+clause.to_lower()+" "
	var best := ""
	var best_at := 99999
	var ride := false
	for k: String in ORDER:
		for w: String in KINDS[k][4]:
			var at := low.find(w)
			if at < 0:
				continue
			if k == "travel":
				ride = true			# "took the train to work" is about work
			elif at < best_at:
				best_at = at
				best = k
	if best == "" and ride:
		best = "travel"
	if (best == "food" or best == "cafe") and (low.contains(" home") or low.contains("cook")):
		best = "home"
	if best == "cafe":
		var out_words := ["cafe","café","starbucks","bakery","shop","boba","bubble","amazon","with "]
		var outside := false
		for w2: String in out_words:
			if low.contains(w2):
				outside = true
		if not outside:
			best = "home"
	return best

static func hour_of(clause: String) -> float:
	# "at 7", "7am", "6:30 pm", "18:00", or a time-of-day word. -1 when the clause gives no time.
	var low := clause.to_lower()
	var re := RegEx.new()
	re.compile("(?:^|[^0-9])([0-2]?[0-9])(?::([0-5][0-9]))?\\s*(am|pm|a\\.m|p\\.m|o'clock)?")
	for m: RegExMatch in re.search_all(low):
		var h := float(m.get_string(1).to_int())
		var mins := m.get_string(2)
		var ap := m.get_string(3)
		var before := low.substr(maxi(0,m.get_start(1)-6),mini(6,m.get_start(1)))
		var timed := ap != "" or mins != "" or before.contains("at ") or before.contains("from ") or before.contains("by ") or before.contains("around ") or before.contains("until ") or before.contains("till ")
		if not timed or h > 24.0:
			continue
		if ap.begins_with("p") and h < 12.0:
			h += 12.0
		elif ap.begins_with("a") and h >= 12.0:
			h -= 12.0
		if mins != "":
			h += float(mins.to_int())/60.0
		return fmod(h,24.0)
	for pair: Array in [["midnight",0.0],["dawn",5.5],["early morning",6.0],["morning",8.0],["noon",12.0],["midday",12.0],["lunch",12.5],["afternoon",15.0],["evening",18.5],["dinner",19.0],["tonight",20.0],["night",21.5]]:
		if low.contains(String(pair[0])):
			return float(pair[1])
	return -1.0

static func read_day(text: String) -> Array:
	# -> [[hour, kind, words], ...] in time order. Clauses that name no known place are skipped.
	var out: Array = []
	var last := 6.0
	for c: String in clauses(text):
		var k := kind_of(c)
		if k == "":
			continue
		var h := hour_of(c)
		if h < 0.0:
			h = minf(23.5,last+1.0)
		elif h < last-0.01 and h < 12.0 and last >= 12.0 and not c.to_lower().contains("am") and h >= 1.0:
			# "gym at 6" after lunch means 6 in the evening
			h += 12.0
		last = h
		var words := c
		if words.length() > 46:
			words = words.substr(0,44)+".."
		out.append([h,k,words])
	out.sort_custom(func(a,b): return float(a[0]) < float(b[0]))
	if not out.is_empty():
		# everyone wakes up at home and goes back there to sleep
		if String(out[0][1]) != "home":
			out.push_front([maxf(0.0,float(out[0][0])-1.0),"home","woke up"])
		if String(out[out.size()-1][1]) != "home":
			out.append([minf(23.5,maxf(22.0,float(out[out.size()-1][0])+1.5)),"home","home to sleep"])
	return out

static func hhmm(h: float) -> String:
	var hh := int(floor(h)) % 24
	return "%02d:%02d" % [hh,int(floor((h-floor(h))*60.0))]

func today() -> String:
	return Time.get_date_string_from_system()

func level(kind: String) -> int:
	if kind == "home":
		return clampi(1+entries.size()/2,1,4)		# your home grows with the days you tell
	return clampi(1+int(visits.get(kind,0))/2,1,4)

func recount() -> void:
	visits = {}
	routine = []
	for e: Array in entries:
		var day := read_day(String(e[1]))
		for it: Array in day:
			visits[String(it[1])] = int(visits.get(String(it[1]),0))+1
		if not day.is_empty():
			routine = day

func add_entry(text: String) -> String:
	# Adds a day. Returns what to tell the player.
	var t := text.strip_edges()
	if t.length() > MAX_TEXT:
		t = t.substr(0,MAX_TEXT)
	var day := read_day(t)
	if day.is_empty():
		return "I could not find a place in that. Try things like: coffee at 8, office, gym at 6pm, dinner with friends."
	var before := visits.keys().size()
	var lv0 := {}
	for k: String in visits.keys():
		lv0[k] = level(k)
	entries.append([today(),t])
	while entries.size() > MAX_ENTRIES:
		entries.pop_front()
	recount()
	var fresh: Array = []
	var grown: Array = []
	for k: String in ORDER:
		if not visits.has(k):
			continue
		if not lv0.has(k):
			fresh.append(String(KINDS[k][0]))
		elif level(k) > int(lv0[k]):
			grown.append(String(KINDS[k][0]))
	var msg := "Day %d added: %d stops." % [entries.size(),day.size()]
	if not fresh.is_empty():
		msg += " New: "+", ".join(fresh)+"."
	if not grown.is_empty():
		msg += " Upgraded: "+", ".join(grown)+"."
	if fresh.is_empty() and grown.is_empty() and before > 0:
		msg += " Same places as before: keep visiting and they grow."
	if paid_day != today() and not dry():
		paid_day = today()
		g.cash += PAY
		if not g.legacy_rules:
			g.bonus_xp += XP
		msg += " +%d coins for today's entry." % PAY
	return msg

func dry() -> bool:
	return g.paris != null and g.paris.dry

# ---------------- save ----------------
func save_state(file: ConfigFile) -> void:
	file.set_value("myworld","entries",entries)
	file.set_value("myworld","paid_day",paid_day)

func load_state(file: ConfigFile) -> void:
	entries = []
	var e = file.get_value("myworld","entries",[])
	if e is Array:
		for it in e:
			if it is Array and (it as Array).size() >= 2:
				entries.append([String(it[0]),String(it[1])])
	paid_day = String(file.get_value("myworld","paid_day",""))
	recount()

# ---------------- going there ----------------
func spawn_pos() -> Vector3:
	return C+Vector3(0.3,1.3,3.6)

func at() -> bool:
	if g.player == null:
		return false
	var p: Vector3 = g.player.position
	return Vector2(p.x-C.x,p.z-C.z).length() < 500.0 and absf(p.y-C.y) < 140.0

func go() -> void:
	if g.player == null or g.paris == null or g.paris.list.is_empty():
		return
	if at():
		close_panel()
		g.paris.go_portal()
		return
	build()
	g.paris.list[0].move_player(spawn_pos())
	g.player.rotation.y = 0.0
	if entries.is_empty():
		g._show_toast("This is your home. Tap TELL MY DAY and describe your day: your morning and evening play out here, and the front door leads to the real city.")
		auto_open = true
	else:
		g._show_toast("MY HOME: %d days told. Tap TELL MY DAY to add today, or step out the front door into the city." % entries.size())
	g._refresh_hud()

# ---------------- building ----------------
static func cell(i: int) -> Vector2i:
	# Lot i on a square spiral round the home: 0 is north-west of it, then clockwise, ring by ring.
	var ring := 1
	var first := 0
	while i >= first+ring*8:
		first += ring*8
		ring += 1
	var k := i-first
	var side := ring*2
	var edge := k/side
	var off := k % side
	if edge == 0:
		return Vector2i(-ring+1+off,-ring)
	if edge == 1:
		return Vector2i(ring,-ring+1+off)
	if edge == 2:
		return Vector2i(ring-1-off,ring)
	return Vector2i(-ring,ring-1-off)

func signature() -> String:
	return "h%d,%s,m%d" % [level("home"),"r" if not routine.is_empty() else "",int(g.mall_in.home_sig()) if g.mall_in != null else 0]

func build() -> void:
	var sig := signature()
	if island != null and is_instance_valid(island) and sig == built_sig:
		return
	if island != null and is_instance_valid(island):
		island.queue_free()
	me = {}
	car = null
	lots = {}
	stations = {}
	built_sig = sig
	island = Node3D.new()
	island.name = "MyWorld"
	island.position = C
	g.add_child(island)
	var half := HALF
	g._hm(island,Vector3(0,-2.0,0),Vector3(half*2.0,4.0,half*2.0),Color("6fae5c"),true)
	g._hm(island,Vector3(0,-9.0,0),Vector3(half*1.7,10.0,half*1.7),Color("7a5a3c"))
	g._hm(island,Vector3(0,-18.0,0),Vector3(half*1.1,8.0,half*1.1),Color("5c4530"))
	for sgn: float in [-1.0,1.0]:
		g._hm(island,Vector3(sgn*half,1.0,0),Vector3(0.6,6.0,half*2.0),Color(1,1,1,0),true).visible = false
		g._hm(island,Vector3(0,1.0,sgn*half),Vector3(half*2.0,6.0,0.6),Color(1,1,1,0),true).visible = false
	# the street past the home: the car leaves along it for the city
	var asphalt := Color("5b6068")
	g._hm(island,Vector3(0,0.04,RING),Vector3(half*2.0,0.08,ROAD),asphalt)
	for i in 9:
		g._hm(island,Vector3(-half+4.0+float(i)*7.5,0.09,RING),Vector3(3.0,0.02,0.18),Color("f2efe6"))
	house()
	# trees round the rim so the edge reads as an island
	var rng := RandomNumberGenerator.new()
	rng.seed = 8484
	var trees := ["nature_oak","nature_maple","tree_round","nature_cherry","palm","nature_pine"]
	var n := int(half/5.0)
	for i in n*4:
		var a2 := float(i)*TAU/float(n*4)+rng.randf()*0.1
		var rr := half-rng.randf_range(2.5,5.5)
		var q := Vector3(clampf(cos(a2)*half*1.5,-rr,rr),0.0,clampf(sin(a2)*half*1.5,-rr,rr))
		if absf(q.z-RING) < 5.0:
			continue
		plant(String(trees[rng.randi() % trees.size()]),q,rng.randf_range(5.0,8.0),rng.randf()*TAU)
	spawn_me()

func tag(text: String, pos: Vector3, col: Color, size: int) -> Label3D:
	var lb := Label3D.new()
	lb.text = text
	lb.font_size = size
	lb.pixel_size = 0.012
	lb.outline_size = 10
	lb.modulate = col
	lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb.position = pos
	island.add_child(lb)
	return lb

func bounds(model: Node3D) -> AABB:
	var out := AABB()
	var first := true
	var inv := model.global_transform.affine_inverse()
	var stack: Array = [model]
	while not stack.is_empty():
		var nd: Node = stack.pop_back()
		for ch in nd.get_children():
			stack.append(ch)
		if nd is MeshInstance3D and (nd as MeshInstance3D).mesh != null:
			var bb: AABB = (inv*(nd as MeshInstance3D).global_transform)*(nd as MeshInstance3D).mesh.get_aabb()
			out = bb if first else out.merge(bb)
			first = false
	return out

func fit(model: Node3D, footprint: float, max_h := 0.0) -> float:
	# Scales a kit model so its longer side on the ground is `footprint` m and stands it on the ground.
	# Returns its height.
	var bb := bounds(model)
	var side := maxf(bb.size.x,bb.size.z)
	if side < 0.01:
		return 0.0
	var s := footprint/side
	if max_h > 0.0 and bb.size.y*s > max_h:
		s = max_h/bb.size.y
	model.scale = model.scale*s
	model.position.y -= bb.position.y*s
	model.position.x -= (bb.position.x+bb.size.x*0.5)*s
	model.position.z -= (bb.position.z+bb.size.z*0.5)*s
	return bb.size.y*s

func plant(name: String, pos: Vector3, height: float, yaw: float) -> void:
	var holder := Node3D.new()
	holder.position = pos
	holder.rotation.y = yaw
	island.add_child(holder)
	tree(holder,name,Vector3.ZERO,height)

func to_home(p: Vector3) -> Vector3:
	var d := Vector3(-p.x,0,-p.z)
	return d.normalized() if d.length() > 0.1 else Vector3(0,0,1)

func front(kind: String) -> Vector3:
	# Where you stand at a lot: the side that faces the home.
	var p: Vector3 = lots.get(kind,Vector3.ZERO)
	return p+to_home(p)*(LOT*0.5+1.5)

func parking(place: String) -> Vector3:
	# Where the car stops at a place.
	if place == "home" or not lots.has(place):
		return HOME_PK
	var p: Vector3 = lots[place]
	var d := to_home(p)
	return p+d*(LOT*0.5+2.6)+Vector3(d.z,0,-d.x)*(-3.4)

func house() -> void:
	# Your home in the middle of the island: a cutaway house (low walls, no roof, so you can always
	# see in) with a bedroom, a bathroom, a kitchen and a living room. The day starts and ends here.
	var lv := level("home")
	var h := Node3D.new()
	h.name = "Home"
	island.add_child(h)
	var hw := HOME_W*0.5
	var hd := HOME_D*0.5
	var wall := Color("f1e9da")
	var wh := 1.4
	g._hm(h,Vector3(0,0.05,0),Vector3(HOME_W,0.06,HOME_D),Color("c99a6b"))
	g._hm(h,Vector3(-5.8,0.07,-2.2),Vector3(6.0,0.06,7.0),Color("b9c7dd"))			# bedroom rug colour
	g._hm(h,Vector3(0.9,0.07,-4.3),Vector3(1.2,0.06,3.3),Color("cfe6ea"))			# bathroom tiles
	g._hm(h,Vector3(5.2,0.07,-3.0),Vector3(7.4,0.06,5.8),Color("e6dccb"))			# kitchen floor
	g._hm(h,Vector3(0,wh*0.5,-hd),Vector3(HOME_W+0.25,wh,0.25),wall,true)
	g._hm(h,Vector3(-hw,wh*0.5,0),Vector3(0.25,wh,HOME_D),wall,true)
	g._hm(h,Vector3(hw,wh*0.5,0),Vector3(0.25,wh,HOME_D),wall,true)
	var sw := (HOME_W-2.8)*0.5
	g._hm(h,Vector3(-1.4-sw*0.5,wh*0.5,hd),Vector3(sw,wh,0.25),wall,true)
	g._hm(h,Vector3(1.4+sw*0.5,wh*0.5,hd),Vector3(sw,wh,0.25),wall,true)
	g._hm(h,Vector3(-1.5,1.35,hd),Vector3(0.2,2.7,0.3),Color("8a5a3a"))				# door posts
	g._hm(h,Vector3(1.5,1.35,hd),Vector3(0.2,2.7,0.3),Color("8a5a3a"))
	g._hm(h,Vector3(0,2.75,hd),Vector3(3.2,0.2,0.3),Color("8a5a3a"))
	# inside walls (you can walk through them: they only mark the rooms)
	var inner := wall.darkened(0.06)
	g._hm(h,Vector3(-2.5,wh*0.5,-3.3),Vector3(0.18,wh,5.4),inner)
	g._hm(h,Vector3(-1.1,wh*0.5,-2.5),Vector3(2.8,wh,0.18),inner)
	g._hm(h,Vector3(1.5,wh*0.5,-4.25),Vector3(0.18,wh,3.5),inner)
	g._hm(h,Vector3(6.6,0.5,0.0),Vector3(4.6,1.0,0.5),Color("8a5a3a"))				# breakfast bar
	g._hm(h,Vector3(6.6,1.02,0.0),Vector3(4.8,0.05,0.6),Color("e9e2d2"))
	# furniture that is not a station
	g._hm(h,Vector3(-8.3,1.0,2.5),Vector3(0.7,2.0,2.2),Color("7a5a3c"))				# wardrobe
	g._hm(h,Vector3(8.4,1.0,-5.2),Vector3(0.8,2.0,0.9),Color("f4f4f4"))				# fridge
	g._hm(h,Vector3(-6.0,0.09,3.6),Vector3(3.0,0.04,2.2),Color("d98a5a"))			# rug
	put(h,"planter",Vector3(-1.8,0.1,5.2),1.2)
	put(h,"planter",Vector3(8.2,0.1,5.2),1.2)
	# stations: where the copy of you lives its day at home
	make_station("home:bed",Vector3(-6.0,0,-2.0),PI,"sleep")
	make_station("home:kitchen",Vector3(5.2,0,-4.0),0.0,"counter")
	make_station("home:sofa",Vector3(5.6,0,4.3),0.0,"sofa")
	make_station("home:bath",Vector3(0.9,0,-4.5),0.0,"shower")
	if g.mall_in != null:
		g.mall_in.home_items(h)   # v0.89: furniture and plushies bought at Civic Mall
	# the way out: path to the ring road, and the driveway where your car waits
	g._hm(h,Vector3(0,0.05,(hd+RING)*0.5),Vector3(2.4,0.08,RING-hd),Color("e9e2d2"))
	g._hm(h,Vector3(HOME_PK.x,0.045,(HOME_PK.z+RING)*0.5-0.5),Vector3(3.4,0.08,RING-HOME_PK.z+5.0),Color("5b6068"))
	# the pad at the end of the front path: step on it to go out into the city
	var pad := MeshInstance3D.new()
	pad.mesh = g._fc_torus(1.5,1.9)
	pad.material_override = g._fc_glow(Color("6ad8ff"))
	pad.scale = Vector3(1,0.2,1)
	pad.position = OUT_PAD+Vector3(0,0.14,0)
	h.add_child(pad)
	var pl := tag("GO OUT\nwork  ·  market  ·  city",OUT_PAD+Vector3(0,2.6,0),Color("bfeaff"),40)
	pl.pixel_size = 0.01
	var who := String(g.online_name) if String(g.online_name) != "" else "MY"
	var lb := tag(("%s'S HOME" % who.to_upper()) if who != "MY" else "MY HOME",Vector3(0,5.2,0),Color("ffe9a8"),72)
	lb.pixel_size = 0.016
	if routine.is_empty():
		tag("Tap TELL MY DAY: your day plays out here,\nand the places you go appear round your home.",Vector3(0,3.6,hd+3.0),Color("ffffff"),40)
	# the garden grows as you keep telling your days
	tree(h,"nature_oak",Vector3(-hw-3.0,0,hd+1.5),6.5)
	put(h,"nature_bush_flower",Vector3(-3.4,0.05,hd+1.2),2.0)
	put(h,"nature_bush_flower",Vector3(3.4,0.05,hd+1.2),2.0)
	if lv >= 2:
		tree(h,"nature_cherry",Vector3(hw+3.0,0,-hd+1.0),6.0)
		put(h,"nature_hedge",Vector3(-hw-1.6,0.05,0),4.5,PI*0.5)
		put(h,"bench",Vector3(-hw-3.0,0.05,-3.0),2.2,PI*0.5)
		put(h,"lamp",Vector3(-2.2,0.05,hd+4.0),0.8)
	if lv >= 3:
		g._hm(h,Vector3(hw+4.2,0.06,2.6),Vector3(4.2,0.1,6.0),Color("e9e2d2"))		# pool deck
		g._hm(h,Vector3(hw+4.2,0.09,2.6),Vector3(3.2,0.1,5.0),Color("5ac8f0"))		# pool
		tree(h,"palm",Vector3(hw+6.6,0,6.2),6.5)
	if lv >= 4:
		tree(h,"nature_giant",Vector3(-hw-4.5,0,-hd-2.5),11.0)
		put(h,"fountain",Vector3(-5.0,0.05,hd+4.5),3.0)

func lot(kind: String, p: Vector3) -> void:
	var K: Array = KINDS[kind]
	var lv := level(kind)
	var holder := Node3D.new()
	holder.position = p
	holder.name = "Lot_"+kind
	island.add_child(holder)
	var col := Color(String(K[3]))
	g._hm(holder,Vector3(0,0.06,0),Vector3(LOT,0.12,LOT),col.darkened(0.08))
	g._hm(holder,Vector3(0,0.09,0),Vector3(LOT-1.6,0.12,LOT-1.6),col.lightened(0.12))
	# the road from the ring to this place
	var d := to_home(p)
	var far := p.length()-LOT*0.5
	var len := far-RING
	if len > 0.5:
		var mid := d*(LOT*0.5+len*0.5)
		g._hm(holder,Vector3(mid.x,0.04,mid.z),Vector3(ROAD,0.08,len+1.0),Color("5b6068"),false,atan2(d.x,d.z))
	var face := atan2(d.x,d.z)        # buildings look at the home
	var top := 7.0
	if kind == "park":
		park(holder,lv)
	else:
		var m: Node3D = g._try_model("res://models/%s.glb" % String(K[1]))
		if m != null:
			var turn := Node3D.new()
			turn.rotation.y = face
			holder.add_child(turn)
			turn.add_child(m)
			var size := float(K[2])*(1.0+0.12*float(lv-1))
			top = fit(m,minf(size,LOT-3.0),16.0+4.0*float(lv))+1.5
			var body := StaticBody3D.new()
			var cs := CollisionShape3D.new()
			var bs := BoxShape3D.new()
			var bb := bounds(m)
			bs.size = Vector3(maxf(2.0,bb.size.x*m.scale.x*0.86),top,maxf(2.0,bb.size.z*m.scale.z*0.86))
			cs.shape = bs
			body.position.y = top*0.5
			body.add_child(cs)
			turn.add_child(body)
		extras(holder,kind,lv)
	var times := int(visits.get(kind,0))
	var line := String(K[0])
	if lv > 1:
		line += "  ·  LEVEL %d" % lv
	var lb := Label3D.new()
	lb.text = line+"\n%d visit%s" % [times,"" if times == 1 else "s"]
	lb.font_size = 64
	lb.pixel_size = 0.022
	lb.outline_size = 10
	lb.modulate = col.lightened(0.55)
	lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb.position = Vector3(0,top+2.2,0)
	holder.add_child(lb)
	var right := Vector3(d.z,0,-d.x)
	make_station(kind,p+d*(LOT*0.5+0.6)+right*5.2,atan2(-d.x,-d.z),String(ACTS.get(kind,"wait")))

func put(holder: Node3D, name: String, pos: Vector3, footprint: float, yaw := 0.0) -> void:
	var m: Node3D = g._try_model("res://models/%s.glb" % name)
	if m == null:
		return
	var h := Node3D.new()
	h.position = pos
	h.rotation.y = yaw
	holder.add_child(h)
	h.add_child(m)
	fit(m,footprint)

func tree(holder: Node3D, name: String, pos: Vector3, height: float) -> void:
	var m: Node3D = g._try_model("res://models/%s.glb" % name)
	if m == null:
		return
	var h := Node3D.new()
	h.position = pos
	holder.add_child(h)
	h.add_child(m)
	var bb := bounds(m)
	if bb.size.y > 0.01:
		var s := height/bb.size.y
		m.scale = m.scale*s
		m.position.y -= bb.position.y*s

func park(holder: Node3D, lv: int) -> void:
	var e := LOT*0.5-2.6
	tree(holder,"nature_oak",Vector3(-e,0,-e),7.5)
	tree(holder,"nature_maple",Vector3(e,0,-e),7.0)
	tree(holder,"nature_cherry",Vector3(-e,0,e),6.0)
	tree(holder,"tree_round",Vector3(e,0,e),6.5)
	put(holder,"bench",Vector3(0,0.1,-4.0),2.2)
	put(holder,"nature_bush_flower",Vector3(-4.0,0.1,0),2.2)
	put(holder,"nature_bush_flower",Vector3(4.0,0.1,0),2.2)
	if lv >= 2:
		put(holder,"fountain",Vector3(0,0.1,0),4.2)
		tree(holder,"nature_cherry2",Vector3(0,0,-e),6.5)
	if lv >= 3:
		tree(holder,"nature_giant",Vector3(0,0,e-1.0),11.0)
		put(holder,"lamp",Vector3(-6.0,0.1,6.0),0.8)
		put(holder,"lamp",Vector3(6.0,0.1,-6.0),0.8)

func extras(holder: Node3D, kind: String, lv: int) -> void:
	# A few props per kind and more of them as the place levels up.
	var e := LOT*0.5-2.2
	put(holder,"lamp",Vector3(-e,0.1,e),0.8)
	if kind == "cafe" or kind == "food":
		put(holder,"cafe_table",Vector3(-5.5,0.1,6.5),1.6)
		put(holder,"cafe_chair",Vector3(-7.0,0.1,6.5),0.8,PI*0.5)
		put(holder,"cafe_chair",Vector3(-4.0,0.1,6.5),0.8,-PI*0.5)
		if lv >= 2:
			put(holder,"cafe_table",Vector3(5.5,0.1,6.5),1.6)
			put(holder,"cafe_chair",Vector3(7.0,0.1,6.5),0.8,-PI*0.5)
			put(holder,"planter",Vector3(0,0.1,8.0),1.6)
	elif kind == "work" or kind == "bank":
		put(holder,"planter",Vector3(-5.0,0.1,e),1.6)
	elif kind == "gym":
		tree(holder,"palm",Vector3(e,0,e),6.5)
	elif kind == "travel":
		put(holder,"bus_shelter",Vector3(5.0,0.1,e-0.5),4.0,PI)
	elif kind == "fun":
		put(holder,"game_table",Vector3(-6.0,0.1,6.0),2.0)
		put(holder,"beanbag",Vector3(5.5,0.1,6.5),1.4)
	if lv >= 2:
		tree(holder,"nature_maple2",Vector3(-e,0,-e),6.5)
		put(holder,"lamp",Vector3(e,0.1,-e),0.8)
	if lv >= 3:
		tree(holder,"nature_cherry",Vector3(e,0,-e+3.0),6.0)
		put(holder,"nature_bush_flower",Vector3(0,0.1,e),2.2)
		put(holder,"bin",Vector3(e,0.1,e-3.0),0.7)
	if lv >= 4:
		put(holder,"billboard",Vector3(-e,0.1,0),3.0,PI*0.5)

# ---------------- the copy of you ----------------
static func room_of(words: String, h: float) -> String:
	var low := " "+words.to_lower()+" "
	for w: String in ["sleep","slept","bed","nap","woke","wake"]:
		if low.contains(w):
			return "home:bed"
	for w: String in ["shower","bath","brush","wash"]:
		if low.contains(w):
			return "home:bath"
	for w: String in ["coffee","tea","breakfast","cook","lunch","dinner","supper","eat","ate ","snack","kitchen"]:
		if low.contains(w):
			return "home:kitchen"
	if h >= 22.5 or h < 5.5:
		return "home:bed"
	return "home:sofa"

static func key_of(it: Array) -> String:
	return room_of(String(it[2]),float(it[0])) if String(it[1]) == "home" else String(it[1])

static func place_of(key: String) -> String:
	return "home" if key.begins_with("home") else key

func spawn_me() -> void:
	if routine.is_empty():
		return
	var seed_i := absi(hash(String(g.online_name)))%900+7
	var st0: Dictionary = stations.get("home:bed",{})
	var start: Vector3 = st0.get("pos",Vector3(0,0,2))
	var pp: Dictionary = g._cm_person(island,Vector3(start.x,0.12,start.z),0.0,seed_i)
	if pp.is_empty():
		return
	g.cm_people.erase(pp)
	if pp.has("surf"):
		g._dress(pp,g.look)			# the copy wears what you wear
	var node: Node3D = (pp["root"] as Node3D).get_parent()
	me = {"pp":pp,"node":node,"pos":node.position,"yaw":0.0,"phase":0.0,"place":"home","key":"","steps":[],"in_car":false}
	me_tag = Label3D.new()
	me_tag.font_size = 44
	me_tag.pixel_size = 0.008
	me_tag.outline_size = 10
	me_tag.modulate = Color("fff3c4")
	me_tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	me_tag.position = Vector3(0,2.7,0)
	node.add_child(me_tag)
	# your car, waiting on the driveway
	var ci := 1
	if "car_id" in g and "CARS" in g:
		ci = int((g.CARS[g.car_id] as Dictionary).get("model",g.car_id))
	var cm: Node3D = g._try_model("res://models/car_%d.glb" % ci)
	if cm != null:
		car = Node3D.new()
		car.position = HOME_PK+Vector3(0,0.1,0)
		car.rotation.y = PI
		island.add_child(car)
		car.add_child(cm)
		fit(cm,4.4)

func hour() -> float:
	return fmod(clock,DAY_LEN)/DAY_LEN*24.0

func now_item() -> Array:
	if routine.is_empty():
		return []
	var h := hour()
	var cur: Array = routine[routine.size()-1]
	for it: Array in routine:
		if float(it[0]) <= h:
			cur = it
	return cur

func ring_route(a: Vector3, b: Vector3) -> Array:
	# By car from a to b: out to the ring road, round it the short way, and in again.
	var aa := atan2(a.z,a.x)
	var ab := atan2(b.z,b.x)
	var diff := wrapf(ab-aa,-PI,PI)
	var pts: Array = [Vector3(cos(aa)*RING,0,sin(aa)*RING)]
	var n := int(ceil(absf(diff)/0.22))
	for i in range(1,n):
		var a2 := aa+diff*float(i)/float(n)
		pts.append(Vector3(cos(a2)*RING,0,sin(a2)*RING))
	pts.append(Vector3(cos(ab)*RING,0,sin(ab)*RING))
	pts.append(b)
	return pts

func plan(key: String) -> void:
	# Lays out how the copy of you gets to the next stop. At home it walks from room to room.
	# Anything away from home happens in the real city: it drives off down the street and is gone
	# until the day brings it home again.
	var steps: Array = []
	var here := String(me.place)
	var out := not key.begins_with("home")
	var st: Dictionary = stations.get(key,{})
	var gate := Vector3(HOME_PK.x,0,RING)
	if out:
		if here == "home" and not bool(me.in_car):
			steps.append(["walk",HALL])
			steps.append(["walk",DOOR])
			steps.append(["walk",HOME_PK+Vector3(1.4,0,0)])
			steps.append(["hide"])
		if here != "out" or bool(me.in_car):
			steps.append(["drive",[gate,AWAY]])
		steps.append(["away"])
	else:
		if here == "out" or bool(me.in_car):
			steps.append(["back"])
			steps.append(["drive",[gate,HOME_PK]])
			steps.append(["show",HOME_PK,"home"])
			steps.append(["walk",DOOR])
		steps.append(["walk",HALL])
		if not st.is_empty():
			steps.append(["walk",st.pos])
		steps.append(["act"])
	me.steps = steps
	me.key = key

func tick(delta: float) -> void:
	if g.player == null:
		return
	var here := at()
	if layer != null:
		layer.visible = here and not g.paused
	if not here:
		return
	if layer == null:
		build_ui()
	if auto_open and panel != null and not g.paused:
		auto_open = false
		open_panel()
	# walked off the edge: back home
	if g.player.position.y < C.y-14.0:
		g.paris.list[0].move_player(spawn_pos())
	if panel != null and not panel.visible and typing():
		edit.release_focus()
	var lp: Vector3 = g.player.position-C
	var near_pad := Vector2(lp.x-OUT_PAD.x,lp.z-OUT_PAD.z).length() < 1.7
	if near_pad and not on_pad and g.day_jobs != null and not g.day_jobs.busy() and (panel == null or not panel.visible):
		go_out()
	on_pad = near_pad
	var it := now_item()
	var acting := not me.is_empty() and not (me.steps as Array).is_empty() and String(me.steps[0][0]) in ["act","away"]
	# the day waits a little while you travel, so every stop gets its time
	clock += delta*(1.0 if acting or me.is_empty() else 0.3)
	if clock_lb != null:
		clock_lb.visible = panel == null or not panel.visible
		if it.is_empty():
			clock_lb.text = "MY HOME"
		else:
			clock_lb.text = "MY HOME  ·  %s  ·  %s" % [hhmm(hour()),String(it[2])]
	if me.is_empty() or it.is_empty():
		return
	var node: Node3D = me.node
	if not is_instance_valid(node):
		me = {}
		return
	var key := key_of(it)
	if String(me.key) != key:
		stop_act()
		plan(key)
	var label := "%s\n%s  %s" % [String(g.online_name),hhmm(float(it[0])),String(it[2])]
	var steps: Array = me.steps
	if steps.is_empty():
		return
	var s: Array = steps[0]
	var what := String(s[0])
	if what == "act":
		var doing := do_act(stations.get(key,{}),String(it[2]))
		if me_tag != null and is_instance_valid(me_tag):
			me_tag.text = label+"\n("+doing+")"
		return
	if what == "away":
		node.visible = false
		if car != null:
			car.visible = false
		me.place = "out"
		me.in_car = false
		if clock_lb != null and clock_lb.visible:
			clock_lb.text += "  ·  out in the city"
		return
	if what == "back":
		if car != null:
			if String(me.place) == "out" and not bool(me.in_car):
				car.position = AWAY+Vector3(0,0.1,0)
			car.visible = true
		me.in_car = true
		steps.pop_front()
		return
	if what == "hide":
		node.visible = false
		me.in_car = true
		steps.pop_front()
		return
	if what == "show":
		var at_p: Vector3 = s[1]
		var p2 := at_p+Vector3(1.4,0,0)
		p2.y = 0.12
		me.pos = p2
		node.position = p2
		node.visible = true
		me.in_car = false
		me.place = String(s[2])
		steps.pop_front()
		return
	if what == "drive":
		var pts: Array = s[1]
		if car == null or pts.is_empty():
			steps.pop_front()
			return
		var cp: Vector3 = car.position
		var tgt: Vector3 = pts[0]
		var to2 := Vector3(tgt.x-cp.x,0,tgt.z-cp.z)
		if to2.length() < 0.6:
			pts.pop_front()
			if pts.is_empty():
				steps.pop_front()
			return
		var stp := minf(18.0*delta,to2.length())
		cp += to2.normalized()*stp
		cp.y = 0.1
		car.position = cp
		car.rotation.y = lerp_angle(car.rotation.y,atan2(-to2.x,-to2.z),minf(1.0,delta*6.0))
		return
	# walk
	var goal: Vector3 = s[1]
	var pos: Vector3 = me.pos
	var to := Vector3(goal.x-pos.x,0,goal.z-pos.z)
	if to.length() <= 0.3:
		steps.pop_front()
	else:
		var step := minf(4.2*delta,to.length())
		pos += to.normalized()*step
		pos.y = 0.12
		me.pos = pos
		node.position = pos
		me.yaw = lerp_angle(float(me.yaw),atan2(-to.x,-to.z),minf(1.0,delta*8.0))
		node.rotation = Vector3(0,float(me.yaw),0)
		me.phase = float(me.phase)+delta*7.0
	g._pose_person(me.pp,float(me.phase),1.0)
	if me_tag != null and is_instance_valid(me_tag):
		me_tag.text = label

# ---------------- what you do at each place ----------------
func make_station(key: String, at: Vector3, yaw: float, mode: String) -> void:
	# A small set where the copy of you acts out a stop: a coffee counter, a desk, a bed, a mat...
	# The person stands at its origin and faces local -Z.
	var h := Node3D.new()
	h.position = at+Vector3(0,0.02,0)
	h.rotation.y = yaw
	island.add_child(h)
	var S := {"pos":at,"yaw":yaw,"mode":mode,"zzz":null}
	var wood := Color("8a5a3a")
	var white := Color("f4f1ea")
	if mode == "counter":
		g._hm(h,Vector3(0,0.5,-0.85),Vector3(2.6,1.0,0.6),wood)
		g._hm(h,Vector3(0,1.02,-0.85),Vector3(2.7,0.05,0.7),Color("e9e2d2"))
		g._hm(h,Vector3(-0.8,1.3,-0.9),Vector3(0.42,0.5,0.36),Color("30343a"))			# coffee machine
		g._hm(h,Vector3(-0.8,1.13,-0.66),Vector3(0.2,0.03,0.16),Color("c9ccd2"))
		g._hm(h,Vector3(-0.8,1.5,-0.72),Vector3(0.3,0.08,0.06),Color("d94f4f"))
		g._hm(h,Vector3(0.95,1.07,-0.85),Vector3(0.5,0.05,0.4),Color("22252b"))			# hob
		cup(h,Vector3(0.1,1.1,-0.7),white)
		cup(h,Vector3(0.95,1.16,-0.85),Color("8a8f98"),0.14,0.14)
		steam(h,Vector3(0.1,1.2,-0.7))
	elif mode == "desk" or mode == "read":
		g._hm(h,Vector3(0,0.74,-0.6),Vector3(1.4,0.07,0.75),wood)
		for sx: float in [-0.62,0.62]:
			g._hm(h,Vector3(sx,0.37,-0.6),Vector3(0.07,0.74,0.65),wood.darkened(0.25))
		chair(h)
		if mode == "desk":
			g._hm(h,Vector3(0,0.79,-0.5),Vector3(0.46,0.025,0.3),Color("3a3f48"))
			var scr: MeshInstance3D = g._hm(h,Vector3(0,0.95,-0.68),Vector3(0.46,0.3,0.025),Color("7fd0ff"))
			scr.material_override = g._fc_glow(Color("7fd0ff"))
			cup(h,Vector3(0.5,0.82,-0.45),white)
		else:
			g._hm(h,Vector3(0,0.8,-0.45),Vector3(0.42,0.04,0.3),Color("c94f4f"))
			g._hm(h,Vector3(-0.45,0.84,-0.7),Vector3(0.3,0.12,0.22),Color("4f7fc9"))
			g._hm(h,Vector3(0.45,0.82,-0.72),Vector3(0.3,0.08,0.22),Color("5fae6a"))
	elif mode == "eat":
		g._hm(h,Vector3(0,0.72,-0.55),Vector3(0.95,0.06,0.75),white)
		g._hm(h,Vector3(0,0.36,-0.55),Vector3(0.12,0.72,0.12),Color("8a8f98"))
		chair(h)
		cup(h,Vector3(0,0.78,-0.42),Color("e8c9a0"),0.13,0.07)
		cup(h,Vector3(0.3,0.8,-0.62),Color("7fc6e8"))
		steam(h,Vector3(0,0.88,-0.42))
	elif mode == "bench":
		put(h,"bench",Vector3(0,0.0,0.1),2.2,PI)
	elif mode == "sofa":
		var fab := Color("5f7fa8")
		g._hm(h,Vector3(0,0.24,0.2),Vector3(2.3,0.48,0.9),fab)
		g._hm(h,Vector3(0,0.62,0.6),Vector3(2.3,0.76,0.24),fab.darkened(0.12))
		for sx2: float in [-1.22,1.22]:
			g._hm(h,Vector3(sx2,0.4,0.2),Vector3(0.22,0.8,0.9),fab.darkened(0.2))
		g._hm(h,Vector3(0,0.3,-2.4),Vector3(1.9,0.6,0.45),wood)
		var tv: MeshInstance3D = g._hm(h,Vector3(0,1.15,-2.4),Vector3(1.7,0.95,0.07),Color("7fd0ff"))
		tv.material_override = g._fc_glow(Color("6fb8f0"))
		g._hm(h,Vector3(0,0.2,-1.1),Vector3(1.1,0.4,0.6),wood.darkened(0.2))
		cup(h,Vector3(0.3,0.45,-1.1),white)
	elif mode == "shower":
		g._hm(h,Vector3(0,0.04,0),Vector3(1.15,0.08,1.15),Color("dfe9ee"))
		g._hm(h,Vector3(0.5,1.1,-0.5),Vector3(0.05,2.2,0.05),Color("c9ccd2"))
		g._hm(h,Vector3(0.25,2.2,-0.25),Vector3(0.55,0.05,0.55),Color("c9ccd2"))
		var gl := StandardMaterial3D.new()
		gl.albedo_color = Color(0.7,0.9,1.0,0.25)
		gl.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		var pane: MeshInstance3D = g._hm(h,Vector3(-0.6,1.0,0),Vector3(0.04,2.0,1.15),Color.WHITE)
		pane.material_override = gl
		rain(h,Vector3(0.1,2.15,-0.1))
	elif mode == "jacks":
		g._hm(h,Vector3(0,0.04,0),Vector3(2.2,0.06,1.3),Color("3f8fd2"))
		for sx3: float in [-1.5,1.5]:
			g._hm(h,Vector3(sx3,0.16,-0.3),Vector3(0.28,0.28,0.28),Color("30343a"))
			g._hm(h,Vector3(sx3,0.16,0.2),Vector3(0.28,0.28,0.28),Color("30343a"))
			g._hm(h,Vector3(sx3,0.16,-0.05),Vector3(0.08,0.08,0.6),Color("c9ccd2"))
	elif mode == "dance":
		var cols := [Color("ff5aa0"),Color("5ad8ff"),Color("ffd23f"),Color("9b6bd6")]
		for ix in 2:
			for iz in 2:
				var tile: MeshInstance3D = g._hm(h,Vector3(-0.6+1.2*float(ix),0.05,-0.6+1.2*float(iz)),Vector3(1.15,0.08,1.15),cols[ix*2+iz])
				tile.material_override = g._fc_glow(cols[ix*2+iz])
		g._hm(h,Vector3(-1.6,0.6,-0.4),Vector3(0.5,1.2,0.5),Color("22252b"))
		g._hm(h,Vector3(1.6,0.6,-0.4),Vector3(0.5,1.2,0.5),Color("22252b"))
	elif mode == "sleep":
		g._hm(h,Vector3(0,0.2,1.2),Vector3(1.5,0.4,2.3),wood)
		g._hm(h,Vector3(0,0.46,1.2),Vector3(1.4,0.14,2.2),white)
		g._hm(h,Vector3(0,0.58,2.05),Vector3(0.9,0.12,0.4),Color("cfe3f5"))
		g._hm(h,Vector3(0,0.56,0.9),Vector3(1.42,0.1,1.3),Color("6f9fd8"))
		g._hm(h,Vector3(0,0.75,2.36),Vector3(1.5,1.1,0.1),wood.darkened(0.2))
		g._hm(h,Vector3(1.15,0.3,2.0),Vector3(0.5,0.6,0.5),wood.darkened(0.1))			# bedside table
		var lamp: MeshInstance3D = g._hm(h,Vector3(1.15,0.78,2.0),Vector3(0.22,0.3,0.22),Color("ffe9a8"))
		lamp.material_override = g._fc_glow(Color("ffe9a8"))
		var z := Label3D.new()
		z.text = "z z Z"
		z.font_size = 72
		z.pixel_size = 0.012
		z.outline_size = 10
		z.modulate = Color("cfe3f5")
		z.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		z.position = Vector3(0.5,1.7,1.9)
		z.visible = false
		h.add_child(z)
		S["zzz"] = z
	elif mode == "atm":
		g._hm(h,Vector3(0,0.9,-0.75),Vector3(0.8,1.8,0.5),Color("3a5f8a"))
		var scr2: MeshInstance3D = g._hm(h,Vector3(0,1.3,-0.49),Vector3(0.5,0.36,0.03),Color("9fe0b0"))
		scr2.material_override = g._fc_glow(Color("9fe0b0"))
		g._hm(h,Vector3(0,1.0,-0.46),Vector3(0.4,0.14,0.08),Color("c9ccd2"))
	elif mode == "browse":
		g._hm(h,Vector3(0,0.45,-0.9),Vector3(2.2,0.9,0.7),Color("e9e2d2"))
		var fruit := [Color("e04a3a"),Color("f2b24a"),Color("5fbf7f"),Color("9b6bd6"),Color("ffd23f")]
		for k in 5:
			g._hm(h,Vector3(-0.85+0.42*float(k),1.0,-0.9),Vector3(0.34,0.22,0.5),fruit[k])
		g._hm(h,Vector3(0,1.9,-0.9),Vector3(2.4,0.08,1.1),Color("d6a6c8"))
		for sx4: float in [-1.1,1.1]:
			g._hm(h,Vector3(sx4,0.95,-0.9),Vector3(0.06,1.9,0.06),Color("8a8f98"))
	else:
		g._hm(h,Vector3(0.9,1.1,-0.2),Vector3(0.07,2.2,0.07),Color("8a8f98"))
		var board: MeshInstance3D = g._hm(h,Vector3(0.9,2.0,-0.2),Vector3(0.7,0.45,0.05),Color("ffd23f"))
		board.material_override = g._fc_glow(Color("ffd23f"))
	stations[key] = S

func chair(h: Node3D) -> void:
	var c := Color("4a4f57")
	g._hm(h,Vector3(0,0.42,0.05),Vector3(0.46,0.06,0.46),c)
	g._hm(h,Vector3(0,0.75,0.27),Vector3(0.46,0.6,0.05),c)
	g._hm(h,Vector3(0,0.21,0.05),Vector3(0.08,0.42,0.08),c.darkened(0.3))

func cup(h: Node3D, pos: Vector3, col: Color, radius := 0.05, height := 0.1) -> void:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = radius
	cm.bottom_radius = radius*0.8
	cm.height = height
	cm.radial_segments = 10
	cm.rings = 0
	mi.mesh = cm
	mi.material_override = g._material(col)
	mi.position = pos
	h.add_child(mi)

func puffs(h: Node3D, pos: Vector3, col: Color, dir: Vector3, speed: float, grav: float, amount: int, life: float, size: float) -> void:
	var em := CPUParticles3D.new()
	em.amount = amount
	em.lifetime = life
	em.direction = dir
	em.spread = 12.0
	em.gravity = Vector3(0,grav,0)
	em.initial_velocity_min = speed*0.7
	em.initial_velocity_max = speed*1.2
	em.scale_amount_min = 0.5
	em.scale_amount_max = 1.1
	var sm := SphereMesh.new()
	sm.radius = size
	sm.height = size*2.0
	sm.radial_segments = 5
	sm.rings = 2
	var mat := StandardMaterial3D.new()
	mat.albedo_color = col
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	sm.material = mat
	em.mesh = sm
	em.position = pos
	em.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	h.add_child(em)

func steam(h: Node3D, pos: Vector3) -> void:
	puffs(h,pos,Color(1,1,1,0.55),Vector3(0,1,0),0.35,0.25,10,1.6,0.035)

func rain(h: Node3D, pos: Vector3) -> void:
	puffs(h,pos,Color(0.6,0.85,1.0,0.7),Vector3(0,-1,0),2.6,-6.0,26,0.7,0.025)

func limb(name: String) -> Node3D:
	var pp: Dictionary = me.pp
	if not pp.has("limbs"):
		return null
	var n = (pp["limbs"] as Dictionary).get(name)
	return n as Node3D if n != null and is_instance_valid(n) else null

func arm(side: String, upper: float, fore: float, out := 0.09) -> void:
	var a := limb("Arm"+side)
	if a != null:
		var sgn := signf(a.position.x) if absf(a.position.x) > 0.001 else (1.0 if side == "R" else -1.0)
		a.rotation.x = upper
		a.rotation.z = sgn*out
	var f := limb("ForeArm"+side)
	if f != null:
		f.rotation.x = fore

func stop_act() -> void:
	# Back to an ordinary standing person before walking on.
	if me.is_empty() or not is_instance_valid(me.node):
		return
	for side: String in ["L","R"]:
		var leg := limb("Leg"+side)
		if leg != null:
			leg.rotation = Vector3.ZERO
	(me.node as Node3D).rotation = Vector3(0,float(me.yaw),0)
	var p: Vector3 = me.pos
	p.y = 0.12
	me.pos = p
	(me.node as Node3D).position = p
	for k: String in stations.keys():
		var z = (stations[k] as Dictionary).get("zzz")
		if z != null and is_instance_valid(z):
			(z as Label3D).visible = false

func do_act(st: Dictionary, words: String) -> String:
	# Poses the copy of you at the station for this stop. Returns a few words for the label.
	var pp: Dictionary = me.pp
	var node: Node3D = me.node
	var t := clock
	var low := words.to_lower()
	if st.is_empty():
		g._pose_person(pp,float(me.phase),0.0)
		return "here"
	var mode := String(st.mode)
	var yaw := float(st.yaw)
	var at_p: Vector3 = st.pos
	me.yaw = yaw
	var base_y := float(pp.get("base_y",0.0))
	var off := Vector3.ZERO
	var tilt := 0.0
	var what := "here"
	var h := hour()
	var key := String(me.key)
	if mode == "sleep" and (low.contains("woke") or low.contains("wake")) and not low.contains("sleep"):
		mode = "sitbed"
	if mode == "sleep":
		g._pose_person(pp,0.0,0.0)
		arm("L",0.05,0.1)
		arm("R",0.05,0.1)
		off = Vector3(0,0.56,0.3)
		tilt = PI*0.5
		var z = st.get("zzz")
		if z != null and is_instance_valid(z):
			(z as Label3D).visible = true
			(z as Label3D).position.y = 1.7+0.15*sin(t*1.5)
		what = "taking a nap" if low.contains("nap") else "sleeping"
	elif mode == "sitbed":
		g._sit_pose(pp,0.5,base_y)
		arm("L",1.9+0.3*sin(t*2.0),0.6,0.5)
		arm("R",1.9+0.3*sin(t*2.0+1.0),0.6,0.5)
		off = Vector3(0,0,0.25)
		what = "waking up"
	elif mode == "counter":
		g._pose_person(pp,0.0,0.0)
		arm("R",0.95+0.12*sin(t*5.0),0.75+0.3*sin(t*5.0+1.2))
		arm("L",0.75,0.55+0.08*sin(t*2.0))
		var hd := limb("Head")
		if hd != null:
			hd.rotation.x = 0.28
			hd.rotation.y = 0.12*sin(t*0.8)
		what = "making coffee"
		if low.contains("tea"):
			what = "making tea"
		elif low.contains("breakfast"):
			what = "making breakfast"
		elif key == "home:kitchen" and not low.contains("coffee"):
			what = "cooking"
	elif mode == "desk":
		g._sit_pose(pp,0.45,base_y)
		arm("L",0.78,0.78+0.12*sin(t*14.0))
		arm("R",0.78,0.78+0.12*sin(t*14.0+PI))
		what = "in a meeting" if low.contains("meeting") else "working at the laptop"
	elif mode == "read":
		g._sit_pose(pp,0.45,base_y)
		arm("L",0.7,1.05)
		arm("R",0.7+0.3*maxf(0.0,sin(t*0.7)),1.05)
		var hd2 := limb("Head")
		if hd2 != null:
			hd2.rotation.x = 0.3
		what = "reading" if low.contains("read") or low.contains("book") or low.contains("librar") else "studying"
	elif mode == "eat":
		g._sit_pose(pp,0.45,base_y)
		var u := maxf(0.0,sin(t*2.4))
		arm("R",0.55+0.55*u,0.9+0.95*u)
		arm("L",0.6,0.7)
		what = "eating"
		for w: String in ["noodles","lunch","dinner","breakfast","brunch","pizza","sushi","rice"]:
			if low.contains(w):
				what = "eating "+w if w in ["noodles","pizza","sushi","rice"] else "having "+w
				break
	elif mode == "bench":
		g._sit_pose(pp,0.45,base_y)
		arm("L",0.5,0.6)
		arm("R",0.5,0.6+0.1*sin(t*1.1))
		off = Vector3(0,0,0.1)
		what = "enjoying the park" if key == "park" else "waiting"
	elif mode == "sofa":
		g._sit_pose(pp,0.46,base_y)
		arm("L",0.45,0.65)
		arm("R",0.45+0.2*maxf(0.0,sin(t*0.6)),0.9)
		off = Vector3(0,0,0.05)
		what = "watching TV" if low.contains("tv") or low.contains("netflix") or low.contains("movie") else "relaxing at home"
	elif mode == "shower":
		g._pose_person(pp,0.0,0.0)
		arm("L",2.6+0.2*sin(t*5.0),1.3,0.4)
		arm("R",2.6+0.2*sin(t*5.0+PI),1.3,0.4)
		yaw += 0.3*sin(t*1.2)
		what = "taking a shower"
	elif mode == "jacks":
		g._pose_person(pp,0.0,0.0)
		var c := 0.5+0.5*sin(t*7.0)
		arm("L",0.0,0.15,0.2+2.4*c)
		arm("R",0.0,0.15,0.2+2.4*c)
		for side: String in ["L","R"]:
			var leg := limb("Leg"+side)
			if leg != null:
				var sg := signf(leg.position.x) if absf(leg.position.x) > 0.001 else (1.0 if side == "R" else -1.0)
				leg.rotation = Vector3(0,0,sg*0.34*c)
		off = Vector3(0,0.1*absf(sin(t*7.0)),0)
		what = "doing yoga" if low.contains("yoga") else "working out"
	elif mode == "dance":
		g._pose_person(pp,t*6.0,0.35)
		arm("L",2.5+0.35*sin(t*6.0),0.5,0.3)
		arm("R",2.5+0.35*sin(t*6.0+PI),0.5,0.3)
		yaw += 0.5*sin(t*3.0)
		off = Vector3(0,0.06*absf(sin(t*6.0)),0)
		what = "watching a movie" if low.contains("movie") or low.contains("cinema") else "having fun"
	elif mode == "atm":
		g._pose_person(pp,0.0,0.0)
		arm("R",1.05,0.55+0.2*sin(t*6.0))
		what = "at the ATM"
	elif mode == "browse":
		g._pose_person(pp,0.0,0.0)
		arm("R",0.9+0.35*maxf(0.0,sin(t*1.6)),0.5)
		arm("L",0.3,1.2)
		what = "shopping"
	else:
		g._pose_person(pp,0.0,0.0)
		arm("L",0.9,1.6)
		what = "waiting for the ride"
	var p := at_p+off.rotated(Vector3.UP,yaw)
	p.y = 0.12+off.y
	me.pos = p
	node.position = p
	node.rotation = Vector3(tilt,yaw,0)
	return what

# ---------------- screen ----------------
func build_ui() -> void:
	layer = CanvasLayer.new()
	layer.layer = 6
	g.add_child(layer)
	leave_btn = g._button("LEAVE",go)
	leave_btn.add_theme_font_size_override("font_size",20)
	leave_btn.size = Vector2(150,58)
	leave_btn.position = Vector2(24,24)
	layer.add_child(leave_btn)
	tell_btn = g._button("TELL MY DAY",open_panel)
	tell_btn.add_theme_font_size_override("font_size",22)
	tell_btn.add_theme_stylebox_override("normal",g._panel(Color("2f7d4f"),18))
	tell_btn.add_theme_stylebox_override("hover",g._panel(Color("3a9a62"),18))
	tell_btn.add_theme_stylebox_override("pressed",g._panel(Color("245f3c"),18))
	tell_btn.size = Vector2(230,58)
	tell_btn.position = Vector2(190,24)
	layer.add_child(tell_btn)
	var out_btn: Button = g._button("GO OUT",go_out)
	out_btn.add_theme_font_size_override("font_size",22)
	out_btn.add_theme_stylebox_override("normal",g._panel(Color("2f6f9f"),18))
	out_btn.add_theme_stylebox_override("hover",g._panel(Color("3a86bd"),18))
	out_btn.add_theme_stylebox_override("pressed",g._panel(Color("245578"),18))
	out_btn.size = Vector2(170,58)
	out_btn.position = Vector2(430,24)
	layer.add_child(out_btn)
	clock_lb = g._label("",22,Color("fff3c4"))
	clock_lb.position = Vector2(440,92)
	clock_lb.add_theme_color_override("font_outline_color",Color(0,0,0,0.85))
	clock_lb.add_theme_constant_override("outline_size",8)
	layer.add_child(clock_lb)
	panel = PanelContainer.new()
	panel.add_theme_stylebox_override("panel",g._panel(Color("132b3a"),24))
	panel.custom_minimum_size = Vector2(640,0)
	panel.position = Vector2(24,96)
	layer.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",10)
	panel.add_child(col)
	col.add_child(g._label("TELL ME YOUR DAY",26,Color("f0bd62")))
	var help: Label = g._label("Write what you did today in a few lines: places and times. Your world builds itself from it and grows with every day you add. Saved on this device only.",17,Color("cbd8df"))
	help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	help.custom_minimum_size.x = 600
	col.add_child(help)
	edit = LineEdit.new()
	edit.max_length = MAX_TEXT
	edit.custom_minimum_size = Vector2(600,64)
	edit.placeholder_text = "Woke up at 7, coffee at the cafe, office from 9, gym at 6pm, dinner with friends..."
	edit.add_theme_font_size_override("font_size",22)
	edit.virtual_keyboard_enabled = true
	edit.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_DEFAULT
	edit.text_submitted.connect(func(_t): submit())
	col.add_child(edit)
	info = g._label("",17,Color("9fe0b0"))
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.custom_minimum_size.x = 600
	col.add_child(info)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",10)
	col.add_child(row)
	for b: Array in [["Build my world",submit],["Example",example],["Start over",reset],["Close",close_panel]]:
		var bt: Button = g._button(String(b[0]),b[1])
		bt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(bt)
	panel.hide()

func go_out() -> void:
	close_panel()
	if g.day_jobs != null:
		g.day_jobs.open_where(true)

func open_panel() -> void:
	if panel == null:
		return
	info.text = "%d day%s told so far." % [entries.size(),"" if entries.size() == 1 else "s"] if not entries.is_empty() else ""
	panel.show()
	edit.grab_focus()
	if edit.has_method("edit"):
		edit.edit()
	edit.caret_column = edit.text.length()

func typing() -> bool:
	return edit != null and is_instance_valid(edit) and edit.has_focus()

func close_panel() -> void:
	if panel == null:
		return
	if edit.has_method("unedit"):
		edit.unedit()
	edit.release_focus()
	DisplayServer.virtual_keyboard_hide()
	panel.hide()

func example() -> void:
	edit.text = EXAMPLE
	edit.caret_column = edit.text.length()

func submit() -> void:
	var msg := add_entry(edit.text)
	if msg.begins_with("I could not"):
		info.text = msg
		return
	edit.text = ""
	close_panel()
	build()
	clock = DAY_LEN*float(routine[0][0])/24.0 if not routine.is_empty() else clock
	if not dry():
		g._save_progress()
	g._show_toast(msg)
	g._refresh_hud()

func reset() -> void:
	if entries.is_empty():
		info.text = "Nothing to clear yet."
		return
	entries = []
	recount()
	build()
	if not dry():
		g._save_progress()
	info.text = "Cleared. Your world is empty again."
