extends RefCounted
# v0.72: the CURE GUN, rescue quests and the city BOSS. One per portal world (owned by paris.gd as `cu`).
# - Infected roam every city. The cure gun (FIRE button, or F) turns them back into people.
# - Daily quests: cure 10 infected, rescue 5 trapped people, cure 2 brutes, beat the boss.
# - The boss sleeps in its lair. Anyone can wake it; it needs 3 players in the city: with 3 or more every shot
#   hits 10 times harder. Waking it (and CALL PLAYERS) puts a JOIN button on every online player's screen.
# Boss health is shared over the online channel (event "bz"); it also works offline (but one player cannot win).

const ROAM := 9
const GUN_RANGE := 24.0
const GUN_CD := 0.38
const SHOT := 4.0
const BOSS_HP := 12000.0
const BOSS_TIME := 300.0
const BOSS_NEED := 3
const BOSS_RANGE := 70.0
const POWER := 10.0
const CALL_CD := 25.0
const CHARGE_HIT := 5.0      # v0.73: every hit charges the CURE BLAST; a cure charges it more
const CHARGE_CURE := 12.0
const BLAST := 100.0         # boss damage of one blast before the 3-player power (25 shots' worth)
const BLAST_R := 16.0        # every infected this close to you is cured by the blast
const MINION := [3.3,60.0,1.2,6.0]   # the boss's small minions: speed, notice range, bite reach, damage per second (weak)
const MINION_MAX := 10
const MINION_WAVE := 4
const BossModels := preload("res://boss_models.gd")
const BOSS_NAMES := {"paris":"THE EMBER DRAGON","tokyo":"THE NEON SERPENT","newyork":"THE STONE TITAN","bangkok":"THE RIVER KRAKEN"}
# v0.77: each boss is a different creature with its own attacks. atk: the attacks it cycles through
#   slam = a red ring under you; meteor = fireballs around you; breath = a cone of fire from its mouth; line = a row of blasts
#   from it through you; coil = a ring round you (stand in the middle); zigzag = a weaving trail of blasts; stomp = a ring
#   round it; rockfall = rocks over the whole lair; quake = two rings round it; cross = a plus round you;
#   tentacles = a ring of tentacles round you; wave = a wall of water sweeping across.
const ATK_NAMES := {"meteor":"METEOR RAIN","breath":"FIRE BREATH","line":"VENOM STRIKE","coil":"CONSTRICT","zigzag":"VENOM SPIT","stomp":"ROCK STOMP","rockfall":"ROCKFALL","quake":"EARTHQUAKE","cross":"RIVER CROSS","tentacles":"TENTACLE GRAB","wave":"TIDAL WAVE","firewave":"FIRE WAVE","inferno":"INFERNO SPIRAL","xline":"NEON CROSSFIRE","surge":"NEON SURGE","avalanche":"AVALANCHE","pillars":"TITAN PILLARS","whirl":"WHIRLPOOL","geyser":"RIVER GEYSERS"}
# v0.80: Phase 2 (at half health): each boss swaps to a second attack list with two new patterns.
const PHASE2 := {"paris":["PHASE 2: FIRE STORM","Fire waves and a spiral of flames"],"tokyo":["PHASE 2: NEON OVERLOAD","Crossfire and surge lanes: find the safe lane"],"newyork":["PHASE 2: TITAN FURY","Avalanches and pillars: stand between them"],"bangkok":["PHASE 2: THE DEEP","Whirlpools and geysers: keep moving"]}
# v0.76: every city's boss is its own monster: look, size, health, speed, signature attack, minions and music pitch.
#   sig: the second attack. meteor = five fireballs around you; line = a row of blasts from the boss straight through you;
#   stomp = everything near the boss explodes (run away from it); cross = a plus-shaped pattern centred on you.
const BOSSES := {
	"paris":{"body":"3a1010","skin":"6a8a50","glow":"ff3a1a","fire":"ff7a1f","scale":3.6,"hp":12000.0,"pace":1.0,"sig":"meteor","sig_name":"METEOR RAIN","minion":"a01818","wave":4,"pitch":1.0,"deco":"horns","model":"dragon","hover":0.55,"atk":["breath","meteor","slam","breath"],"atk2":["firewave","inferno","breath","meteor","firewave"],"anim":1.0},
	"tokyo":{"body":"2a0f4a","skin":"ff5ad0","glow":"3af0ff","fire":"ff4ae0","scale":3.9,"hp":10000.0,"pace":1.6,"sig":"line","sig_name":"VENOM STRIKE","minion":"d020c0","wave":4,"pitch":1.1,"deco":"oni","model":"serpent","hover":0.0,"atk":["line","coil","zigzag","line"],"atk2":["xline","surge","zigzag","xline","coil"],"anim":1.5},
	"newyork":{"body":"1c1c26","skin":"c9a23a","glow":"ffd23a","fire":"ffe27a","scale":4.6,"hp":15000.0,"pace":0.65,"sig":"stomp","sig_name":"ROCK STOMP","minion":"b08a1a","wave":3,"pitch":0.9,"deco":"crown","model":"golem","hover":0.0,"atk":["slam","stomp","rockfall","quake"],"atk2":["avalanche","pillars","stomp","quake","avalanche"],"anim":0.7},
	"bangkok":{"body":"0f3a3a","skin":"3ad0a0","glow":"3affc0","fire":"3ad0ff","scale":4.0,"hp":12000.0,"pace":0.75,"sig":"cross","sig_name":"RIVER CROSS","minion":"1a9a80","wave":6,"pitch":1.0,"deco":"fins","model":"kraken","hover":0.0,"atk":["cross","tentacles","wave"],"atk2":["whirl","geyser","tentacles","wave","whirl"],"anim":1.0},
}
const WIN_PAY := 100000      # every player in the fight, the first win in each city each day
const WIN_AGAIN := 10000     # later wins in the same city on the same day
const Q_CURE := 10
const Q_RESCUE := 5
const Q_BRUTE := 2
const PAYS := [[2000,200],[3000,300],[1500,150]]
const BOSS_FIRST := [25000,2500]
const BOSS_DAILY := [8000,500]

var w
var g
var o
var idx := 0                 # this world's index in worlds.list
var props: Node3D
var roam: Array = []         # [Node3D, Vector2 home (local), kind, hits left, temp]
var respawn: Array = []      # seconds until a cured roamer is replaced
var trapped: Array = []      # [Node3D, Vector2 local, saved]
var day := ""
var cured := 0
var rescued := 0
var brutes := 0
var paid := 0
var trap_mask := 0
var boss_won := false
var boss_day := ""
var hp := 100.0
var hp_ready := false     # v0.82: full health for your level the first time the world ticks
var hp_lbl: Label
var cd := 0.0
var charge := 0.0            # 0..100, the CURE BLAST meter
var blast_btn: Button
# v0.73: during a boss fight the screen is stripped down to the stick, FIRE, BLAST, the boss and your health
var simple_on := false
var hidden: Array = []
var stick_view: Control
var toast: Label
var leave_btn: Button
var clk := 0.0
var acc := 0.0
var warn_t := 0.0
var call_t := -100.0
var force_players := 0       # tests only
var arena_ok := false
var arena_l := Vector2.ZERO
var arena_r := 9.0           # how far the boss paces from the middle of its lair
var arena_near := true       # v0.79.1: Paris first looks for a big clearing beside the Eiffel Tower, then anywhere
var arena_clear := 9.0       # radius of open ground (no buildings, no trees) around the middle of the lair
var sleeper: Node3D          # the boss before it wakes: buried to the chest
var b_rise := 0.0            # seconds since it started climbing out of the ground
var b_fire: Array = []       # the wall of flames round the lair while it is awake
var b_bolt := 4.0            # seconds to the next lightning
var b_enraged := false
# v0.73.1: casting. 1 = cure bolt (one arm thrust forward), 2 = blast (both arms up, then slammed down)
var shield_t := 0.0          # v0.75 tank: seconds of shield left (damage cut by 80%)
var bubble: MeshInstance3D
const SHIELD_TIME := 7.0
const HEAL_R := 22.0
const HEAL_AMT := 60.0
# v0.79: four roles (Healer, Tank, Mage, Warlock), two spells each, a party panel, a killer move.
const SPELLS := {0:["FROST","FIREBALL"],1:["TAUNT","SHIELD UP"],2:["FULL HEAL",""],4:["CURSE","SHADOW BOLT"]}
const SPELL_CD := {0:[15.0,5.0],1:[16.0,14.0],2:[18.0,99.0],4:[12.0,5.0]}
const FROST_TIME := 3.0
const TAUNT_TIME := 8.0
const CURSE_DPS := 6.0       # x power; burns for CURSE_TIME seconds, does not stack
const CURSE_TIME := 8.0
const KILL_WARN := 3.2       # seconds between the red ring appearing and the killer move landing
const KILL_R := 9.0
const KILL_NAMES := {"paris":"INFERNO DOOM","tokyo":"VENOM DEATH","newyork":"TITAN CRUSH","bangkok":"ABYSS SLAM"}
var sp_cd := [0.0,0.0]
var spell2_btn: Button
var taunt_t := 0.0
var taunt_id := ""
var taunt_lp := Vector2.ZERO
var b_kill := 30.0
var b_kill_live := false
var b_kill_t := 0.0
var b_kill_at := Vector3.ZERO
var b_kring: Node3D
var frost_fx: MeshInstance3D
var party := {}              # other players in this fight: id -> {n,h,m,r,x,z,t,bar}
var party_acc := 0.0
var party_rows: Array = []
var dmg_acc := 0.0
var heal_acc := 0.0
var num_t := 0.4
var party_t := 0.0           # seconds of victory fireworks left
var party_next := 0.0
var party_at := Vector3.ZERO
var home_t := 0.0            # after a lost fight: seconds until everyone is sent home
var cast_kind := 0
var cast_lean_on := false    # v0.77.2: the body lean/hop of a cast is on and must be reset afterwards
var cast_t := 0.0
var cast_len := 0.0
var cast_hold := -1.0        # tests only: freeze the cast at this moment
var orb: MeshInstance3D
var b_minion := 6.0          # seconds until the boss throws out its next wave of minions
var b_kind := 0              # (v0.77: unused) which attack is coming
var b_atk := 0               # v0.77: index into this boss's attack list
var b_pat := "slam"          # v0.77: the attack that is on now
var models                   # v0.77: boss_models.gd
var b_mets: Array = []       # meteor rain: [ring, fireball, Vector3 local target]
var flash: ColorRect
var title_lbl: Label
var title_t := 0.0
var music: AudioStreamPlayer
var mus_ev: Array = []       # notes still to render: [type, first sample, samples, freq, volume]
var mus_buf := PackedFloat32Array()
var mus_i := 0
var mus_off := 0
var mus_bytes := PackedByteArray()
var mus_pack := -1
const MUS_SR := 16000
const MUS_LEN := 204800      # 8 bars at 150 bpm
# boss fight
var b_on := false
var b_hp := 0.0
var b_t := 0.0               # seconds since the boss woke
var b_ph := 0.0              # v0.78: the boss's walk phase (runs slower while frozen by a Mage)
var b_frost := 0.0
var dot_t := 0.0             # v0.78: a Warlock's poison: seconds left, damage per second and the unsent damage
var dot_dps := 0.0
var dot_acc := 0.0
var rp_node: Node3D          # v0.78: the free fighting pet of a Mage, Warlock or Hunter
var b_node: Node3D
var b_ring: MeshInstance3D
var b_light: OmniLight3D
var b_slam := 0.0
var b_slam_at := Vector3.ZERO
var b_slam_live := false
var b_roars := 0
var b_sync := 0.0
var shake := 0.0
var sky := 0.0
# HUD
var layer: CanvasLayer
var fire_btn: Button
var call_btn: Button
var hp_bg: ColorRect
var hp_fill: ColorRect
var hurt: ColorRect
var boss_bg: ColorRect
var boss_fill: ColorRect
var boss_lbl: Label
var power_lbl: Label

func _init(world) -> void:
	w = world
	g = world.g
	o = world.ob

func today() -> String:
	return Time.get_date_string_from_system()

func roll_day() -> void:
	if day != today():
		day = today()
		cured = 0
		rescued = 0
		brutes = 0
		paid = 0
		trap_mask = 0

func boss() -> Dictionary:
	return BOSSES.get(String(w.W["save"]),BOSSES["paris"])

func bhp() -> float:
	return float(boss()["hp"])

func boss_name() -> String:
	return String(BOSS_NAMES.get(String(w.W["save"]),"THE BOSS"))

func local(p: Vector3) -> Vector2:
	return Vector2(p.x-w.C.x,p.z-w.C.z)

func world(l: Vector2) -> Vector3:
	return w.C+Vector3(l.x,0,l.y)

func arena() -> Vector2:
	# The boss lair: the widest open ground in the city. No buildings and no trees inside the circle,
	# away from the portal, the safe zone and the landmark.
	if arena_ok:
		return arena_l
	arena_ok = true
	var lm: Vector2 = w.W.get("lm",Vector2.ZERO)
	var rp: Vector2 = w.RET
	var area: Rect2 = w.AREA
	var eiffel: bool = String(w.W["landmark"]) == "eiffel"
	var x0 := maxf(area.position.x+26.0,rp.x-170.0)
	var x1 := minf(area.end.x-26.0,rp.x+170.0)
	var z0 := maxf(area.position.y+26.0,rp.y-170.0)
	var z1 := minf(area.end.y-26.0,rp.y+170.0)
	for rr: float in [38.0,34.0,30.0,26.0,22.0,18.0,14.0,11.0,8.0]:
		if eiffel and arena_near and rr < 22.0:
			break   # v0.79.1: the biggest open ground first
		var best := Vector2.ZERO
		var best_score := -1e9
		var z := z0
		while z <= z1:
			var x := x0
			while x <= x1:
				var c := Vector2(x,z)
				x += 7.0
				var dp := c.distance_to(rp)
				if not area.grow(-rr*0.6).has_point(c):
					continue
				if eiffel and arena_near and c.distance_to(lm) > w.lm_radius()+rr+20.0:
					continue
				if dp < rr+14.0 or c.distance_to(lm) < w.lm_radius()+rr or c.distance_to(o.inf.post_local()) < rr+float(o.inf.SAFE_R)+4.0:
					continue
				if w.in_building(c,1.0):
					continue
				var ok := true
				for j in 40:
					var rad := rr if j < 16 else (rr*0.5 if j < 24 else (rr*0.78 if j < 32 else rr*1.18))
					var nr := 16.0 if j < 16 else 8.0
					var q := c+Vector2(cos(float(j)*TAU/nr),sin(float(j)*TAU/nr))*rad
					if w.in_building(q,1.0 if j < 32 else 0.5):
						ok = false
						break
				if not ok:
					continue
				var trees := 0
				for t: Vector2 in w.tree_pts:
					if t.distance_to(c) < rr+1.5:
						trees += 1
				if trees > 0 and rr >= 22.0:
					continue   # a big lair has no trees inside it
				var score := -float(trees)*40.0-dp*0.2
				if eiffel:
					# v0.79: Paris: the lair sits right beside the Eiffel Tower, so a screenshot shows the fight with the tower behind it
					score = -float(trees)*40.0-maxf(0.0,c.distance_to(lm)-w.lm_radius()-rr)*1.5-dp*0.02
				if score > best_score:
					best_score = score
					best = c
			z += 7.0
		if best_score > -1e8 and (best_score > (-400.0 if eiffel else -80.0) or rr <= 8.0):
			arena_l = best
			arena_clear = rr
			arena_r = clampf(rr-10.0,2.5,16.0)
			return arena_l
	if eiffel and arena_near:
		arena_near = false
		arena_ok = false
		return arena()
	arena_l = free_spot(rp+Vector2(30,0))
	arena_clear = 6.0
	arena_r = 2.5
	return arena_l

func arena_pos() -> Vector3:
	return world(arena())

func players_here() -> int:
	if force_players > 0:
		return force_players
	var n := 1
	var now := Time.get_ticks_msec()/1000.0
	for id in g.online_peers:
		var peer: Dictionary = g.online_peers[id]
		if now-float(peer.get("seen",0.0)) < 8.0 and w.in_paris(peer.get("target",Vector3.ZERO)):
			n += 1
	return n

func need() -> int:
	# v0.86: on Boss Night, tonight's boss can be fought at full power even alone.
	return 1 if (g.comeback != null and g.comeback.night_in(idx)) else BOSS_NEED

func power() -> float:
	# v0.88: a gold medal at the Police Training Range today adds 10% to your boss damage.
	var gold: float = 1.1 if (g.range_in != null and g.range_in.gold_today()) else 1.0
	return (POWER if players_here() >= need() else 1.0)*gold

# ---------- the infected that roam the city ----------
func bases() -> Array:
	var out: Array = []
	for c in w.W["clues"]:
		out.append(c)
	out.append(w.CAFE)
	out.append(w.QUAY)
	out.append(arena()+Vector2(14,10))
	return out

func open_at(s: Vector2) -> bool:
	return w.in_area(s.x,s.y,6.0) and not w.in_building(s,1.5) and s.distance_to(o.inf.post_local()) > float(o.inf.SAFE_R)+6.0

func free_spot(base: Vector2) -> Vector2:
	# Open street near `base`: never inside a building, never in the safe zone.
	var s: Vector2 = o.spot(base)
	if open_at(s):
		return s
	for k in 24:
		var a := float(k)*2.4
		s = o.spot(base+Vector2(cos(a),sin(a))*(6.0+3.0*float(k)))
		if open_at(s):
			return s
	return o.spot(w.RET+(w.RET-o.inf.post_local()).normalized()*14.0)

func add_zombie(s: Vector2, kind: String, temp := false) -> void:
	var cols := {"walker":Color("6a7d3a"),"runner":Color("7a3a3a"),"brute":Color("5a6a35"),"minion":Color(String(boss()["minion"]))}
	var zn: Node3D = o.figure(props,Vector3(s.x,0,s.y),cols[kind],Color("8fcf5a"),true)
	if kind == "minion":
		# Small, quick and weak: one shot each. They glow red so you can tell them from the infected.
		zn.scale = Vector3(0.58,0.58,0.58)
		g._fc_part(zn,g._bsph(0.2),Vector3(0,2.15,0),g._fc_glow(Color("ff3a1a")))
		for sx: float in [-1.0,1.0]:
			var horn: MeshInstance3D = g._fc_part(zn,g._bcone(0.0,0.06,0.3),Vector3(sx*0.15,1.9,0.02),g._material(Color("1a0d0d")))
			horn.rotation.z = -sx*0.5
	elif kind == "brute":
		zn.scale = Vector3(1.45,1.45,1.45)
		w.label(zn,"BRUTE",Vector3(0,2.5,0),Color("ff8a5a"),34)
	elif kind == "runner":
		zn.scale = Vector3(0.95,0.95,0.95)
	zn.rotation.y = s.x*0.7
	roam.append([zn,s,kind,3 if kind == "brute" else 1,temp])

func populate() -> void:
	if props != null:
		return
	roll_day()
	props = Node3D.new()
	props.name = "Cure"
	w.root.add_child(props)
	var rng := RandomNumberGenerator.new()
	rng.seed = 7200+idx
	var bs := bases()
	for k in ROAM:
		var a := rng.randf()*TAU
		var s := free_spot((bs[k % bs.size()] as Vector2)+Vector2(cos(a),sin(a))*rng.randf_range(8.0,22.0))
		add_zombie(s,"brute" if k % 4 == 3 else ("runner" if k % 3 == 0 else "walker"))
	# Five trapped people a day, each with two infected standing guard.
	for i in Q_RESCUE:
		if trap_mask & (1 << i):
			trapped.append([null,Vector2.ZERO,true])
			continue
		var a2 := float(i)*TAU/float(Q_RESCUE)+0.5
		var s2 := free_spot((bs[(i+2) % bs.size()] as Vector2)+Vector2(cos(a2),sin(a2))*rng.randf_range(24.0,34.0))
		var pn: Node3D = o.figure(props,Vector3(s2.x,0,s2.y),Color("e0a030"),Color("f1c9a0"),false)
		w.label(pn,"TRAPPED! HELP!",Vector3(0,2.7,0),Color("ffe08a"),40)
		g._fc_part(pn,g._bsph(0.18),Vector3(0,2.25,0),g._fc_glow(Color("ffd24f")))
		trapped.append([pn,s2,false])
		for k in 2:
			add_zombie(free_spot(s2+Vector2(-3.0+6.0*float(k),2.5)),"walker")
	build_lair()

func build_lair() -> void:
	# A ritual ground: scorched earth, glowing cracks, a ring of black spikes and the giant half buried in the middle.
	var a := arena()
	var c := Vector3(a.x,0,a.y)
	var lr := maxf(arena_clear-2.0,5.0)
	var rng := RandomNumberGenerator.new()
	rng.seed = 7300+idx
	var scorch := StandardMaterial3D.new()
	scorch.albedo_color = Color(0.05,0.03,0.03,0.82)
	scorch.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	scorch.roughness = 1.0
	g._fc_part(props,g._bcone(lr,lr,0.04),c+Vector3(0,0.06,0),scorch)
	g._fc_part(props,g._fc_torus(lr-0.35,lr),c+Vector3(0,0.12,0),g._fc_glow(Color(String(boss()["glow"]))))
	g._fc_part(props,g._fc_torus(lr*0.55,lr*0.55+0.22),c+Vector3(0,0.12,0),g._fc_glow(Color("a01a10")))
	g._fc_part(props,g._fc_torus(lr*0.22,lr*0.22+0.16),c+Vector3(0,0.12,0),g._fc_glow(Color("ff7a2a")))
	for k in 14:
		var ang := float(k)*TAU/14.0+rng.randf_range(-0.15,0.15)
		var ln := rng.randf_range(lr*0.35,lr*0.9)
		var crack: MeshInstance3D = g._fc_part(props,g._bbox(),c+Vector3(cos(ang)*ln*0.55,0.11,sin(ang)*ln*0.55),g._fc_glow(Color("ff5a1a") if k % 2 == 0 else Color("ffb03a")),Vector3(ln,0.03,rng.randf_range(0.12,0.3)))
		crack.rotation.y = -ang
	# v0.81: a runic floor, different for every city, that pulses with the fight.
	rune_m = StandardMaterial3D.new()
	rune_m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rune_m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	rune_m.albedo_color = Color(Color(String(boss()["glow"])).lightened(0.2),0.7)
	var city := String(w.W["save"])
	if city == "paris":
		for k in 8:
			var ra := float(k)*TAU/8.0
			var rb: MeshInstance3D = g._fc_part(props,g._bbox(),c+Vector3(cos(ra)*lr*0.38,0.13,sin(ra)*lr*0.38),rune_m,Vector3(lr*0.76,0.02,0.16))
			rb.rotation.y = -ra
	elif city == "tokyo":
		for k in range(-3,4):
			var off := float(k)*lr*0.2
			g._fc_part(props,g._bbox(),c+Vector3(off,0.13,0),rune_m,Vector3(0.12,0.02,lr*1.5*(1.0-absf(float(k))*0.1)))
			g._fc_part(props,g._bbox(),c+Vector3(0,0.13,off),rune_m,Vector3(lr*1.5*(1.0-absf(float(k))*0.1),0.02,0.12))
	elif city == "newyork":
		for k in 12:
			var rn := float(k)*TAU/12.0
			var rb2: MeshInstance3D = g._fc_part(props,g._bbox(),c+Vector3(cos(rn)*lr*0.7,0.13,sin(rn)*lr*0.7),rune_m,Vector3(lr*0.18,0.02,0.5))
			rb2.rotation.y = -rn
		g._fc_part(props,g._fc_torus(lr*0.8-0.2,lr*0.8),c+Vector3(0,0.13,0),rune_m)
	else:
		for k in 4:
			var rr3 := lr*(0.3+0.17*float(k))
			g._fc_part(props,g._fc_torus(rr3-0.14,rr3),c+Vector3(0,0.13,0),rune_m)
	# v0.78: a themed landscape: tall trees (Blender models) and rocks round the ring, a tinted outer ground.
	var outer := StandardMaterial3D.new()
	outer.albedo_color = Color(Color(String(boss()["body"])).darkened(0.3),0.5)
	outer.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	outer.roughness = 1.0
	g._fc_part(props,g._bcone(lr+8.0,lr+8.0,0.03),c+Vector3(0,0.04,0),outer)
	if models == null:
		models = BossModels.new(g)
	var tk: String = {"dragon":"ember","serpent":"sakura","golem":"crystal","kraken":"mangrove"}.get(String(boss()["model"]),"ember")
	var treed := 0
	for k in 14:
		var ang3 := float(k)*TAU/14.0+rng.randf_range(-0.12,0.12)
		var rr := lr+rng.randf_range(1.5,5.5)
		var tn: Node3D = models.glb(props,"lair_tree_"+tk,c+Vector3(cos(ang3)*rr,0,sin(ang3)*rr),Vector3.ONE*rng.randf_range(0.85,1.35),Vector3(0,rng.randf_range(0.0,TAU),0))
		if tn != null:
			treed += 1
	for k in 12:
		var ang4 := float(k)*TAU/12.0+rng.randf_range(-0.2,0.2)
		var rr2 := (lr+rng.randf_range(-0.5,5.0)) if k % 3 != 0 else lr*rng.randf_range(0.45,0.75)
		models.glb(props,"lair_rock",c+Vector3(cos(ang4)*rr2,0,sin(ang4)*rr2),Vector3.ONE*(rng.randf_range(0.7,1.6) if k % 3 != 0 else 0.45),Vector3(0,rng.randf_range(0.0,TAU),0))
	var black: StandardMaterial3D = g._material(Color("120c0e"))
	for k in (10 if treed == 0 else 0):
		var ang2 := float(k)*TAU/10.0+0.2
		var out := Vector3(cos(ang2),0,sin(ang2))
		var h := rng.randf_range(5.0,8.5)
		var spike: MeshInstance3D = g._fc_part(props,g._bcone(0.04,0.9,h),c+out*lr+Vector3(0,h*0.45,0),black)
		spike.rotation = Vector3(out.z*0.32,0,-out.x*0.32)
		g._fc_part(props,g._bcone(0.02,0.4,h*0.5),c+out*(lr+1.3)+Vector3(0,h*0.22,0),black).rotation = Vector3(out.z*-0.25,0,out.x*0.25)
		g._fc_part(props,g._bsph(0.3),c+out*(lr-h*0.14)+Vector3(0,h*0.9,0),g._fc_glow(Color(String(boss()["glow"]))))
	var embers := CPUParticles3D.new()
	embers.position = c+Vector3(0,0.3,0)
	embers.amount = 22
	embers.lifetime = 4.0
	embers.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	embers.emission_box_extents = Vector3(lr*0.7,0.1,lr*0.7)
	embers.direction = Vector3(0,1,0)
	embers.spread = 20.0
	embers.gravity = Vector3(0,0.4,0)
	embers.initial_velocity_min = 0.8
	embers.initial_velocity_max = 2.2
	var em := SphereMesh.new()
	em.radius = 0.07
	em.height = 0.14
	em.radial_segments = 4
	em.rings = 2
	em.material = g._fc_glow(Color("ff8a2a"))
	embers.mesh = em
	embers.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	props.add_child(embers)
	var lb1: Label3D = w.label(props,"BOSS LAIR",c+Vector3(0,11.0,0),Color("ff6a4a"),72)
	lb1.visibility_range_end = 300.0
	w.label(props,"%s sleeps here  ·  wake it with %d players" % [boss_name(),BOSS_NEED],c+Vector3(0,9.4,0),Color("ffd0c0"),38).visibility_range_end = 160.0
	make_sleeper()
	music_begin()

func make_sleeper() -> void:
	# The giant, buried to the chest, waiting.
	if props == null or not is_instance_valid(props) or b_on or is_instance_valid(sleeper):
		return
	var a := arena()
	var bd := boss()
	var bs: float = bd["scale"]
	sleeper = creature(String(bd["model"]),Vector3(a.x,-float(BossModels.SINK[String(bd["model"])])*bs,a.y))
	sleeper.scale = Vector3(bs,bs,bs)
	sleeper.rotation.y = atan2(w.RET.x-a.x,w.RET.y-a.y)

func creature(kind: String, pos: Vector3) -> Node3D:
	# v0.77: the boss's own shape (boss_models.gd).
	if models == null:
		models = BossModels.new(g)
	var n: Node3D = models.build(kind)
	n.position = pos
	props.add_child(n)
	return n

func boss_dress(n: Node3D) -> void:
	# Burning eyes and a glowing chest for all of them; the rest is each boss's own.
	var bd := boss()
	var glow := Color(String(bd["glow"]))
	var dark: StandardMaterial3D = g._material(Color("15101a"))
	for sx: float in [-1.0,1.0]:
		g._fc_part(n,g._bsph(0.045),Vector3(sx*0.075,1.66,0.17),g._fc_glow(glow))
	g._fc_part(n,g._bsph(0.16),Vector3(0,1.25,0.12),g._fc_glow(glow))
	match String(bd["deco"]):
		"horns":
			# The Iron Ghoul: short black horns.
			for sx: float in [-1.0,1.0]:
				var horn: MeshInstance3D = g._fc_part(n,g._bcone(0.0,0.07,0.42),Vector3(sx*0.16,1.92,0.02),dark)
				horn.rotation.z = -sx*0.5
		"oni":
			# The Neon Oni: long swept horns, a neon collar and glowing bands on the arms.
			for sx: float in [-1.0,1.0]:
				var h2: MeshInstance3D = g._fc_part(n,g._bcone(0.0,0.06,0.75),Vector3(sx*0.2,2.02,0.0),g._fc_glow(Color("ff4ae0")))
				h2.rotation.z = -sx*0.75
				g._fc_part(n,g._fc_torus(0.09,0.12),Vector3(sx*0.3,1.15,0.0),g._fc_glow(glow)).rotation.z = PI*0.5
			g._fc_part(n,g._fc_torus(0.2,0.25),Vector3(0,1.5,0),g._fc_glow(glow))
			g._fc_part(n,g._fc_torus(0.26,0.3),Vector3(0,0.95,0),g._fc_glow(Color("ff4ae0")))
		"crown":
			# The Times Titan: a golden crown and heavy golden shoulders.
			for k in 7:
				var ca := float(k)*TAU/7.0
				g._fc_part(n,g._bcone(0.0,0.045,0.26),Vector3(cos(ca)*0.14,1.95,sin(ca)*0.14),g._fc_glow(glow))
			g._fc_part(n,g._fc_torus(0.13,0.17),Vector3(0,1.82,0),g._fc_glow(glow))
			for sx: float in [-1.0,1.0]:
				g._fc_part(n,g._bsph(0.17),Vector3(sx*0.3,1.46,0),g._material(Color("c9a23a")))
		"fins":
			# The River Giant: a crest of fins down its back and two tusks.
			for k in 4:
				var fin: MeshInstance3D = g._fc_part(n,g._bcone(0.0,0.1,0.34),Vector3(0,1.85-0.24*float(k),-0.12-0.03*float(k)),g._fc_glow(glow))
				fin.rotation.x = -0.6
			for sx: float in [-1.0,1.0]:
				var tusk: MeshInstance3D = g._fc_part(n,g._bcone(0.0,0.035,0.24),Vector3(sx*0.07,1.6,0.18),g._material(Color("f2ead0")))
				tusk.rotation.x = 0.5

func simple(on: bool) -> void:
	if on == simple_on:
		return
	simple_on = on
	if on:
		hidden.clear()
		for c in g.get_children():
			if (c is CanvasLayer or c is Control) and c != layer and c.visible:
				c.visible = false
				hidden.append(c)
	else:
		for c in hidden:
			if is_instance_valid(c):
				c.visible = true
		hidden.clear()
		g._refresh_hud()

func despawn() -> void:
	simple(false)
	if b_on:
		boss_end(false,true)
	if props != null and is_instance_valid(props):
		props.queue_free()
	props = null
	roam.clear()
	respawn.clear()
	trapped.clear()
	if layer != null and is_instance_valid(layer):
		g.touch_buttons.erase(fire_btn)
		g.touch_buttons.erase(blast_btn)
		g.touch_buttons.erase(leave_btn)
		g.touch_buttons.erase(call_btn)
		layer.queue_free()
	layer = null
	flash = null
	title_lbl = null
	title_t = 0.0
	music_stop()
	sleeper = null
	b_fire.clear()
	hp = mhp()
	set_sky(0.0)

func targets() -> Array:
	return o.zomb if o.active else roam

# ---------- the cure gun ----------
func fire() -> void:
	if g.player == null or g.paused or cd > 0.0 or not w.in_paris(g.player.position) or w.busy():
		return
	cd = GUN_CD
	var p: Vector3 = g.player.position
	var lp := local(p)
	var list := targets()
	cast(1)
	var best := -1
	var bd := GUN_RANGE
	for i in list.size():
		var zn: Node3D = list[i][0]
		if not is_instance_valid(zn):
			continue
		var d := Vector2(zn.position.x,zn.position.z).distance_to(lp)
		if d < bd:
			bd = d
			best = i
	var from := p+Vector3(0,0.6,0)
	# Turn to face what you shoot, and send the bolt from the casting hand.
	var aim := Vector3.ZERO
	if best >= 0:
		aim = w.C+(list[best][0] as Node3D).position-p
	elif b_on and is_instance_valid(b_node) and local(w.C+b_node.position).distance_to(lp) < BOSS_RANGE:
		aim = w.C+b_node.position-p
	aim.y = 0.0
	if aim.length() > 0.2:
		g.player.rotation.y = atan2(-aim.x,-aim.z)
		from = p+Vector3(0,0.45,0)+aim.normalized()*0.75
	if best >= 0:
		var zn2: Node3D = list[best][0]
		beam(from,w.C+zn2.position+Vector3(0,1.2*zn2.scale.y,0))
		hit_zombie(list,best)
		add_charge(CHARGE_HIT)
	elif b_on and is_instance_valid(b_node) and local(w.C+b_node.position).distance_to(lp) < BOSS_RANGE:
		beam(from,w.C+b_node.position+Vector3(0,4.0,0))
		hit_boss(SHOT*power()*dmg_mult(),true)
		role_hit(SHOT*power())
		add_charge(CHARGE_HIT)
	else:
		var fwd: Vector3 = -g.camera.global_transform.basis.z
		fwd.y = 0.0
		beam(from,from+fwd.normalized()*GUN_RANGE)
	zap()

func role() -> int:
	# v0.79: only Mage 0, Tank 1, Healer 2 and Warlock 4 are left (old saves: DPS 3 -> Mage, Hunter 5 -> Warlock).
	var rr: int = int(g.paris.role) if g.paris != null else 0
	return {3:0,5:4}.get(rr,rr)

# v0.78 roles: 0 MAGE (frost, pet), 1 TANK, 2 HEALER, 3 DPS (double damage), 4 WARLOCK (poison, pet), 5 HUNTER (strong pet).
const PET_ROLES := [0,4]

# v0.82: health and damage grow with your level. Level 1: 100 HP, x1.00. Level 40: 412 HP, x1.78.
const HP_BASE := 100.0
const HP_PER_LEVEL := 8.0
const DMG_PER_LEVEL := 0.02
const HEAL_PART := 0.3       # a Healer's normal heal restores this share of your full health

func lvl() -> int:
	return int(g.hp_level_test) if int(g.hp_level_test) > 0 else maxi(1,int(g._level()))

func dmg_mult() -> float:
	return 1.0+DMG_PER_LEVEL*float(lvl()-1)

func mhp() -> float:
	# The tank's health doubles when a boss fight starts.
	var base := HP_BASE+HP_PER_LEVEL*float(lvl()-1)
	return base*2.0 if role() == 1 and b_on else base

func add_charge(v: float) -> void:
	charge = minf(100.0,charge+v)   # (v0.79: no blast meter any more; spells use cooldowns)

func blast() -> void:
	spell(1)

func spell_target() -> Array:
	# [world position of what the spell hits, is it the boss]
	var p: Vector3 = g.player.position
	var lp := local(p)
	if b_on and is_instance_valid(b_node) and local(w.C+b_node.position).distance_to(lp) < BOSS_RANGE:
		return [w.C+b_node.position,true]
	var list := targets()
	var best := -1
	var bd := GUN_RANGE
	for i in list.size():
		var zn: Node3D = list[i][0]
		if is_instance_valid(zn):
			var d := Vector2(zn.position.x,zn.position.z).distance_to(lp)
			if d < bd:
				bd = d
				best = i
	if best >= 0:
		return [w.C+(list[best][0] as Node3D).position,false]
	return [p+Vector3(0,0,0),false]

func cure_around(at: Vector3, r: float) -> int:
	var list := targets()
	var lp := local(at)
	var n := 0
	for i in range(list.size()-1,-1,-1):
		var zn: Node3D = list[i][0]
		if is_instance_valid(zn) and Vector2(zn.position.x,zn.position.z).distance_to(lp) < r:
			cure(list,i)
			n += 1
	return n

func spell(n: int) -> void:
	# The two spells of your role (buttons under FIRE; keys G and H).
	if g.player == null or g.paused or not w.in_paris(g.player.position) or w.busy():
		return
	var rl := role()
	var names: Array = SPELLS[rl]
	if n < 1 or n > 2 or String(names[n-1]) == "":
		return
	var sname := String(names[n-1])
	if float(sp_cd[n-1]) > 0.0:
		if not w.dry:
			g._show_toast("%s is recharging: %d s" % [sname,int(ceil(float(sp_cd[n-1])))])
		return
	var p: Vector3 = g.player.position
	var lp := local(p)
	var key := rl*10+n
	var tg := spell_target()
	var tpos: Vector3 = tg[0]
	var on_boss: bool = tg[1]
	if (key == 1 or key == 11 or key == 41) and not b_on:
		if not w.dry:
			g._show_toast("%s needs a boss fight." % sname)
		return
	sp_cd[n-1] = float((SPELL_CD[rl] as Array)[n-1])
	cast(2)
	sfx_cast(key)
	match key:
		1:
			# FROST: the boss freezes solid for three seconds (no moving, no attacks) for the whole party.
			freeze_boss()
			send({"a":"frost"})
			blast_fx(p+Vector3(0,-0.7,0),8.0)
			if not w.dry:
				g._show_toast("FROST! %s is frozen for %d seconds." % [boss_name(),int(FROST_TIME)])
		2, 42:
			var mult := 0.6 if key == 2 else 0.5
			var nc := cure_around(tpos,BLAST_R*0.6)
			if on_boss:
				beam(p+Vector3(0,0.6,0),tpos+Vector3(0,4.0,0))
				blast_fx(tpos+Vector3(0,0.2,0),9.0)
				hit_boss(BLAST*mult*power()*dmg_mult(),true)
			else:
				blast_fx(tpos+Vector3(0,0.2,0),7.0)
			shake = maxf(shake,0.5)
			thud()
			if not w.dry:
				g._show_toast("%s!%s%s" % [sname," -%d on %s." % [int(BLAST*mult*power()),boss_name()] if on_boss else ""," %d cured." % nc if nc > 0 else ""])
		11:
			taunt_t = TAUNT_TIME
			taunt_id = ""
			send({"a":"taunt","x":snappedf(lp.x,0.1),"z":snappedf(lp.y,0.1)})
			blast_fx(p+Vector3(0,-0.7,0),6.0)
			shake = maxf(shake,0.4)
			if not w.dry:
				g._show_toast("TAUNT! %s attacks you for %d seconds. Hold the line!" % [boss_name(),int(TAUNT_TIME)])
		12:
			shield_t = SHIELD_TIME
			send({"a":"shield","x":snappedf(lp.x,0.1),"z":snappedf(lp.y,0.1)})
			var nc2 := cure_around(p,BLAST_R*0.5)
			blast_fx(p+Vector3(0,-0.7,0),10.0)
			shake = maxf(shake,0.5)
			thud()
			if not w.dry:
				g._show_toast("SHIELD UP! %d seconds of shield for you and players nearby.%s" % [int(SHIELD_TIME)," %d cured." % nc2 if nc2 > 0 else ""])
		21:
			heal_me(mhp()-hp)
			send({"a":"heal","f":1,"x":snappedf(lp.x,0.1),"z":snappedf(lp.y,0.1)})
			var nc3 := cure_around(p,BLAST_R*0.6)
			heal_fx(p)
			if not w.dry:
				g._show_toast("FULL HEAL! You and every player within %d m are back to full health.%s" % [int(HEAL_R)," %d cured." % nc3 if nc3 > 0 else ""])
		41:
			dot_dps = CURSE_DPS*power()*dmg_mult()
			dot_t = CURSE_TIME
			blast_fx(p+Vector3(0,-0.7,0),5.0)
			if on_boss:
				beam(p+Vector3(0,0.6,0),tpos+Vector3(0,4.0,0))
			if not w.dry:
				g._show_toast("CURSE! %s burns for %d seconds." % [boss_name(),int(CURSE_TIME)])

func freeze_boss() -> void:
	b_frost = FROST_TIME
	if not w.dry and is_instance_valid(b_node):
		show_title("FROZEN!","",Color("8fe8ff"),1.4)

func heal_me(amount: float) -> void:
	# Health you receive: the hp, a green flash and a green number.
	if amount <= 0.0:
		return
	hp = minf(mhp(),hp+amount)
	heal_acc += amount
	if amount >= 5.0 and not w.dry and b_on and b_t-last_thump > 0.2:
		sfx_heal()
	if flash != null and not w.dry:
		flash.color = Color(0.35,1.0,0.55,0.3)

func float_num(parent: Node3D, text: String, at: Vector3, col: Color, size := 44) -> void:
	if w.dry or parent == null or not is_instance_valid(parent):
		return
	var lb: Label3D = w.label(parent,text,at,col,size)
	lb.no_depth_test = true
	lb.visibility_range_end = 500.0
	var tl: Tween = lb.create_tween()
	tl.tween_property(lb,"position",at+Vector3(0,2.2,0),0.9)
	tl.parallel().tween_property(lb,"modulate:a",0.0,0.9).set_delay(0.4)
	tl.tween_callback(lb.queue_free)

func flush_nums() -> void:
	# Damage and healing you took since the last flush, floating over your head.
	if g.player == null or props == null:
		return
	var at: Vector3 = g.player.position-w.C+Vector3(randf_range(-0.4,0.4),2.7,randf_range(-0.4,0.4))
	if dmg_acc >= 1.0:
		float_num(props,"-%d" % int(dmg_acc),at,Color("ff4a3a"),54)
	if heal_acc >= 1.0:
		float_num(props,"+%d" % int(heal_acc),at+Vector3(0,0.9,0),Color("6dff8e"),54)
	dmg_acc = 0.0
	heal_acc = 0.0

func aim_p(p: Vector3) -> Vector3:
	# While a Tank's TAUNT is on, the boss aims at the Tank.
	if taunt_t > 0.0 and taunt_id != "":
		return Vector3(w.C.x+taunt_lp.x,p.y,w.C.z+taunt_lp.y)
	return p

func kill_hit() -> void:
	# The killer move lands: half of your full health, 80 % less with a shield up.
	damage(mhp()*0.5,true)

func cast(kind: int) -> void:
	cast_kind = kind
	cast_t = 0.0
	cast_len = 0.6 if kind == 1 else (4.5 if kind == 3 else 1.3)

func cast_pose(person: Dictionary, delta: float) -> void:
	# Laid over the walk every frame: the arms cast the spell, a ball of light sits in the hands.
	if cast_kind == 0 or person.is_empty() or not person.has("limbs"):
		if orb != null and is_instance_valid(orb):
			orb.visible = false
		_cast_body(person,0.0,0.0,0.0)
		return
	cast_t += delta
	var u := (cast_hold if cast_hold >= 0.0 else cast_t)/cast_len
	if u >= 1.0:
		cast_kind = 0
		if orb != null and is_instance_valid(orb):
			orb.visible = false
		_cast_body(person,0.0,0.0,0.0)
		return
	var limbs: Dictionary = person["limbs"]
	var al: Node3D = limbs.get("ArmL")
	var ar: Node3D = limbs.get("ArmR")
	var fl: Node3D = limbs.get("ForeArmL")
	var fr: Node3D = limbs.get("ForeArmR")
	var hd: Node3D = limbs.get("Head")
	if orb == null or not is_instance_valid(orb):
		orb = g._fc_part(g.player,g._bsph(0.22),Vector3.ZERO,g._fc_glow(Color("7dffe8")))
		orb.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	orb.visible = true
	# Which way is "forward" for this body's arms? (People models face one way, the player's the other.)
	var fs := 1.0
	if ar != null and ar.get_parent() is Node3D:
		var fwd: Vector3 = -g.player.global_transform.basis.z
		fs = 1.0 if (ar.get_parent() as Node3D).global_transform.basis.z.dot(fwd) > 0.0 else -1.0
	if cast_kind == 3:
		# Victory cheer: both arms up, pumping.
		orb.visible = false
		var wgt := clampf(minf(u/0.08,(1.0-u)/0.15),0.0,1.0)
		var pump := sin(cast_t*9.0)*0.35
		for arm: Node3D in [al,ar]:
			if arm != null:
				var sd := signf(arm.position.x) if absf(arm.position.x) > 0.001 else 1.0
				arm.rotation.x = lerpf(arm.rotation.x,(-2.75+pump*sd)*fs,wgt)
				arm.rotation.z = lerpf(arm.rotation.z,sd*0.3,wgt)
		for fa2: Node3D in [fl,fr]:
			if fa2 != null:
				fa2.rotation.x = lerpf(fa2.rotation.x,-0.2*fs,wgt)
		if hd != null:
			hd.rotation.x = lerpf(hd.rotation.x,-0.3*fs,wgt)
		_cast_body(person,-0.12*wgt,absf(sin(cast_t*7.0))*0.28*wgt,fs)
	elif cast_kind == 1:
		# Cure bolt: the right arm punches straight out, the left hand steadies it, then both relax.
		var k := clampf(minf(u/0.18,(1.0-u)/0.4),0.0,1.0)
		if ar != null:
			ar.rotation.x = lerpf(ar.rotation.x,-1.5*fs,k)
			ar.rotation.z = lerpf(ar.rotation.z,0.0,k)
		if fr != null:
			fr.rotation.x = lerpf(fr.rotation.x,-0.05*fs,k)
		if al != null:
			al.rotation.x = lerpf(al.rotation.x,-1.05*fs,k)
		if fl != null:
			fl.rotation.x = lerpf(fl.rotation.x,-0.75*fs,k)
		orb.position = Vector3(0.0,0.42,-0.7-0.2*k)
		var s1 := 0.6+0.9*k
		orb.scale = Vector3(s1,s1,s1)
		# the whole body throws itself into the shot: a lunge forward, a little hop
		_cast_body(person,0.32*k,0.12*sin(clampf(u/0.5,0.0,1.0)*PI),fs)
	else:
		# Blast: both arms sweep up over the head while the light grows, then slam down to the ground.
		var up := clampf(u/0.3,0.0,1.0)
		var down := clampf((u-0.5)/0.2,0.0,1.0)
		var out := clampf((1.0-u)/0.2,0.0,1.0)
		var ax := lerpf(-3.0,-0.9,down)*fs
		for arm: Node3D in [al,ar]:
			if arm != null:
				var side := signf(arm.position.x) if absf(arm.position.x) > 0.001 else 1.0
				arm.rotation.x = lerpf(arm.rotation.x,ax,up*out)
				arm.rotation.z = lerpf(arm.rotation.z,side*lerpf(0.45,0.1,down),up*out)
		for fa: Node3D in [fl,fr]:
			if fa != null:
				fa.rotation.x = lerpf(fa.rotation.x,lerpf(-0.35,0.0,down)*fs,up*out)
		if hd != null:
			hd.rotation.x = lerpf(hd.rotation.x,lerpf(-0.45,0.3,down)*fs,up*out)
		orb.position = Vector3(0,lerpf(1.55,-0.6,down),lerpf(-0.1,-0.9,down))
		var s2 := lerpf(0.6,2.2,up)*lerpf(1.0,0.4,down)
		orb.scale = Vector3(s2,s2,s2)
		# crouch, leap up with the arms, then slam down leaning into it
		var crouch := -0.18*clampf(u/0.12,0.0,1.0)*clampf((0.3-u)/0.18,0.0,1.0)
		var leap := 0.55*sin(clampf((u-0.12)/0.5,0.0,1.0)*PI)
		var lean_b := lerpf(-0.22*clampf(u/0.3,0.0,1.0),0.5,down)*out
		_cast_body(person,lean_b,crouch+leap,fs)

func _cast_body(person: Dictionary, lean: float, hop: float, fs: float) -> void:
	# v0.77.2: whole-body motion for a cast: lean (+ = forward) and hop (metres up). Reset when the cast ends.
	if person.is_empty() or not person.has("root"):
		return
	var rn := person["root"] as Node3D
	if rn == null:
		return
	if lean == 0.0 and hop == 0.0:
		if cast_lean_on:
			rn.rotation.x = 0.0
			cast_lean_on = false
		return
	rn.rotation.x = lean*fs
	rn.position.y += hop
	cast_lean_on = true

func heal_fx(at: Vector3) -> void:
	if w.dry:
		return
	var ring := MeshInstance3D.new()
	ring.mesh = g._fc_torus(0.8,1.0)
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_color = Color(0.5,1.0,0.6,0.9)
	ring.material_override = m
	g.add_child(ring)
	ring.global_position = at+Vector3(0,-0.7,0)
	var col: MeshInstance3D = g._fc_part(g,g._bcone(1.2,1.2,6.0),Vector3.ZERO,m)
	col.global_position = at+Vector3(0,2.0,0)
	var tw: Tween = g.create_tween()
	tw.tween_property(ring,"scale",Vector3(HEAL_R,1.0,HEAL_R),0.7).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(col,"position:y",col.position.y+5.0,0.7)
	tw.parallel().tween_property(m,"albedo_color:a",0.0,0.7)
	tw.tween_callback(ring.queue_free)
	tw.tween_callback(col.queue_free)
	g._play_coin()

func blast_fx(at: Vector3, radius: float) -> void:
	if w.dry:
		return
	var ring := MeshInstance3D.new()
	ring.mesh = g._fc_torus(0.8,1.0)
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_color = Color(0.45,1.0,0.9,0.9)
	ring.material_override = m
	ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	g.add_child(ring)
	ring.global_position = at
	var col: MeshInstance3D = g._fc_part(g,g._bcone(0.6,1.4,14.0),Vector3.ZERO,m)
	col.global_position = at+Vector3(0,7.0,0)
	var tw: Tween = g.create_tween()
	tw.tween_property(ring,"scale",Vector3(radius,1.0,radius),0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(col,"scale",Vector3(0.05,1.0,0.05),0.45)
	tw.parallel().tween_property(m,"albedo_color:a",0.0,0.45)
	tw.tween_callback(ring.queue_free)
	tw.tween_callback(col.queue_free)

func hit_zombie(list: Array, i: int) -> void:
	var z: Array = list[i]
	var left := (int(z[3]) if z.size() > 3 else 1)-1
	if left > 0:
		z[3] = left
		var zn: Node3D = z[0]
		var tw: Tween = zn.create_tween()
		tw.tween_property(zn,"scale",zn.scale*0.9,0.08)
		tw.tween_property(zn,"scale",zn.scale,0.12)
		return
	cure(list,i)

func cure(list: Array, i: int) -> void:
	var z: Array = list[i]
	var zn: Node3D = z[0]
	var kind := String(z[2]) if z.size() > 2 else "walker"
	var temp := bool(z[4]) if z.size() > 4 else false
	var at := zn.position
	var parent: Node3D = zn.get_parent()
	zn.queue_free()
	list.remove_at(i)
	if list == roam and not temp:
		respawn.append(22.0)
	if kind == "minion":
		# Minions are not people: they burst into sparks, and charge your blast.
		add_charge(CHARGE_CURE)
		g.cash += 10
		if not w.dry:
			g._quick_fx(w.C+at+Vector3(0,0.3,0))
		return
	# The person they were: stands up, waves, and walks off.
	var shirts := [Color("3b7fd1"),Color("d1643b"),Color("48a868"),Color("b05ac8"),Color("d8b03a")]
	var pn: Node3D = o.figure(parent,at,shirts[(cured+idx) % shirts.size()],Color("f1c9a0"),false)
	w.label(pn,"CURED! Thank you!",Vector3(0,2.7,0),Color("9dffb0"),38)
	g._fc_part(pn,g._fc_torus(0.9,1.05),Vector3(0,0.1,0),g._fc_glow(Color("5dffa0")))
	var tw: Tween = pn.create_tween()
	tw.tween_interval(4.0)
	tw.tween_property(pn,"scale",Vector3(0.01,0.01,0.01),0.5)
	tw.tween_callback(pn.queue_free)
	roll_day()
	cured += 1
	add_charge(CHARGE_CURE)
	g.cash += 40
	if kind == "brute":
		brutes += 1
	if g.daily != null:
		g.daily.bump("cure")
	if not w.dry:
		g._quick_fx(w.C+at+Vector3(0,0.6,0))
	check_quests()

func check_quests() -> void:
	var vals := [cured >= Q_CURE,rescued >= Q_RESCUE,brutes >= Q_BRUTE]
	var names := ["CURED %d INFECTED" % Q_CURE,"RESCUED %d TRAPPED PEOPLE" % Q_RESCUE,"CURED %d BRUTES" % Q_BRUTE]
	for k in 3:
		if bool(vals[k]) and (paid & (1 << k)) == 0:
			paid |= 1 << k
			w.pay(int(PAYS[k][0]),int(PAYS[k][1]),names[k])
			if not w.dry:
				g._save_progress()

func beam(a: Vector3, b: Vector3) -> void:
	if w.dry or w.root == null:
		return
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.07
	cm.bottom_radius = 0.07
	cm.height = maxf(0.2,a.distance_to(b))
	cm.radial_segments = 6
	mi.mesh = cm
	mi.material_override = g._fc_glow(Color("5dffe0"))
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	g.add_child(mi)
	mi.global_position = (a+b)*0.5
	var dir := (b-a).normalized()
	if absf(dir.dot(Vector3.UP)) < 0.99:
		mi.global_transform.basis = Basis.looking_at(dir,Vector3.UP)*Basis(Vector3.RIGHT,PI*0.5)
	var puff: MeshInstance3D = g._fc_part(g,g._bsph(0.5),Vector3.ZERO,g._fc_glow(Color("b0fff0")))
	puff.global_position = b
	var tw: Tween = g.create_tween()
	tw.tween_property(mi,"scale",Vector3(0.1,1.0,0.1),0.14)
	tw.parallel().tween_property(puff,"scale",Vector3(2.2,2.2,2.2),0.14)
	tw.tween_callback(mi.queue_free)
	tw.tween_callback(puff.queue_free)

func tone(length: float, fn: Callable, db := -9.0) -> void:
	if w.dry or "--smoke-test" in OS.get_cmdline_user_args():
		return
	var gen := AudioStreamGenerator.new()
	gen.mix_rate = 22050.0
	gen.buffer_length = length+0.1
	var sp := AudioStreamPlayer.new()
	sp.stream = gen
	sp.volume_db = db
	g.add_child(sp)
	sp.play()
	var pb := sp.get_stream_playback() as AudioStreamGeneratorPlayback
	if pb == null:
		sp.queue_free()
		return
	var n := int(gen.mix_rate*length)
	for i in n:
		var v: float = fn.call(float(i)/gen.mix_rate)
		pb.push_frame(Vector2(v,v))
	g.get_tree().create_timer(length+0.3).timeout.connect(sp.queue_free)

var last_thump := -9.0
var rune_m: StandardMaterial3D = null
var haz: Array = []          # [node, warn_t, live_t, local pos]
var haz_t := 5.0
var haz_force := false       # tests only: run hazards in dry mode

func sfx_cast(key: int) -> void:
	# v0.81: every spell has its own sound.
	match key:
		1, 11, 41:
			tone(0.5,func(t: float) -> float: return sin(TAU*(2200.0-1800.0*t)*t)*0.22*exp(-t*4.0)+sin(TAU*3300.0*t)*0.08*exp(-t*9.0))
		2, 42:
			tone(0.45,func(t: float) -> float: return (sin(TAU*(220.0-300.0*t)*t)*0.4+sin(TAU*95.0*t)*0.3)*exp(-t*6.0),-5.0)
		12, 21, 22:
			tone(0.5,func(t: float) -> float: return sin(TAU*(300.0+500.0*t)*t)*0.25*exp(-t*3.5)+sin(TAU*(450.0+750.0*t)*t)*0.12*exp(-t*3.5))
		_:
			tone(0.4,func(t: float) -> float: return signf(sin(TAU*(140.0+90.0*sin(t*30.0))*t))*0.2*exp(-t*5.0))

func sfx_hit() -> void:
	tone(0.14,func(t: float) -> float: return sin(TAU*(130.0-300.0*t)*t)*0.45*exp(-t*22.0),-6.0)

func sfx_heal() -> void:
	tone(0.35,func(t: float) -> float: return (sin(TAU*660.0*t)+sin(TAU*990.0*t)*0.6)*0.14*exp(-t*6.0)*minf(t*40.0,1.0))

func sfx_siren() -> void:
	tone(KILL_WARN,func(t: float) -> float:
		var f := 300.0+(150.0+t*110.0)*sin(t*(7.0+t*5.0))
		return signf(sin(TAU*f*t))*0.16*minf(t*6.0,1.0),-8.0)

func sfx_sting() -> void:
	tone(1.1,func(t: float) -> float:
		return (sin(TAU*(180.0-80.0*t)*t)*0.5+signf(sin(TAU*70.0*t))*0.3+sin(TAU*(900.0-700.0*t)*t)*0.15)*exp(-t*3.0),-3.0)

func zap() -> void:
	tone(0.16,func(t: float) -> float: return sin(TAU*(1500.0-5200.0*t)*t)*0.28*exp(-t*14.0))

func roar() -> void:
	tone(1.3,func(t: float) -> float:
		var f := 62.0+30.0*sin(t*9.0)-18.0*t
		return (signf(sin(TAU*f*t))*0.5+sin(TAU*f*0.5*t)*0.5+sin(TAU*f*2.02*t)*0.25)*0.5*minf(t*8.0,1.0)*exp(-maxf(t-0.5,0.0)*3.0),-3.0)

func thunder() -> void:
	tone(1.1,func(t: float) -> float:
		return (randf()*2.0-1.0)*0.55*exp(-t*3.2)*(0.6+0.4*sin(TAU*38.0*t))+sin(TAU*(70.0-30.0*t)*t)*0.4*exp(-t*5.0),-4.0)

func show_title(big: String, small: String, col := Color("ff5a3a"), hold := 3.2) -> void:
	if title_lbl == null or not is_instance_valid(title_lbl) or w.dry:
		return
	title_lbl.text = "%s\n%s" % [big,small]
	title_lbl.add_theme_color_override("font_color",col)
	title_t = hold

# ---------- v0.76: victory ----------
func level_up_now() -> int:
	# Straight to the next level (0 when already at the top).
	if g.legacy_rules:
		return 0
	var table: Array = g._level_table()
	var lv: int = g._level()
	if lv >= table.size():
		return 0
	g.bonus_xp += maxi(int(table[lv])-int(g._xp()),0)
	return lv+1

func victory() -> void:
	roll_day()
	if g.daily != null:
		g.daily.bump("boss")
	var first_today := boss_day != today()
	boss_won = true
	boss_day = today()
	var amount := WIN_PAY if first_today else WIN_AGAIN
	var night: bool = g.comeback != null and g.comeback.night_in(idx)
	if night:
		amount *= int(g.comeback.NIGHT_PAY_X)
	g.cash += amount
	var new_lv := level_up_now() if first_today else 0
	party_t = 10.0
	party_at = arena_pos()
	hp = mhp()
	if hurt != null and is_instance_valid(hurt):
		hurt.color.a = 0.0
	if w.dry:
		return
	var sub := "+%s" % g._money(amount)+("  ·  BOSS NIGHT x2" if night else "")+("  ·  LEVEL %d!" % new_lv if new_lv > 0 else "")
	show_title("VICTORY!",sub,Color("ffd84a"),6.0)
	g._show_toast("%s IS DEFEATED! Every player in the fight gets %s%s." % [boss_name(),g._money(amount)," and goes up a level" if new_lv > 0 else ""])
	g._feed_add("%s defeated in %s by %d players! +%s each" % [boss_name(),w.W["name"],players_here(),g._money(amount)],"")
	if flash != null and is_instance_valid(flash):
		flash.color.a = 0.8
	cast(3)
	fanfare()
	# Gold bursts out of the ground where the boss fell.
	var gold := CPUParticles3D.new()
	gold.amount = 90
	gold.lifetime = 2.6
	gold.explosiveness = 0.1
	gold.direction = Vector3(0,1,0)
	gold.spread = 28.0
	gold.gravity = Vector3(0,-9.0,0)
	gold.initial_velocity_min = 9.0
	gold.initial_velocity_max = 15.0
	var coin := CylinderMesh.new()
	coin.top_radius = 0.22
	coin.bottom_radius = 0.22
	coin.height = 0.05
	coin.radial_segments = 8
	coin.material = g._fc_glow(Color("ffd23a"))
	gold.mesh = coin
	gold.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	g.add_child(gold)
	gold.global_position = party_at+Vector3(0,0.5,0)
	g.get_tree().create_timer(6.0).timeout.connect(func(): gold.emitting = false)
	g.get_tree().create_timer(9.5).timeout.connect(gold.queue_free)
	# Three golden rings roll out, and a pillar of light stands where it fell.
	for k in 3:
		var ring := MeshInstance3D.new()
		ring.mesh = g._fc_torus(0.8,1.0)
		var rm := StandardMaterial3D.new()
		rm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		rm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		rm.albedo_color = Color(1.0,0.85,0.3,0.9)
		ring.material_override = rm
		g.add_child(ring)
		ring.global_position = party_at+Vector3(0,0.15,0)
		var tw: Tween = g.create_tween()
		tw.tween_interval(0.35*float(k))
		tw.tween_property(ring,"scale",Vector3(arena_clear+6.0,1.0,arena_clear+6.0),1.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tw.parallel().tween_property(rm,"albedo_color:a",0.0,1.2)
		tw.tween_callback(ring.queue_free)
	var pm := StandardMaterial3D.new()
	pm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	pm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	pm.albedo_color = Color(1.0,0.9,0.5,0.4)
	var pillar: MeshInstance3D = g._fc_part(g,g._bcone(2.2,3.0,70.0),Vector3.ZERO,pm)
	pillar.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	pillar.global_position = party_at+Vector3(0,35.0,0)
	var ptw: Tween = g.create_tween()
	ptw.tween_interval(7.0)
	ptw.tween_property(pm,"albedo_color:a",0.0,2.5)
	ptw.tween_callback(pillar.queue_free)
	g._save_progress()

func firework(at: Vector3, col: Color) -> void:
	if w.dry:
		return
	var fw := CPUParticles3D.new()
	fw.one_shot = true
	fw.explosiveness = 1.0
	fw.amount = 54
	fw.lifetime = 1.7
	fw.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	fw.emission_sphere_radius = 0.3
	fw.direction = Vector3(0,1,0)
	fw.spread = 180.0
	fw.gravity = Vector3(0,-5.0,0)
	fw.initial_velocity_min = 7.0
	fw.initial_velocity_max = 13.0
	fw.damping_min = 2.0
	fw.damping_max = 3.5
	var sm := SphereMesh.new()
	sm.radius = 0.2
	sm.height = 0.4
	sm.radial_segments = 4
	sm.rings = 2
	sm.material = g._fc_glow(col)
	fw.mesh = sm
	fw.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	g.add_child(fw)
	fw.global_position = at
	fw.emitting = true
	g.get_tree().create_timer(2.4).timeout.connect(fw.queue_free)
	tone(0.35,func(t: float) -> float: return (randf()*2.0-1.0)*0.5*exp(-t*9.0)+sin(TAU*(140.0-160.0*t)*t)*0.3*exp(-t*8.0),-8.0)

func fanfare() -> void:
	# Four rising notes and a held chord.
	tone(1.6,func(t: float) -> float:
		var notes := [523.25,659.25,783.99,1046.5]
		var i := mini(int(t/0.16),3)
		var f: float = notes[i]
		var lt := t-0.16*float(i) if i < 3 else t-0.48
		var v := sin(TAU*f*t)*0.5+sin(TAU*f*2.0*t)*0.2
		if i == 3:
			v += sin(TAU*659.25*t)*0.3+sin(TAU*783.99*t)*0.3
			return v*0.45*exp(-lt*1.6)
		return v*0.5*exp(-lt*5.0),-4.0)

func party_tick(delta: float) -> void:
	# Fireworks over the lair for ten seconds after a win.
	if party_t <= 0.0:
		return
	party_t -= delta
	party_next -= delta
	if party_next <= 0.0:
		party_next = 0.42
		var cols := [Color("ffd23a"),Color("ff5a8a"),Color("5ad0ff"),Color("8dffb0"),Color("d98aff"),Color("ffffff")]
		var a := randf()*TAU
		var r := randf_range(4.0,arena_clear+8.0)
		firework(party_at+Vector3(cos(a)*r,randf_range(11.0,24.0),sin(a)*r),cols[randi() % cols.size()])

# ---------- boss music: an original loop, made in code a little each frame so nothing stutters ----------
func music_begin() -> void:
	if w.dry or "--smoke-test" in OS.get_cmdline_user_args() or g.has_meta("boss_music") or not mus_ev.is_empty():
		return
	music_score()

func music_score() -> void:
	mus_buf.resize(MUS_LEN)
	mus_buf.fill(0.0)
	mus_ev.clear()
	mus_i = 0
	mus_off = 0
	mus_pack = -1
	var e8 := 3200                                   # one eighth note at 150 bpm
	var roots := [73.42,73.42,58.27,58.27,87.31,87.31,55.0,55.0]
	var chords := [[146.83,174.61,220.0],[116.54,146.83,174.61],[174.61,220.0,261.63],[110.0,138.59,164.81]]
	var lead := [587.33,0,698.46,659.25, 587.33,0,440.0,0, 466.16,0,587.33,523.25, 466.16,0,349.23,0,
		440.0,0,523.25,440.0, 349.23,0,440.0,0, 440.0,554.37,659.25,880.0, 659.25,0,554.37,0]
	for bar in 8:
		for k in 8:
			var s0 := (bar*8+k)*e8
			mus_ev.append([0,s0,e8,float(roots[bar])*(2.0 if k == 3 or k == 6 else 1.0),0.34])
			mus_ev.append([3,s0,900,0.0,0.1 if k % 2 == 0 else 0.16])
			if k % 2 == 0:
				mus_ev.append([1,s0,2600,0.0,0.6])
			if k == 2 or k == 6:
				mus_ev.append([2,s0,2600,0.0,0.3])
			if bar == 7 and k >= 4:
				mus_ev.append([2,s0,1500,0.0,0.22])
		for q in 4:
			var f: float = float(lead[bar*4+q])
			if f > 0.0:
				mus_ev.append([5,(bar*4+q)*e8*2,9600,f,0.2])
	for ch in 4:
		for note in chords[ch]:
			# long notes are cut into beats so one frame never renders more than a beat of sound
			for seg in 8:
				mus_ev.append([4,ch*16*e8+seg*2*e8,2*e8,float(note),0.085,ch*16*e8])

func music_step(budget_ms: int) -> void:
	# Renders notes until the time for this frame is used up; then packs the samples, then stores the loop.
	if mus_ev.is_empty() and mus_pack < 0:
		return
	var t0 := Time.get_ticks_msec()
	while mus_i < mus_ev.size():
		var ev: Array = mus_ev[mus_i]
		var kind: int = ev[0]
		var s0: int = ev[1]
		var n: int = ev[2]
		var f: float = ev[3]
		var vol: float = ev[4]
		var inv := 1.0/float(MUS_SR)
		for i in n:
			var idx_s := (s0+i) % MUS_LEN
			var t := float(i)*inv
			var v := 0.0
			match kind:
				0:
					var ph := TAU*f*t
					v = (sin(ph)+0.5*sin(ph*2.0)+0.33*sin(ph*3.0))*exp(-t*7.0)
				1:
					v = sin(TAU*(46.0*t+4.2*(1.0-exp(-t*22.0))))*exp(-t*16.0)
				2:
					v = (randf()*2.0-1.0)*exp(-t*20.0)+0.4*sin(TAU*185.0*t)*exp(-t*26.0)
				3:
					v = (randf()*2.0-1.0)*exp(-t*70.0)
				4:
					var ta := float(s0+i-int(ev[5]))*inv
					var ph4 := TAU*f*ta
					v = (sin(ph4)+sin(ph4*1.006)+0.45*sin(ph4*2.0))*(0.7+0.3*sin(TAU*7.5*ta))*minf(ta*18.0,1.0)*minf((3.2-ta)*6.0,1.0)
				5:
					var ph5 := TAU*f*t
					v = sin(ph5)*exp(-t*4.5)+0.4*sin(ph5*2.01)*exp(-t*8.0)
			mus_buf[idx_s] += v*vol
		mus_i += 1
		if Time.get_ticks_msec()-t0 >= budget_ms:
			return
	if mus_pack < 0:
		mus_pack = 0
		mus_bytes.resize(MUS_LEN*2)
	while mus_pack < MUS_LEN:
		var end := mini(MUS_LEN,mus_pack+16000)
		for i in range(mus_pack,end):
			mus_bytes.encode_s16(i*2,int(clampf(mus_buf[i]*0.66,-1.0,1.0)*30000.0))
		mus_pack = end
		if Time.get_ticks_msec()-t0 >= budget_ms:
			return
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = MUS_SR
	wav.stereo = false
	wav.data = mus_bytes
	wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wav.loop_begin = 0
	wav.loop_end = MUS_LEN
	g.set_meta("boss_music",wav)
	mus_ev.clear()
	mus_buf = PackedFloat32Array()
	mus_bytes = PackedByteArray()
	mus_pack = -1
	if b_on:
		music_play()

func music_play() -> void:
	if w.dry or not g.has_meta("boss_music") or (music != null and is_instance_valid(music) and music.playing):
		return
	if music == null or not is_instance_valid(music):
		music = AudioStreamPlayer.new()
		music.volume_db = -7.0
		g.add_child(music)
	music.stream = g.get_meta("boss_music")
	music.pitch_scale = float(boss()["pitch"])*(1.12 if b_enraged else 1.0)
	music.play()
	if g.radio_player != null and is_instance_valid(g.radio_player):
		g.radio_player.stream_paused = true

func music_stop() -> void:
	if music != null and is_instance_valid(music):
		music.stop()
	if g.radio_player != null and is_instance_valid(g.radio_player):
		g.radio_player.stream_paused = false

func thud() -> void:
	tone(0.5,func(t: float) -> float: return sin(TAU*(90.0-110.0*t)*t)*0.7*exp(-t*7.0),-2.0)

# ---------- every frame ----------
func tick(delta: float) -> void:
	if g.player == null or not w.built:
		return
	if not hp_ready:
		hp_ready = true
		hp = mhp()
	var p: Vector3 = g.player.position
	if not w.in_paris(p):
		if props != null:
			despawn()
		return
	cd = maxf(0.0,cd-delta)
	clk += delta
	sp_cd[0] = maxf(0.0,float(sp_cd[0])-delta)
	sp_cd[1] = maxf(0.0,float(sp_cd[1])-delta)
	taunt_t = maxf(0.0,taunt_t-delta)
	num_t -= delta
	if num_t <= 0.0:
		num_t = 0.4
		flush_nums()
	shield_t = maxf(0.0,shield_t-delta)
	if shield_t > 0.0 and (bubble == null or not is_instance_valid(bubble)):
		var bmat := StandardMaterial3D.new()
		bmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		bmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		bmat.albedo_color = Color(0.45,0.75,1.0,0.28)
		bmat.cull_mode = BaseMaterial3D.CULL_DISABLED
		bubble = g._fc_part(g.player,g._bsph(1.5),Vector3(0,0.2,0),bmat)
		bubble.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	if bubble != null and is_instance_valid(bubble):
		bubble.visible = shield_t > 0.0
	music_step(4)
	party_tick(delta)
	if home_t > 0.0:
		home_t -= delta
		if home_t <= 0.0:
			# The fight was lost: everyone goes home to the Portal Summit.
			w.go_home()
			return
	warn_t = maxf(0.0,warn_t-delta)
	if o.active:
		# The outbreak mission has its own zombies and health; the gun works on them.
		if props != null:
			props.visible = false
		hud(p)
		return
	if props == null:
		populate()
		if not w.dry:
			g._show_toast("CURE GUN ready: tap FIRE (or F) to cure the infected. Quests are on the left.")
	props.visible = true
	for i in range(respawn.size()-1,-1,-1):
		respawn[i] = float(respawn[i])-delta
		if float(respawn[i]) <= 0.0:
			respawn.remove_at(i)
			var bs := bases()
			var a := randf()*TAU
			var s := free_spot((bs[randi() % bs.size()] as Vector2)+Vector2(cos(a),sin(a))*randf_range(10.0,24.0))
			if s.distance_to(local(p)) > 16.0:
				add_zombie(s,"runner" if randi() % 3 == 0 else "walker")
			else:
				respawn.append(4.0)
	move_zombies(delta,p)
	tick_trapped(p)
	if b_on:
		boss_tick(delta,p)
	if hp <= 0.0:
		die()
	hud(p)

func move_zombies(delta: float, p: Vector3) -> void:
	var lp := local(p)
	var bitten := false
	var dps := 0.0
	var safe: bool = lp.distance_to(o.inf.post_local()) < float(o.inf.SAFE_R)
	for z in roam:
		var zn: Node3D = z[0]
		if not is_instance_valid(zn):
			continue
		var zp := Vector2(zn.position.x,zn.position.z)
		var d := zp.distance_to(lp)
		var spec: Array = MINION if String(z[2]) == "minion" else o.inf.SPEC[String(z[2])]
		var target: Vector2 = lp if d < float(spec[1]) and not safe else z[1]
		var dir := target-zp
		if dir.length() > 0.8:
			var step := dir.normalized()*minf(float(spec[0])*delta,dir.length())
			zn.position.x += step.x
			zn.position.z += step.y
			zn.rotation.y = lerp_angle(zn.rotation.y,atan2(dir.x,dir.y),minf(1.0,6.0*delta))
		if d < float(spec[2]) and not safe:
			bitten = true
			dps = maxf(dps,float(spec[3]))
	if bitten and not w.dry:
		damage(dps*delta)
	elif hp > 0.0 and hp < mhp():
		# v0.78: in a boss fight nothing heals you except a Healer.
		if not b_on:
			hp = minf(mhp(),hp+mhp()*(0.14 if safe else 0.03)*delta)
		elif role() == 2:
			hp = minf(mhp(),hp+mhp()*0.04*delta)

func damage(amount: float, raw := false) -> void:
	# v0.79: the boss and its minions hit twice as hard (raw = the killer move, already counted).
	var a := amount*(2.0 if b_on and not raw else 1.0)*(0.2 if shield_t > 0.0 else 1.0)
	hp -= a
	dmg_acc += a
	if hurt != null:
		hurt.color.a = 0.35

func die() -> void:
	hp = mhp()
	shield_t = 0.0
	var rp: Vector2 = w.RET
	w.move_player(w.C+Vector3(rp.x-2.5,0.9,rp.y+3.5))
	if not w.dry:
		g._show_toast("The infected got you. You wake up at the portal. The SAFE ZONE heals you." if not b_on else "%s knocked you out! You wake up at the portal. Run back in!" % boss_name())
	g._refresh_hud()

func tick_trapped(p: Vector3) -> void:
	var lp := local(p)
	for i in trapped.size():
		var t: Array = trapped[i]
		if bool(t[2]) or lp.distance_to(t[1]) > 2.8:
			continue
		var guarded := false
		for z in roam:
			if is_instance_valid(z[0]) and Vector2((z[0] as Node3D).position.x,(z[0] as Node3D).position.z).distance_to(t[1]) < 7.0:
				guarded = true
		if guarded:
			if warn_t <= 0.0 and not w.dry:
				warn_t = 4.0
				g._show_toast("Cure the infected around them first! Tap FIRE.")
			continue
		rescue(i)

func rescue(i: int) -> void:
	var t: Array = trapped[i]
	t[2] = true
	roll_day()
	trap_mask |= 1 << i
	rescued += 1
	g.cash += 300
	if g.daily != null:
		g.daily.bump("rescue")
	var pn: Node3D = t[0]
	if is_instance_valid(pn):
		var tw: Tween = pn.create_tween()
		tw.tween_property(pn,"position:y",0.6,0.25)
		tw.tween_property(pn,"position:y",0.0,0.25)
		tw.tween_interval(1.5)
		tw.tween_property(pn,"scale",Vector3(0.01,0.01,0.01),0.5)
		tw.tween_callback(pn.queue_free)
	if not w.dry:
		g._play_coin()
		g._show_toast("RESCUED %d/%d: \"Thank you! I'm running to the safe zone!\"  +$300" % [rescued,Q_RESCUE])
	check_quests()

# ---------- the boss ----------
func prompt(p: Vector3) -> String:
	if not w.built or o.active or props == null:
		return ""
	if not b_on and w.near(p,arena_pos(),maxf(arena_clear-1.0,7.0)):
		return "WAKE THE BOSS"
	return ""

func owns(txt: String) -> bool:
	return txt == "WAKE THE BOSS"

func interact(_txt: String) -> void:
	wake()

func wake() -> void:
	if b_on or props == null:
		return
	boss_start(bhp(),0.0)
	send({"a":"start","hp":int(b_hp),"e":0})
	call_t = clk
	if not w.dry:
		# Tell the summoner what the call did, so there is no doubt.
		var others := 0
		var now := Time.get_ticks_msec()/1000.0
		for id in g.online_peers:
			if now-float((g.online_peers[id] as Dictionary).get("seen",0.0)) < 8.0:
				others += 1
		if not (g.online_on and int(g.online_state) == 3):
			g._show_toast("You are OFFLINE, so nobody can be called. Turn Online on in the Menu, then wake the boss again.")
		elif others == 0:
			g._show_toast("No other players are online right now. The call keeps going out: anyone who comes online gets a JOIN button.")
		else:
			g._show_toast("Calling %d player%s: a JOIN button is on their screen now." % [others,"" if others == 1 else "s"])

func call_help() -> void:
	if clk-call_t < CALL_CD:
		if not w.dry:
			g._show_toast("Call sent. You can call again in %d s." % int(CALL_CD-(clk-call_t)))
		return
	call_t = clk
	send({"a":"call","b":1 if b_on else 0})
	if not w.dry:
		if g.online_on and int(g.online_state) == 3:
			g._show_toast("Called every online player to %s. They get a JOIN button." % w.W["name"])
		else:
			g._show_toast("You are offline. Turn Online on (Menu > Online) so players can join you.")

func send(payload: Dictionary) -> void:
	payload["w"] = idx
	g._online_event_send("bz",payload)

func net(p: Dictionary) -> void:
	# A message from another player in (or calling from) this world.
	var a := String(p.get("a",""))
	var here: bool = g.player != null and w.built and w.in_paris(g.player.position) and props != null and not o.active
	if not here:
		return
	if a == "start" or a == "st":
		var rhp := clampf(float(p.get("hp",0.0)),0.0,bhp())
		var e := clampf(float(p.get("e",0.0)),0.0,BOSS_TIME)
		if not b_on:
			if rhp > 0.0 and e < BOSS_TIME-5.0:
				boss_start(rhp,e)
		else:
			b_hp = minf(b_hp,rhp)
			b_t = maxf(b_t,e)
	elif a == "hit" and b_on:
		hit_boss(clampf(float(p.get("d",0.0)),0.0,BLAST*POWER*2.0),false)
	elif a == "win" and b_on:
		boss_end(true)
	elif a == "heal" and g.player != null:
		# A healer's spell: it reaches you if you stand close enough to them (FULL HEAL: all the way up).
		var hc := Vector2(float(p.get("x",1e9)),float(p.get("z",1e9)))
		if hc.distance_to(local(g.player.position)) < HEAL_R and hp < mhp():
			var add := (mhp()-hp) if int(p.get("f",0)) == 1 else maxf(HEAL_AMT,mhp()*HEAL_PART)
			heal_me(add)
			heal_fx(g.player.position)
			if not w.dry:
				g._show_toast("%s healed you! +%d health" % [g._online_clean_name(String(p.get("n","A healer"))),int(add)])
	elif a == "frost" and b_on:
		freeze_boss()
	elif a == "taunt" and b_on:
		taunt_t = TAUNT_TIME
		taunt_id = String(p.get("i","?"))
		taunt_lp = Vector2(float(p.get("x",0.0)),float(p.get("z",0.0)))
	elif a == "shield" and g.player != null:
		var sc := Vector2(float(p.get("x",1e9)),float(p.get("z",1e9)))
		if sc.distance_to(local(g.player.position)) < HEAL_R:
			shield_t = maxf(shield_t,5.0)
	elif a == "pt" and b_on:
		party_net(p)

func party_net(p: Dictionary) -> void:
	# A heartbeat from another player in the fight: health, role, place. Drives the party panel, the bars over their heads
	# and the red and green numbers when their health changes.
	var id := String(p.get("i",""))
	if id == "" or id.length() > 24:
		return
	var old: Dictionary = party.get(id,{})
	var nh := clampf(float(p.get("h",100.0)),0.0,1000.0)
	var d := {"n":g._online_clean_name(String(p.get("n","Player"))),"h":nh,"m":maxf(1.0,float(p.get("m",100.0))),"r":clampi(int(p.get("r",0)),0,5),"x":float(p.get("x",0.0)),"z":float(p.get("z",0.0)),"t":clk,"bar":old.get("bar",null)}
	var node: Node3D = null
	if g.online_peers.has(id):
		node = (g.online_peers[id] as Dictionary).get("node",null)
	if old.has("h") and node != null and is_instance_valid(node) and not w.dry:
		var dh := nh-float(old["h"])
		if dh <= -3.0:
			float_num(node,"-%d" % int(-dh),Vector3(0,3.4,0),Color("ff4a3a"),44)
		elif dh >= 3.0:
			float_num(node,"+%d" % int(dh),Vector3(0,3.4,0),Color("6dff8e"),44)
			heal_fx(node.global_position)
	if node != null and is_instance_valid(node) and not w.dry:
		var bar_l: Label3D = d["bar"] if d["bar"] != null and is_instance_valid(d["bar"]) else null
		if bar_l == null:
			bar_l = w.label(node,"",Vector3(0,3.0,0),Color("43d65a"),34)
			bar_l.no_depth_test = true
			bar_l.visibility_range_end = 120.0
			d["bar"] = bar_l
		var fr := clampf(nh/float(d["m"]),0.0,1.0)
		var nb := int(round(fr*10.0))
		bar_l.text = "%s%s" % ["█".repeat(nb),"░".repeat(10-nb)]
		bar_l.modulate = Color("43d65a") if fr > 0.5 else (Color("e8c23a") if fr > 0.25 else Color("e5392e"))
	party[id] = d
	if taunt_id == id:
		taunt_lp = Vector2(float(d["x"]),float(d["z"]))

func party_clear() -> void:
	for id in party:
		var bl = (party[id] as Dictionary).get("bar",null)
		if bl != null and is_instance_valid(bl):
			(bl as Label3D).queue_free()
	party.clear()

func boss_start(start_hp: float, elapsed: float) -> void:
	if b_on or props == null:
		return
	b_on = true
	hp = mhp()
	sp_cd = [0.0,0.0]
	taunt_t = 0.0
	taunt_id = ""
	b_kill = 26.0
	b_kill_live = false
	party_clear()
	dmg_acc = 0.0
	heal_acc = 0.0
	b_hp = start_hp
	b_t = elapsed
	b_slam = 3.0
	b_slam_live = false
	b_roars = 0
	b_sync = 0.0
	var a := arena()
	if is_instance_valid(sleeper):
		sleeper.queue_free()
	sleeper = null
	var bd := boss()
	var bs: float = bd["scale"]
	var bglow := Color(String(bd["glow"]))
	b_node = creature(String(bd["model"]),Vector3(a.x,-float(BossModels.SINK[String(bd["model"])])*bs,a.y))
	b_node.scale = Vector3(bs,bs,bs)
	b_node.rotation.y = atan2(w.RET.x-a.x,w.RET.y-a.y)
	b_rise = 0.0 if elapsed < 1.0 else 9.0
	b_bolt = 0.4
	b_minion = 6.0
	b_ph = b_t
	b_frost = 0.0
	dot_t = 0.0
	b_enraged = false
	# A wall of flames closes the ring.
	b_fire.clear()
	var lr := maxf(arena_clear-2.0,5.0)
	var nfl := maxi(20,int(lr*1.3))
	for k in nfl:
		var fa := float(k)*TAU/float(nfl)
		var fl: MeshInstance3D = g._fc_part(props,g._bcone(0.02,0.55,2.6),Vector3(a.x+cos(fa)*lr,1.3,a.y+sin(fa)*lr),g._fc_glow(Color(String(bd["fire"])) if k % 2 == 0 else bglow.lightened(0.35)))
		b_fire.append(fl)
	show_title(boss_name(),"HAS AWAKENED")
	music_play()
	var lb: Label3D = w.label(b_node,boss_name(),Vector3(0,3.4,0),bglow.lightened(0.2),30)
	lb.visibility_range_end = 400.0
	b_light = OmniLight3D.new()
	b_light.light_color = bglow
	b_light.light_energy = 3.0
	b_light.omni_range = 26.0
	b_light.shadow_enabled = false
	b_light.position = Vector3(a.x,5.0,a.y)
	props.add_child(b_light)
	b_ring = MeshInstance3D.new()
	b_ring.mesh = g._fc_torus(5.0,5.5)
	var rm := StandardMaterial3D.new()
	rm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	rm.albedo_color = Color(bglow.r,bglow.g,bglow.b,0.85)
	b_ring.material_override = rm
	b_ring.visible = false
	props.add_child(b_ring)
	# the killer move's ring, and the ice shell that shows a frozen boss
	b_kring = Node3D.new()
	b_kring.visible = false
	props.add_child(b_kring)
	var krm := StandardMaterial3D.new()
	krm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	krm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	krm.albedo_color = Color(1.0,0.08,0.05,0.95)
	var kdm := StandardMaterial3D.new()
	kdm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	kdm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	kdm.albedo_color = Color(1.0,0.05,0.0,0.22)
	var k1: MeshInstance3D = g._fc_part(b_kring,g._fc_torus(KILL_R-0.4,KILL_R),Vector3.ZERO,krm)
	var k2: MeshInstance3D = g._fc_part(b_kring,g._fc_torus(KILL_R*0.5-0.3,KILL_R*0.5),Vector3.ZERO,krm)
	var k3: MeshInstance3D = g._fc_part(b_kring,g._bcone(KILL_R,KILL_R,0.05),Vector3.ZERO,kdm)
	b_kring.set_meta("k2",k2)
	b_kring.set_meta("k3",k3)
	for kk in [k1,k2,k3]:
		(kk as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var fxm := StandardMaterial3D.new()
	fxm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	fxm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	fxm.albedo_color = Color(0.55,0.88,1.0,0.42)
	frost_fx = g._fc_part(props,g._bsph(1.0),Vector3.ZERO,fxm,Vector3(bs*1.9,bs*1.9,bs*1.9))
	frost_fx.visible = false
	b_mets.clear()
	b_kind = 0
	b_atk = 0
	b_pat = "slam"
	for k in 9:
		var mr := MeshInstance3D.new()
		mr.mesh = g._fc_torus(2.3,2.7)
		mr.material_override = rm
		mr.visible = false
		props.add_child(mr)
		var ball: MeshInstance3D = g._fc_part(props,g._bsph(0.9),Vector3.ZERO,g._fc_glow(Color(String(bd["fire"]))))
		ball.visible = false
		b_mets.append([mr,ball,Vector3.ZERO])
	shake = 2.2
	roar()
	g._refresh_hud()
	if not w.dry:
		if need() <= 1:
			g._show_toast("%s IS AWAKE! BOSS NIGHT: every shot hits %dx harder tonight, even alone. Stay out of the red rings!" % [boss_name(),int(POWER)])
		else:
			g._show_toast("%s IS AWAKE! It needs %d players: with %d, every shot hits %dx harder. Stay out of the red rings!" % [boss_name(),BOSS_NEED,BOSS_NEED,int(POWER)])

# v0.77.3: your pet fights too. It dashes at the nearest minion and removes it, and with none left it nips at the boss.
const PET_BOSS_DMG := 30.0
var pet_cd := 1.0
var pet_told := false

func pet_fight(delta: float) -> void:
	# Only a Mage, Warlock or Hunter has a fighting pet (their own market pet, or a free one in the fight).
	if not PET_ROLES.has(role()):
		return
	var pn: Node3D = null
	if g.pet_on > 0 and g.pet_node != null and is_instance_valid(g.pet_node):
		pn = g.pet_node
	else:
		pn = role_pet(delta)
	if pn == null:
		return
	pet_cd -= delta
	if pet_cd > 0.0:
		return
	var hunter := role() == 5
	var pw: Vector3 = pn.global_position
	var pl: Vector2 = local(pw)
	var best := -1
	var bd := 18.0
	for i in roam.size():
		var z: Array = roam[i]
		if String(z[2]) != "minion" or not is_instance_valid(z[0]):
			continue
		var dd := Vector2(z[0].position.x,z[0].position.z).distance_to(pl)
		if dd < bd:
			bd = dd
			best = i
	var cols := [Color("ffffff"),Color("7ad7ff"),Color("ff5fd2"),Color("ff9a1f"),Color("ffe27a")]
	var pcol: Color = cols[clampi(g.pet_on,0,cols.size()-1)] if g.pet_on > 0 else (g.paris.ROLES[role()]["col"] as Color)
	var from: Vector3 = pw-w.C
	if best >= 0:
		pet_cd = 0.8 if hunter else 1.4
		var zn: Node3D = roam[best][0]
		var at: Vector3 = zn.position+Vector3(0,0.8,0)
		_pet_bolt(from+Vector3(0,0.5,0),at,pcol)
		_pet_lunge(at-from)
		roam.remove_at(best)
		zn.queue_free()
		add_charge(CHARGE_CURE*0.5)
		if not w.dry:
			g._quick_fx(w.C+at)
		return
	if is_instance_valid(b_node) and b_rise >= 2.4 and Vector2(b_node.position.x,b_node.position.z).distance_to(pl) < 45.0:
		pet_cd = 1.2 if hunter else 2.2
		var at2: Vector3 = b_node.position+Vector3(0,float(boss()["scale"])*0.6,0)
		var pd := PET_BOSS_DMG*(3.0 if hunter else 1.0)*dmg_mult()
		_pet_bolt(from+Vector3(0,0.5,0),at2,pcol,pd)
		_pet_lunge(at2-from)
		hit_boss(pd,true)
		if not pet_told and not w.dry:
			pet_told = true
			g._show_toast("Your pet attacks the boss!")

# v0.78: a Mage's shots freeze the boss for a moment, a Warlock's shots poison it.
func role_hit(_dmg: float) -> void:
	# v0.79: no automatic frost or poison on plain shots; the spells do that.
	pass

func role_pet(delta: float) -> Node3D:
	if w.dry or g.player == null:
		return null
	if rp_node == null or not is_instance_valid(rp_node):
		rp_node = Node3D.new()
		g.add_child(rp_node)
		rp_node.position = g.player.position+Vector3(1,-0.8,1)
		g._build_pet(rp_node,{0:4,4:3,5:1}[role()])
	var want: Vector3 = g.player.position+g.player.global_basis*Vector3(1.0,0,1.3)+g.pet_lunge
	want.y = g.player.position.y-0.8+(0.75+sin(g.clock*2.6)*0.08 if role() == 4 else 0.0)
	var d := Vector2(want.x-rp_node.position.x,want.z-rp_node.position.z)
	rp_node.position = rp_node.position.lerp(want,minf(1.0,delta*6.0))
	if d.length() > 0.15:
		rp_node.rotation.y = lerp_angle(rp_node.rotation.y,atan2(-d.x,-d.y),minf(1.0,delta*8.0))
	if rp_node.has_meta("anim"):
		g._pet_anim(rp_node,d.length())
	return rp_node

func _pet_bolt(a: Vector3, b: Vector3, col: Color, dmg := 0.0) -> void:
	# A big glowing shot from the pet, a flash where it lands and, for the boss, the damage floating up.
	var orb: MeshInstance3D = g._fc_part(props,g._fc_sphere(0.4),a,g._fc_glow(col))
	var tw: Tween = orb.create_tween()
	tw.tween_property(orb,"position",b,0.2)
	tw.tween_callback(orb.queue_free)
	var fl: MeshInstance3D = g._fc_part(props,g._fc_sphere(0.5),a,g._fc_glow(Color.WHITE))
	var tf: Tween = fl.create_tween()
	tf.tween_property(fl,"scale",Vector3(2.0,2.0,2.0),0.15)
	tf.tween_callback(fl.queue_free)
	var hit_fx: MeshInstance3D = g._fc_part(props,g._fc_sphere(0.6),b,g._fc_glow(col))
	hit_fx.scale = Vector3(0.1,0.1,0.1)
	var th: Tween = hit_fx.create_tween()
	th.tween_interval(0.2)
	th.tween_property(hit_fx,"scale",Vector3(2.6,2.6,2.6),0.25)
	th.tween_callback(hit_fx.queue_free)

func _pet_lunge(dir: Vector3) -> void:
	var d := Vector3(dir.x,0,dir.z)
	if d.length() > 2.0:
		d = d.normalized()*2.0
	var tw: Tween = g.create_tween()
	tw.tween_property(g,"pet_lunge",d,0.1)
	tw.tween_property(g,"pet_lunge",Vector3.ZERO,0.25)

func hit_boss(dmg: float, mine: bool) -> void:
	if not b_on or dmg <= 0.0:
		return
	b_hp -= dmg
	if mine:
		send({"a":"hit","d":snappedf(dmg,0.1)})
	if not w.dry and is_instance_valid(b_node) and dmg >= 1.0:
		var bsc := float(boss()["scale"])
		var big := dmg >= 400.0
		float_num(props,"-%d" % int(dmg),b_node.position+Vector3(randf_range(-2.0,2.0),bsc*(1.7 if big else 1.4)+randf_range(0.0,1.2),randf_range(-1.5,1.5)),(Color("ffd23a") if mine else Color("ffffff")) if not big else Color("ff9a1f"),72 if big else 46)
	if is_instance_valid(b_light):
		b_light.light_energy = 6.0
	if mine and not w.dry and b_t-last_thump > 0.3:
		last_thump = b_t
		sfx_hit()
	if b_hp <= 0.0:
		if mine:
			send({"a":"win"})
		boss_end(true)

func haz_tick(delta: float, p: Vector3) -> void:
	# v0.81: each boss leaves a hazard on the floor: fire patches, neon tiles, rubble, tide pools.
	if rune_m != null:
		rune_m.albedo_color.a = 0.45+0.35*sin(b_t*(5.0 if b_enraged else 2.5))
	if b_rise < 2.4 or (w.dry and not haz_force):
		return
	haz_t -= delta
	if haz_t <= 0.0 and haz.size() < 4:
		haz_t = 3.5 if b_enraged else 5.5
		var hp3 := aim_p(p)
		var city := String(w.W["save"])
		var col := {"paris":Color("ff5a1a"),"tokyo":Color("ff3ad0"),"newyork":Color("b09a80"),"bangkok":Color("3ab0ff")}.get(city,Color("ff5a1a")) as Color
		var hm := StandardMaterial3D.new()
		hm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		hm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		hm.albedo_color = Color(col.r,col.g,col.b,0.25)
		var hn: MeshInstance3D = g._fc_part(props,g._bcone(2.6,2.6,0.05),Vector3(hp3.x-w.C.x,0.14,hp3.z-w.C.z),hm)
		hn.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		haz.append([hn,1.5,5.0,Vector2(hp3.x-w.C.x,hp3.z-w.C.z),hm,col])
	for i in range(haz.size()-1,-1,-1):
		var h: Array = haz[i]
		var node: MeshInstance3D = h[0]
		if not is_instance_valid(node):
			haz.remove_at(i)
			continue
		if float(h[1]) > 0.0:
			h[1] = float(h[1])-delta
			(h[4] as StandardMaterial3D).albedo_color.a = 0.2+0.15*sin(b_t*16.0)
		else:
			h[2] = float(h[2])-delta
			var c3: Color = h[5]
			(h[4] as StandardMaterial3D).albedo_color = Color(c3.r,c3.g,c3.b,0.8)
			if local(p).distance_to(h[3]) < 2.6:
				damage(mhp()*0.1*delta,true)
			if float(h[2]) <= 0.0:
				node.queue_free()
				haz.remove_at(i)

func boss_tick(delta: float, p: Vector3) -> void:
	b_t += delta
	haz_tick(delta,p)
	var frozen := b_frost > 0.0
	b_ph += delta*(0.0 if frozen else 1.0)
	b_frost = maxf(0.0,b_frost-delta)
	if is_instance_valid(frost_fx):
		frost_fx.visible = frozen and is_instance_valid(b_node)
		if frozen and is_instance_valid(b_node):
			frost_fx.position = b_node.position+Vector3(0,float(boss()["scale"])*0.9,0)
	if dot_t > 0.0:
		dot_t -= delta
		dot_acc += dot_dps*delta
		if dot_acc >= maxf(8.0,dot_dps*0.5):
			hit_boss(dot_acc,true)
			dot_acc = 0.0
	if b_t > BOSS_TIME:
		boss_end(false)
		return
	var a := arena()
	var enraged := b_hp < bhp()*0.5
	if enraged and not b_enraged:
		b_enraged = true
		sfx_sting()
		var ph2: Array = PHASE2.get(String(w.W["save"]),["ENRAGED!",boss_name()+" is faster and angrier"])
		show_title(String(ph2[0]),String(ph2[1]),Color("ff5a3a"),3.0)
		shake = 2.0
		roar()
		b_atk = 0
		b_slam = minf(b_slam,2.0)
		b_minion = 0.5
		if is_instance_valid(b_node):
			b_node.scale *= 1.12
		if music != null:
			music.pitch_scale = float(boss()["pitch"])*1.12
	# Flames flicker, lightning strikes.
	for k in b_fire.size():
		if is_instance_valid(b_fire[k]):
			var fs := 1.0+0.35*sin(clk*11.0+float(k)*1.7)+(0.5 if enraged else 0.0)
			(b_fire[k] as MeshInstance3D).scale = Vector3(1.0,fs,1.0)
			(b_fire[k] as MeshInstance3D).position.y = 1.3*fs
	b_bolt -= delta
	if b_bolt <= 0.0:
		b_bolt = randf_range(3.5,6.0) if enraged else randf_range(6.0,10.0)
		if flash != null and is_instance_valid(flash):
			flash.color.a = 0.6
		thunder()
	b_rise += delta
	if is_instance_valid(b_node) and b_rise < 2.4:
		# Climbing out of the ground: the earth shakes, it does not walk yet.
		b_node.position.y = lerpf(-float(BossModels.SINK[String(boss()["model"])])*float(boss()["scale"]),float(boss()["hover"])*float(boss()["scale"]),ease(b_rise/2.4,0.5))
		shake = maxf(shake,0.5)
	elif is_instance_valid(b_node):
		var k := b_ph*(0.5 if enraged else 0.32)*float(boss()["pace"])
		var np := Vector2(a.x+cos(k)*arena_r,a.y+sin(k*1.31)*arena_r)
		var mv := np-Vector2(b_node.position.x,b_node.position.z)
		b_node.position.x = np.x
		b_node.position.z = np.y
		var rest := float(boss()["hover"])*float(boss()["scale"])
		b_node.position.y = rest+(0.5*sin(b_t*1.7) if rest > 0.1 else 0.0)
		if not frozen:
			models.animate(b_node,b_t,float(boss()["anim"])*(1.4 if enraged else 1.0))
		if mv.length() > 0.001:
			b_node.rotation.y = lerp_angle(b_node.rotation.y,atan2(mv.x,mv.y),minf(1.0,3.0*delta))
		if is_instance_valid(b_light):
			b_light.position = Vector3(np.x,5.0,np.y)
			b_light.light_energy = move_toward(b_light.light_energy,3.0+1.2*sin(b_t*5.0),delta*10.0)
		if np.distance_to(local(p)) < 4.5 and not w.dry and not frozen:
			damage(30.0*delta)
	# Two attacks take turns. Ground slam: one big red ring where you stand, then it explodes.
	# Meteor rain: five small rings around you, a fireball falls on each.
	if not frozen:
		b_slam -= delta
	if not b_slam_live and b_slam <= 0.0 and b_rise >= 2.4:
		b_slam_live = true
		var ap := aim_p(p)
		b_slam_at = Vector3(ap.x-w.C.x,0.12,ap.z-w.C.z)
		var atk_list: Array = boss()["atk2"] if b_enraged else boss()["atk"]
		b_pat = String(atk_list[b_atk % atk_list.size()])
		if b_pat == "slam":
			b_slam = 1.6
			b_ring.position = b_slam_at
			b_ring.visible = true
		else:
			# v0.77: each boss has its own list of attacks, each a different pattern of blasts.
			b_slam = 1.7
			var sig := b_pat
			var bpos := Vector3(b_node.position.x,0.12,b_node.position.z) if is_instance_valid(b_node) else b_slam_at
			var to_me := b_slam_at-bpos
			to_me.y = 0.0
			var dir := to_me.normalized() if to_me.length() > 0.5 else Vector3(1,0,0)
			var side := Vector3(-dir.z,0,dir.x)
			for k in b_mets.size():
				var at := b_slam_at
				var used := true
				match sig:
					"line":
						# a straight row of blasts from the boss through you. Step sideways.
						at = b_slam_at+dir*(float(k)-4.0)*4.6
					"stomp":
						# a ring of blasts all round the boss, and one under it. Get away from it.
						at = bpos if k == 0 else bpos+Vector3(cos(float(k)*TAU/8.0),0,sin(float(k)*TAU/8.0))*7.5
					"cross":
						# a plus centred on you. The corners are safe.
						at = b_slam_at+([Vector3.ZERO,dir,-dir,side,-side,dir*2.0,-dir*2.0,side*2.0,-side*2.0][k] as Vector3)*4.8
					"breath":
						# a cone of fire from the mouth: three rows, three across. The sides are safe.
						at = bpos+dir.rotated(Vector3.UP,(float(k % 3)-1.0)*0.38)*(7.0+5.5*float(k/3))
					"coil":
						# a ring of blasts round you. The middle is safe: stand still.
						used = k < 8
						at = b_slam_at+Vector3(cos(float(k)*TAU/8.0),0,sin(float(k)*TAU/8.0))*6.5
					"zigzag":
						# a weaving trail of blasts from the boss to you.
						at = bpos+dir*clampf(to_me.length(),10.0,30.0)*float(k+1)/9.0+side*(5.0 if k % 2 == 0 else -5.0)
					"rockfall":
						# rocks over the whole lair, and two close to you.
						var ac := Vector3(arena().x,0.12,arena().y)
						at = b_slam_at+Vector3(randf_range(-4.0,4.0),0,randf_range(-4.0,4.0)) if k < 2 else ac+Vector3(randf_range(-1.0,1.0),0,randf_range(-1.0,1.0))*maxf(arena_clear*0.85,6.0)
					"quake":
						# two rings round the boss, with gaps to stand in.
						at = bpos+Vector3(cos(float(k)*TAU/4.0+0.4),0,sin(float(k)*TAU/4.0+0.4))*5.5 if k < 4 else bpos+Vector3(cos(float(k-4)*TAU/5.0),0,sin(float(k-4)*TAU/5.0))*11.5
					"tentacles":
						# one under you and a ring of eight round you at nine steps: move into a gap.
						at = b_slam_at if k == 0 else b_slam_at+Vector3(cos(float(k-1)*TAU/8.0+0.39),0,sin(float(k-1)*TAU/8.0+0.39))*9.0
					"wave":
						# a wall of water in front of the boss, across its path. Run round the end.
						at = bpos+dir*11.0+side*(float(k)-4.0)*4.4
					"firewave":
						# Phase 2 (Ember Dragon): a ring of fire round the boss. Stand close to it or well outside.
						at = bpos+Vector3(cos(float(k)*TAU/9.0),0,sin(float(k)*TAU/9.0))*12.5
					"inferno":
						# Phase 2 (Ember Dragon): a spiral of flames winding out from the boss.
						at = bpos+dir.rotated(Vector3.UP,float(k)*0.75)*(5.0+float(k)*2.3)
					"xline":
						# Phase 2 (Neon Serpent): two rows of blasts crossing on you. Run into a corner of the cross.
						at = b_slam_at+dir*(float(k)-2.0)*4.8 if k < 5 else b_slam_at+side*(float(k-5)-1.5)*4.8
					"surge":
						# Phase 2 (Neon Serpent): two lanes of blasts either side of you. The middle lane is safe: stand still.
						at = b_slam_at+side*(6.5 if k < 5 else -6.5)+dir*(float(k % 5)-2.0)*4.6
					"avalanche":
						# Phase 2 (Stone Titan): rocks all over the lair and three on you.
						var ac2 := Vector3(arena().x,0.12,arena().y)
						at = b_slam_at+Vector3(randf_range(-3.5,3.5),0,randf_range(-3.5,3.5)) if k < 3 else ac2+Vector3(randf_range(-1.0,1.0),0,randf_range(-1.0,1.0))*maxf(arena_clear*0.9,6.0)
					"pillars":
						# Phase 2 (Stone Titan): a grid of pillars round you. Stand in the gap where you are.
						at = b_slam_at+Vector3((float(k % 3)-1.0)*7.0+3.5,0,(float(k/3)-1.0)*7.0+3.5)
					"whirl":
						# Phase 2 (River Kraken): a whirlpool of blasts spinning round the boss.
						at = bpos+Vector3(cos(float(k)*0.9+b_t),0,sin(float(k)*0.9+b_t))*(4.5+float(k)*1.7)
					"geyser":
						# Phase 2 (River Kraken): geysers burst up all round you, one close. Keep moving.
						at = b_slam_at+Vector3(cos(float(k)*TAU/9.0),0,sin(float(k)*TAU/9.0))*(7.5 if k % 2 == 0 else 4.2)
					_:
						# meteor rain: one on you, four scattered round you.
						used = k < 5
						at = b_slam_at+(Vector3.ZERO if k == 0 else Vector3(randf_range(-9.0,9.0),0,randf_range(-9.0,9.0)))
				b_mets[k][2] = at if used else Vector3(0,-500,0)
				(b_mets[k][0] as MeshInstance3D).position = at
				(b_mets[k][0] as MeshInstance3D).visible = used
				(b_mets[k][1] as MeshInstance3D).visible = used
			if not w.dry:
				show_title(String(ATK_NAMES.get(b_pat,"ATTACK")),"")
				title_t = 1.2
	elif b_slam_live and b_pat != "slam":
		for m in b_mets:
			var tp: Vector3 = m[2]
			(m[1] as MeshInstance3D).position = tp+Vector3(4.0,24.0,0)*clampf(b_slam/1.7,0.0,1.0)+Vector3(0,0.9,0)
		if b_slam <= 0.0:
			b_slam_live = false
			b_atk += 1
			b_slam = 3.0 if enraged else 4.6
			shake = 0.7
			thud()
			var burned := false
			for m in b_mets:
				var was_used: bool = (m[0] as MeshInstance3D).visible
				(m[0] as MeshInstance3D).visible = false
				(m[1] as MeshInstance3D).visible = false
				if not w.dry and was_used:
					g._quick_fx(w.C+(m[2] as Vector3))
				if Vector2((m[2] as Vector3).x,(m[2] as Vector3).z).distance_to(local(p)) < 3.2:
					burned = true
			if burned and not w.dry:
				damage(24.0)
	elif b_slam_live:
		var s := 1.0+0.15*sin(b_t*20.0)
		b_ring.scale = Vector3(s,1.0,s)
		if b_slam <= 0.0:
			b_slam_live = false
			b_atk += 1
			b_slam = 3.0 if enraged else 4.6
			b_ring.visible = false
			shake = 0.6
			thud()
			if not w.dry:
				g._quick_fx(w.C+b_slam_at)
				if Vector2(b_slam_at.x,b_slam_at.z).distance_to(local(p)) < 5.5:
					damage(38.0)
	# Minions: every few seconds the boss throws out a wave of small, weak ones that run at the players.
	if not frozen:
		b_minion -= delta
	if b_minion <= 0.0 and b_rise >= 2.4 and is_instance_valid(b_node):
		b_minion = 8.0 if enraged else 12.0
		var have := 0
		for z in roam:
			if String(z[2]) == "minion":
				have += 1
		var bl := Vector2(b_node.position.x,b_node.position.z)
		var wave: int = int(boss()["wave"])
		for k in mini(wave+(1 if enraged else 0),MINION_MAX-have):
			var ma := float(k)*TAU/float(wave+1)+b_t
			add_zombie(bl+Vector2(cos(ma),sin(ma))*3.5,"minion",true)
		if have < MINION_MAX and not w.dry:
			g._show_toast("%s releases its minions! One shot each: they charge your BLAST." % boss_name())
	# The killer move: a huge red ring marks the spot for a few seconds. Stand in it when it lands and half your health is gone.
	if b_rise >= 2.4 and is_instance_valid(b_node):
		if not frozen and not b_kill_live:
			b_kill -= delta
		if not b_kill_live and b_kill <= 0.0:
			b_kill_live = true
			b_kill_t = KILL_WARN
			var kp := aim_p(p)
			b_kill_at = Vector3(kp.x-w.C.x,0.12,kp.z-w.C.z)
			b_kring.position = b_kill_at
			b_kring.visible = true
			shake = maxf(shake,1.0)
			if not w.dry:
				show_title(String(KILL_NAMES.get(String(w.W["save"]),"DEATH BLOW")),"RUN OUT OF THE RED RING!",Color("ff2a2a"),KILL_WARN)
				roar()
				sfx_siren()
		elif b_kill_live:
			if not frozen:
				b_kill_t -= delta
			var ks := 1.0+0.05*sin(b_t*26.0)
			b_kring.scale = Vector3(ks,1.0,ks)
			var kf := clampf(1.0-b_kill_t/KILL_WARN,0.0,1.0)
			var kd3: MeshInstance3D = b_kring.get_meta("k3")
			var kd2: MeshInstance3D = b_kring.get_meta("k2")
			kd3.scale = Vector3(maxf(kf,0.02),1.0,maxf(kf,0.02))
			kd2.scale = Vector3(1.0+(1.0-kf)*0.9,1.0,1.0+(1.0-kf)*0.9)
			if b_kill_t <= 0.0:
				b_kill_live = false
				b_kring.visible = false
				b_kill = 28.0 if enraged else 40.0
				shake = 1.8
				thud()
				if not w.dry:
					g._quick_fx(w.C+b_kill_at)
					if Vector2(b_kill_at.x,b_kill_at.z).distance_to(local(p)) < KILL_R:
						kill_hit()
						show_title("HIT!","half your health is gone",Color("ff5a3a"),1.4)
	pet_fight(delta)
	# Roars at 75, 50 and 25 percent: runners rush in.
	var stage := 3-int(ceil(clampf(b_hp/bhp(),0.0,1.0)*4.0-0.001))
	if stage > b_roars and b_roars < 3:
		b_roars += 1
		shake = 1.0
		roar()
		for k in 3:
			var ang := float(k)*TAU/3.0+b_t
			add_zombie(o.spot(local(p)+Vector2(cos(ang),sin(ang))*20.0),"runner",true)
		if not w.dry:
			g._show_toast("%s ROARS! Runners are coming for you!" % boss_name())
	party_acc += delta
	if party_acc >= 0.5:
		party_acc = 0.0
		var plp := local(p)
		send({"a":"pt","h":int(hp),"m":int(mhp()),"r":role(),"x":snappedf(plp.x,0.1),"z":snappedf(plp.y,0.1)})
		for pid in party.keys():
			if clk-float((party[pid] as Dictionary)["t"]) > 3.5:
				var ob = (party[pid] as Dictionary).get("bar",null)
				if ob != null and is_instance_valid(ob):
					(ob as Label3D).queue_free()
				party.erase(pid)
	b_sync += delta
	if b_sync > 2.0:
		b_sync = 0.0
		send({"a":"st","hp":int(b_hp),"e":int(b_t)})
		if players_here() < need() and clk-call_t > 8.0:
			call_t = clk
			send({"a":"call","b":1})

func boss_end(won: bool, quiet := false) -> void:
	if not b_on:
		return
	b_on = false
	b_slam_live = false
	dot_t = 0.0
	b_frost = 0.0
	b_kill_live = false
	taunt_t = 0.0
	party_clear()
	hp = minf(hp,mhp())
	if is_instance_valid(b_kring):
		b_kring.queue_free()
	if is_instance_valid(frost_fx):
		frost_fx.queue_free()
	g._refresh_hud()
	if rp_node != null and is_instance_valid(rp_node):
		rp_node.queue_free()
	rp_node = null
	music_stop()
	for fl in b_fire:
		if is_instance_valid(fl):
			(fl as MeshInstance3D).queue_free()
	b_fire.clear()
	for hz in haz:
		if is_instance_valid(hz[0]):
			(hz[0] as MeshInstance3D).queue_free()
	haz.clear()
	haz_t = 5.0
	if not quiet and not w.dry:
		g.get_tree().create_timer(5.0).timeout.connect(make_sleeper)
	for m in b_mets:
		for q in 2:
			if is_instance_valid(m[q]):
				(m[q] as MeshInstance3D).queue_free()
	b_mets.clear()
	if is_instance_valid(b_ring):
		b_ring.queue_free()
	if is_instance_valid(b_light):
		b_light.queue_free()
	if is_instance_valid(b_node):
		if won and not w.dry:
			var tw: Tween = b_node.create_tween()
			tw.tween_property(b_node,"rotation:x",-1.5,0.9)
			tw.parallel().tween_property(b_node,"scale",Vector3(0.2,0.2,0.2),1.6)
			tw.tween_callback(b_node.queue_free)
		else:
			b_node.queue_free()
	b_node = null
	for i in range(roam.size()-1,-1,-1):
		if bool(roam[i][4]):
			if is_instance_valid(roam[i][0]):
				(roam[i][0] as Node3D).queue_free()
			roam.remove_at(i)
	if quiet:
		return
	if not won:
		# Time ran out: the team lost. Everyone is sent home in a moment.
		home_t = 2.5
		if w.dry:
			home_t = 0.0
			w.go_home()
		else:
			show_title("TIME'S UP!","%s wins this round" % boss_name(),Color("ff5a3a"),2.5)
			g._show_toast("Time's up! %s won this round. Back home you go: bring %d players and try again." % [boss_name(),BOSS_NEED])
		return
	shake = 1.5
	victory()

func goto_arena() -> void:
	# A player who tapped JOIN lands just outside the lair.
	var a := arena()
	var s: Vector2 = o.spot(a+(w.RET-a).normalized()*(arena_clear+3.0))
	w.move_player(w.C+Vector3(s.x,0.9,s.y))

# ---------- quest tracker rows ----------
func quest_items(p: Vector3) -> Array:
	roll_day()
	var lp := local(p)
	var near_z := arena_pos()
	var near_b := arena_pos()
	var dz := 1e9
	var db := 1e9
	for z in roam:
		if not is_instance_valid(z[0]):
			continue
		var zl := Vector2((z[0] as Node3D).position.x,(z[0] as Node3D).position.z)
		var d := zl.distance_to(lp)
		if d < dz:
			dz = d
			near_z = world(zl)
		if String(z[2]) == "brute" and d < db:
			db = d
			near_b = world(zl)
	var near_t := near_z
	var dt := 1e9
	for t in trapped:
		if not bool(t[2]) and (t[1] as Vector2).distance_to(lp) < dt:
			dt = (t[1] as Vector2).distance_to(lp)
			near_t = world(t[1])
	var np := players_here()
	return [
		{"n":"Cure the infected with the cure gun (%d/%d)" % [mini(cured,Q_CURE),Q_CURE],"pos":near_z,"done":cured >= Q_CURE},
		{"n":"Rescue the trapped people (%d/%d)" % [mini(rescued,Q_RESCUE),Q_RESCUE],"pos":near_t,"done":rescued >= Q_RESCUE},
		{"n":"Cure the BRUTES, 3 shots each (%d/%d)" % [mini(brutes,Q_BRUTE),Q_BRUTE],"pos":near_b,"done":brutes >= Q_BRUTE},
		{"n":"BOSS: %s (%d/%d players)" % [boss_name(),np,need()],"pos":arena_pos(),"done":boss_day == today()},
	]

# ---------- HUD ----------
func bar(parent: Node, pos: Vector2, size: Vector2, col: Color) -> Array:
	var bg := ColorRect.new()
	bg.color = Color(0,0,0,0.65)
	bg.position = pos
	bg.size = size
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(bg)
	var fill := ColorRect.new()
	fill.position = Vector2(4,4)
	fill.size = size-Vector2(8,8)
	fill.color = col
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bg.add_child(fill)
	return [bg,fill]

func out_label(size: int, col: Color) -> Label:
	var l := Label.new()
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size",size)
	l.add_theme_color_override("font_color",col)
	l.add_theme_color_override("font_outline_color",Color(0,0,0))
	l.add_theme_constant_override("outline_size",8)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l

func build_hud() -> void:
	layer = CanvasLayer.new()
	layer.layer = 56
	g.add_child(layer)
	hurt = ColorRect.new()
	hurt.color = Color(0.9,0.0,0.0,0.0)
	hurt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hurt.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(hurt)
	flash = ColorRect.new()
	flash.color = Color(1,1,1,0.0)
	flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	flash.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(flash)
	title_lbl = out_label(64,Color("ff5a3a"))
	title_lbl.size = Vector2(1100,190)
	title_lbl.add_theme_constant_override("outline_size",18)
	title_lbl.add_theme_constant_override("line_spacing",-6)
	layer.add_child(title_lbl)
	fire_btn = g._button("FIRE\ncure gun",fire)
	fire_btn.add_theme_font_size_override("font_size",22)
	fire_btn.add_theme_stylebox_override("normal",g._panel(Color("12a58a"),22))
	fire_btn.add_theme_stylebox_override("hover",g._panel(Color("18c2a2"),22))
	fire_btn.add_theme_stylebox_override("pressed",g._panel(Color("0c7a66"),22))
	layer.add_child(fire_btn)
	blast_btn = g._button("SPELL",func(): spell(1))
	blast_btn.add_theme_font_size_override("font_size",19)
	layer.add_child(blast_btn)
	spell2_btn = g._button("SPELL",func(): spell(2))
	spell2_btn.add_theme_font_size_override("font_size",19)
	layer.add_child(spell2_btn)
	party_rows.clear()
	for pi in 5:
		var prow := ColorRect.new()
		prow.color = Color(0,0,0,0.62)
		prow.size = Vector2(276,44)
		prow.mouse_filter = Control.MOUSE_FILTER_IGNORE
		prow.visible = false
		layer.add_child(prow)
		var pfill := ColorRect.new()
		pfill.position = Vector2(5,27)
		pfill.size = Vector2(266,12)
		pfill.mouse_filter = Control.MOUSE_FILTER_IGNORE
		prow.add_child(pfill)
		var plab := out_label(17,Color.WHITE)
		plab.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		plab.position = Vector2(6,0)
		plab.size = Vector2(266,26)
		plab.add_theme_constant_override("outline_size",5)
		prow.add_child(plab)
		party_rows.append([prow,pfill,plab])
	leave_btn = g._button("LEAVE",func(): w.go_home())
	leave_btn.add_theme_font_size_override("font_size",17)
	layer.add_child(leave_btn)
	stick_view = Control.new()
	stick_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stick_view.size = Vector2(180,180)
	stick_view.draw.connect(func():
		stick_view.draw_circle(Vector2(90,90),86,Color(0.05,0.12,0.18,0.55))
		stick_view.draw_arc(Vector2(90,90),85,0,TAU,64,Color(0.8,0.94,0.95,0.6),2,true)
		stick_view.draw_circle(Vector2(90,90)+(g.stick as Vector2)*58,32,Color(0.6,0.87,0.88,0.85)))
	layer.add_child(stick_view)
	toast = out_label(21,Color("fff2c0"))
	toast.size = Vector2(900,30)
	layer.add_child(toast)
	call_btn = g._button("CALL PLAYERS",call_help)
	call_btn.add_theme_font_size_override("font_size",17)
	call_btn.add_theme_stylebox_override("normal",g._panel(Color("b8452f"),12))
	layer.add_child(call_btn)
	var hb := bar(layer,Vector2.ZERO,Vector2(340,30),Color("43d65a"))
	hp_bg = hb[0]
	hp_fill = hb[1]
	hp_lbl = out_label(18,Color("ffffff"))
	hp_lbl.size = Vector2(340,30)
	hp_lbl.position = Vector2(0,-1)
	hp_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hp_bg.add_child(hp_lbl)
	var bb := bar(layer,Vector2.ZERO,Vector2(620,30),Color("e5392e"))
	boss_bg = bb[0]
	boss_fill = bb[1]
	boss_lbl = out_label(24,Color("ffb0a0"))
	boss_lbl.size = Vector2(900,32)
	layer.add_child(boss_lbl)
	power_lbl = out_label(22,Color("ffe28a"))
	power_lbl.size = Vector2(900,30)
	layer.add_child(power_lbl)

func hud(p: Vector3) -> void:
	var show: bool = not g.paused and not (g.explore != null and bool(g.explore.on))
	if layer == null:
		build_hud()
	layer.visible = show
	# Boss fight = simple screen. The menu (Back / Esc) brings the normal screen back while it is open.
	simple(b_on and show and not o.active)
	stick_view.visible = simple_on
	toast.visible = simple_on
	leave_btn.visible = simple_on
	if simple_on:
		stick_view.queue_redraw()
		toast.text = String(g.status_label.text) if float(g.toast_time) > 0.0 else ""
	if hurt.color.a > 0.0:
		hurt.color.a = maxf(0.0,hurt.color.a-0.02)
	if flash.color.a > 0.0:
		flash.color.a = maxf(0.0,flash.color.a-0.05)
	title_t = maxf(0.0,title_t-0.016)
	title_lbl.visible = title_t > 0.0
	if title_t > 0.0:
		var vs0: Vector2 = g.get_viewport().get_visible_rect().size
		title_lbl.position = Vector2(vs0.x*0.5-550.0,vs0.y*0.26)
		title_lbl.modulate.a = clampf(title_t*2.0,0.0,1.0)
		title_lbl.pivot_offset = Vector2(550,95)
		var ts := 1.0+0.6*clampf(title_t-2.8,0.0,0.4)
		title_lbl.scale = Vector2(ts,ts)
	# Screen shake and the dark red sky belong to the boss.
	var cam: Camera3D = g.camera
	if shake > 0.0:
		shake = maxf(0.0,shake-0.016)
		cam.h_offset = randf_range(-1.0,1.0)*0.25*minf(shake,1.0)
		cam.v_offset = randf_range(-1.0,1.0)*0.25*minf(shake,1.0)
	elif cam.h_offset != 0.0 or cam.v_offset != 0.0:
		cam.h_offset = 0.0
		cam.v_offset = 0.0
	if not o.active:
		set_sky(move_toward(sky,1.0 if b_on else 0.0,0.01))
	acc += 0.016
	if acc < 0.1:
		return
	acc = 0.0
	var vs: Vector2 = g.get_viewport().get_visible_rect().size
	fire_btn.position = Vector2(vs.x-248.0-14.0-170.0,vs.y-124.0-104.0)
	fire_btn.size = Vector2(170,92)
	fire_btn.visible = not w.busy()
	var rl := role()
	var sn: Array = SPELLS[rl]
	var rcol: Color = g.paris.ROLES[rl]["col"]
	for k in 2:
		var sb: Button = blast_btn if k == 0 else spell2_btn
		sb.size = Vector2(170,56)
		sb.position = Vector2(vs.x-248.0-14.0-170.0,vs.y-124.0-104.0-64.0*float(k+1))
		sb.visible = not w.busy() and String(sn[k]) != ""
		var cdk := float(sp_cd[k])
		sb.text = String(sn[k]) if cdk <= 0.0 else "%s  %d" % [sn[k],int(ceil(cdk))]
		var bc := rcol.darkened(0.2 if int(clk*3.0) % 2 == 0 else 0.35) if cdk <= 0.0 else Color("213d4f")
		sb.add_theme_stylebox_override("normal",g._panel(bc,18))
		sb.add_theme_stylebox_override("hover",g._panel(bc,18))
	# the party: you and the other players in this fight, top left under LEAVE
	var prow_n := 0
	var plist: Array = [["YOU",rl,hp,mhp()]]
	var pids := party.keys()
	pids.sort()
	for pid in pids:
		var pd: Dictionary = party[pid]
		if clk-float(pd["t"]) < 3.5 and plist.size() < party_rows.size():
			plist.append([String(pd["n"]),int(pd["r"]),float(pd["h"]),float(pd["m"])])
	for pi in party_rows.size():
		var prw: Array = party_rows[pi]
		var on_row: bool = simple_on and b_on and pi < plist.size()
		(prw[0] as ColorRect).visible = on_row
		if on_row:
			var pe: Array = plist[pi]
			var pf := clampf(float(pe[2])/maxf(1.0,float(pe[3])),0.0,1.0)
			(prw[0] as ColorRect).position = Vector2(16,74.0+48.0*float(pi))
			(prw[1] as ColorRect).size.x = 266.0*pf
			(prw[1] as ColorRect).color = Color("43d65a") if pf > 0.5 else (Color("e8c23a") if pf > 0.25 else Color("e5392e"))
			(prw[2] as Label).text = "%s  ·  %s  %d/%d" % [String(pe[0]).left(10),String(g.paris.ROLES[int(pe[1])]["n"]),int(pe[2]),int(pe[3])]
			(prw[2] as Label).add_theme_color_override("font_color",(g.paris.ROLES[int(pe[1])]["col"] as Color).lightened(0.5))
		prow_n += 1
	call_btn.position = Vector2(150,172)
	call_btn.size = Vector2(176,38)
	call_btn.visible = not simple_on
	stick_view.position = Vector2(32,vs.y-210.0)
	toast.position = Vector2(vs.x*0.5-450.0,vs.y-150.0)
	leave_btn.position = Vector2(16,16)
	leave_btn.size = Vector2(120,46)
	hp_bg.visible = not o.active and (hp < mhp()-0.5 or b_on)
	hp_bg.position = Vector2(vs.x*0.5-170.0,vs.y-96.0)
	var f := clampf(hp/mhp(),0.0,1.0)
	hp_fill.size.x = 332.0*f
	if hp_lbl != null:
		hp_lbl.text = "%d / %d   LV %d" % [int(ceil(maxf(hp,0.0))),int(mhp()),lvl()]
	hp_fill.color = Color("5ab0ff") if shield_t > 0.0 else (Color("43d65a") if f > 0.5 else (Color("e8c23a") if f > 0.25 else Color("e5392e")))
	boss_bg.visible = b_on
	boss_lbl.visible = b_on
	power_lbl.visible = b_on
	if b_on:
		var by := 14.0 if simple_on else 128.0
		boss_lbl.position = Vector2(vs.x*0.5-450.0,by)
		boss_bg.position = Vector2(vs.x*0.5-310.0,by+34.0)
		power_lbl.position = Vector2(vs.x*0.5-450.0,by+66.0)
		boss_fill.size.x = 612.0*clampf(b_hp/bhp(),0.0,1.0)
		var left := maxi(0,int(BOSS_TIME-b_t))
		boss_lbl.text = "%s   %d:%02d" % [boss_name(),left/60,left % 60]
		var np := players_here()
		if np >= need():
			power_lbl.text = "POWER x%d!  %d players  ·  FIRE!" % [int(POWER),np]
			power_lbl.add_theme_color_override("font_color",Color("8dffb0") if int(clk*4.0) % 2 == 0 else Color("ffe28a"))
		else:
			power_lbl.text = "%d/%d players: too strong alone! Calling all players..." % [np,need()]
			power_lbl.add_theme_color_override("font_color",Color("ffb08a"))

func set_sky(v: float) -> void:
	if is_equal_approx(v,sky):
		return
	sky = v
	if absf(float(g.infect_amt)-v) > 0.004:
		g.infect_amt = v
		g._daynight_apply(true)

# ---------- save ----------
func save_state(file: ConfigFile, sec: String) -> void:
	file.set_value(sec,"cu_day",day)
	file.set_value(sec,"cu_cured",cured)
	file.set_value(sec,"cu_rescued",rescued)
	file.set_value(sec,"cu_brutes",brutes)
	file.set_value(sec,"cu_paid",paid)
	file.set_value(sec,"cu_traps",trap_mask)
	file.set_value(sec,"boss_won",boss_won)
	file.set_value(sec,"boss_day",boss_day)

func load_state(file: ConfigFile, sec: String) -> void:
	day = String(file.get_value(sec,"cu_day",""))
	cured = maxi(0,int(file.get_value(sec,"cu_cured",0)))
	rescued = clampi(int(file.get_value(sec,"cu_rescued",0)),0,Q_RESCUE)
	brutes = maxi(0,int(file.get_value(sec,"cu_brutes",0)))
	paid = int(file.get_value(sec,"cu_paid",0)) & 7
	trap_mask = int(file.get_value(sec,"cu_traps",0)) & ((1 << Q_RESCUE)-1)
	boss_won = bool(file.get_value(sec,"boss_won",false))
	boss_day = String(file.get_value(sec,"boss_day",""))
