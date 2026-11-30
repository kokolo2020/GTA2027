extends RefCounted
# v0.83: THE WORLD EATER, the weekly WORLD RAID on Raid Island (GO menu > Raid Island).
# One health bar (85 million) shared by every player through the online server (docs/raid/raid.sql, rpc raid_hit).
# It never heals; it refills 7 days after the week started. Anyone can hit it at any time, alone or together:
# 5 or more players on the island hit 1.5x harder, 10 or more 2x, 20 or more 3x. No time limit.
# When it dies every raider gets PAY_ALL and the top five by damage get PAY_TOP on top.
# It has its own shape (boss_models.gd), attacks and health bar. Hits are also sent on the online channel ("bz", u=1).

const BossModels := preload("res://boss_models.gd")
const UHP := 85000000.0
const UTIME := 600.0
const ENABLED := true
const RAID_C := Vector3(12000,300,700)   # Raid Island floats far from the city, like the Mystic Sky
const WEEK := 604800.0
const PAY_ALL := 50000
const PAY_TOP := [500000,300000,200000,100000,75000]
const LAVA_BURN := 0.07      # share of your health per second while standing in the moat (you regain 0.04)
const FLUSH := 4.0           # seconds between reports of your damage to the server
const SEND_MAX := 20000      # most damage one report may carry (the server enforces the same cap)
const UNEED := 11
const UPOWER := 20.0
const SHOT := 4.0
const BLAST := 100.0
const GUN_CD := 0.38
const RANGE := 85.0
const NEAR := 150.0          # how close to the Dome a player counts as in the fight
const ENGAGE := 95.0         # it wakes up when a player comes this close
const PAY := 250000
const SCALE := 13.0         # v0.83: gigantic
const HOVER := 3.0            # v0.83.1: down on the arena floor, in plain view
const ATK := ["eruption","rail","shatter","tentacles","eye"]
const ATK_NAMES := {"eruption":"ERUPTION","rail":"VENOM RAIL","shatter":"SHATTER RING","tentacles":"TENTACLE WALL","eye":"VOID EYE"}

var g
var models
var cu                       # helper: the first world's cure.gd (sounds, fireworks, bars)
var invaded := false
var on := false
var hp := UHP
var t := 0.0
var node: Node3D
var light: OmniLight3D
var mets: Array = []         # [ring, ball, Vector3 local, radius]
var atk_i := 0
var pat := ""
var wait := 5.0
var slam := 0.0
var slam_live := false
var phase := 0
var charge := 0.0
var cd := 0.0
var dot_t := 0.0           # v0.78: a Warlock's poison
var dot_dps := 0.0
var dot_acc := 0.0
var pet_cd := 2.0
var php := 100.0
var won_day := ""
var sync := 0.0
var clk := 0.0
var scan := 0.0
var shake := 0.0
var calm := 0.0              # after it pulls back it rests for a while
var force_players := 0       # tests only
var party_t := 0.0
var party_next := 0.0
var rm: StandardMaterial3D
# the shared raid
var pending := 0.0           # your damage not yet reported
var sending := 0.0
var my_dmg := 0.0            # your damage this week
var week_id := ""            # the server's week_start
var week_end := 0.0          # unix time the boss refills
var paid_week := ""          # the last week you were rewarded for
var flush_t := 0.0
var busy := false
var http: HTTPRequest
var http_top: HTTPRequest
var srv := false             # the server has answered at least once
var island: Node3D
var sky_red := false
var lava_t := 0.0
# v0.83 raid music: a slow doom march made in code (drone, war drums, choir, a tolling bell and the old
# "day of wrath" chant on brass). Rendered a little each frame, then looped.
const MSR := 16000
const MQ := 11600            # one beat
const MLEN := 371200         # 8 bars of 4 beats, about 23 s
var mus: AudioStreamPlayer
var m_ev: Array = []
var m_buf := PackedFloat32Array()
var m_bytes := PackedByteArray()
var m_i := 0
var m_pack := -1
var m_radio := false
const LAVA_SHADER := """
shader_type spatial;
render_mode unshaded;
uniform float molten = 0.0;
uniform float tile = 0.09;
varying vec3 wp;
void vertex() { wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz; }
float h(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float n(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h(i), h(i + vec2(1.0, 0.0)), f.x), mix(h(i + vec2(0.0, 1.0)), h(i + vec2(1.0, 1.0)), f.x), f.y);
}
void fragment() {
	vec2 p = wp.xz * tile;
	float a = n(p + vec2(TIME * 0.04, 0.0)) * 0.55 + n(p * 2.3 - vec2(0.0, TIME * 0.06)) * 0.3 + n(p * 5.1 + vec2(TIME * 0.03)) * 0.15;
	float pulse = 0.5 + 0.5 * sin(TIME * 1.7 + a * 9.0);
	vec3 lava = mix(vec3(1.0, 0.22, 0.02), vec3(1.0, 0.78, 0.18), pulse * 0.7 + a * 0.3);
	float veins = 1.0 - smoothstep(0.0, 0.035, abs(a - 0.5));
	veins = max(veins, (1.0 - smoothstep(0.0, 0.02, abs(a - 0.36))) * 0.7);
	vec3 crust = mix(vec3(0.06, 0.045, 0.05), vec3(0.13, 0.08, 0.07), n(p * 7.0));
	vec3 walk = mix(crust, lava, veins * (0.75 + 0.25 * pulse));
	float plates = smoothstep(0.6, 0.66, a);
	vec3 sea = mix(lava, vec3(0.1, 0.04, 0.03), plates * 0.85);
	ALBEDO = mix(walk, sea, molten);
}
"""
var hp_week := 0.0           # offline only: when this local week started
# HUD
var layer: CanvasLayer
var fire_btn: Button
var blast_btn: Button
var leave_btn: Button
var hp_bg: ColorRect
var hp_fill: ColorRect
var boss_bg: ColorRect
var boss_fill: ColorRect
var boss_lbl: Label
var power_lbl: Label
var hint_lbl: Label
var hurt: ColorRect
var title_lbl: Label
var toast: Label
var stick_view: Control
var title_t := 0.0
var simple_on := false
var hidden: Array = []
var hud_acc := 0.0

func _init(main) -> void:
	g = main

func today() -> String:
	return Time.get_date_string_from_system()

func centre() -> Vector3:
	return RAID_C

func helper() -> bool:
	if cu != null:
		return true
	if g.paris != null and g.paris.list.size() > 0:
		cu = g.paris.list[0].cu
		return true
	return false

func near_dome(p: Vector3) -> bool:
	var c := centre()
	return Vector2(p.x-c.x,p.z-c.z).length() < NEAR and absf(p.y-c.y) < 90.0

func players_here() -> int:
	if force_players > 0:
		return force_players
	var n := 1
	var now := Time.get_ticks_msec()/1000.0
	for id in g.online_peers:
		var peer: Dictionary = g.online_peers[id]
		if now-float(peer.get("seen",0.0)) < 8.0 and near_dome(peer.get("target",Vector3(0,999,0))):
			n += 1
	return n

func power() -> float:
	var n := players_here()
	return 3.0 if n >= 20 else (2.0 if n >= 10 else (1.5 if n >= 5 else 1.0))

func pmax() -> float:
	return cu.mhp() if helper() else 100.0

func lvl_mult() -> float:
	return cu.dmg_mult() if helper() else 1.0

static func num(v: float) -> String:
	if v >= 1000000.0:
		return "%.2fM" % (v/1000000.0)
	if v >= 1000.0:
		return "%.1fK" % (v/1000.0)
	return str(int(v))

func left_text() -> String:
	var s := maxf(0.0,week_end-Time.get_unix_time_from_system())
	if week_end <= 0.0:
		return "7 days"
	if s >= 86400.0:
		return "%dd %dh" % [int(s/86400.0),int(fmod(s,86400.0)/3600.0)]
	return "%dh %dm" % [int(s/3600.0),int(fmod(s,3600.0)/60.0)]

# ---------- Raid Island ----------
func spawn_pos() -> Vector3:
	return RAID_C+Vector3(0,1.3,62.0)

func at_raid() -> bool:
	if g.player == null:
		return false
	var p: Vector3 = g.player.position
	return Vector2(p.x-RAID_C.x,p.z-RAID_C.z).length() < 400.0 and absf(p.y-RAID_C.y) < 140.0

func go_raid() -> void:
	if g.player == null or g.paris == null or g.paris.list.is_empty():
		return
	if at_raid():
		on = false
		g.paris.go_portal()
		return
	build_island()
	g.paris.list[0].move_player(spawn_pos())
	g.player.rotation.y = 0.0
	g._show_toast("RAID ISLAND. THE WORLD EATER has %s health left this week. Every hit by every player counts. Walk in and fight!" % num(hp))
	g._refresh_hud()

func lava_mat(molten: float, tile: float) -> ShaderMaterial:
	var sh := Shader.new()
	sh.code = LAVA_SHADER
	var m := ShaderMaterial.new()
	m.shader = sh
	m.set_shader_parameter("molten",molten)
	m.set_shader_parameter("tile",tile)
	return m

func flat_disc(radius: float, y: float, mat: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = radius
	cm.bottom_radius = radius
	cm.height = 0.1
	cm.radial_segments = 56
	cm.rings = 0
	mi.mesh = cm
	mi.material_override = mat
	mi.position = Vector3(0,y,0)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	island.add_child(mi)
	return mi

func build_island() -> void:
	# v0.83: a volcano top. A cracked, glowing crust to fight on, a moat of lava round it, a sea of lava
	# far below, black rock spikes, fire vents, drifting embers and a red sky.
	if island != null and is_instance_valid(island):
		return
	island = Node3D.new()
	island.name = "RaidIsland"
	island.position = RAID_C
	g.add_child(island)
	g._hm(island,Vector3(0,-2.0,0),Vector3(178,4.0,178),Color("15100f"),true)
	g._hm(island,Vector3(0,-12.0,0),Vector3(140,16.0,140),Color("0f0b0b"))
	g._hm(island,Vector3(0,-28.0,0),Vector3(90,16.0,90),Color("0a0808"))
	flat_disc(86.0,0.05,lava_mat(1.0,0.07))			# the moat of lava
	flat_disc(58.0,0.09,lava_mat(0.0,0.11))			# the crust you fight on
	var sea := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(1400,1400)
	sea.mesh = pm
	sea.material_override = lava_mat(1.0,0.012)
	sea.position = Vector3(0,-34.0,0)
	sea.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	island.add_child(sea)
	var hot: StandardMaterial3D = g._fc_glow(Color("ff6a1a"))
	for rr: float in [58.0,36.0]:
		var ring := MeshInstance3D.new()
		ring.mesh = g._fc_torus(rr-0.3,rr)
		ring.material_override = hot
		ring.scale = Vector3(1,0.12,1)
		ring.position = Vector3(0,0.17,0)
		island.add_child(ring)
	# the stone bridge you arrive on
	g._hm(island,Vector3(0,0.12,72.0),Vector3(9.0,0.3,30.0),Color("1c1614"),false)
	var rng := RandomNumberGenerator.new()
	rng.seed = 8383
	for k in 34:
		var a := float(k)*TAU/34.0
		if absf(sin(a)) < 0.36 and cos(a) > 0.0:
			continue
		var r := rng.randf_range(63.0,84.0)
		var h := rng.randf_range(5.0,22.0)
		var w := rng.randf_range(3.5,7.5)
		var sp: MeshInstance3D = g._hm(island,Vector3(sin(a)*r,h*0.5-0.5,cos(a)*r),Vector3(w,h,w*rng.randf_range(0.7,1.2)),Color("1c1311").lightened(rng.randf_range(0.0,0.06)),true,rng.randf()*TAU)
		sp.rotation.x = rng.randf_range(-0.16,0.16)
		sp.rotation.z = rng.randf_range(-0.16,0.16)
		if k % 4 == 0:
			# a fire vent: a glowing column and a hot light
			var vent: MeshInstance3D = g._hm(island,Vector3(sin(a)*(r-7.0),2.2,cos(a)*(r-7.0)),Vector3(1.3,4.4,1.3),Color("ff7a1f"),false,rng.randf()*TAU)
			vent.material_override = hot
			var cl := OmniLight3D.new()
			cl.light_color = Color("ff5a1a")
			cl.light_energy = 2.4
			cl.omni_range = 34.0
			cl.shadow_enabled = false
			cl.position = Vector3(sin(a)*(r-7.0),5.0,cos(a)*(r-7.0))
			island.add_child(cl)
	var under := OmniLight3D.new()
	under.light_color = Color("ff4a12")
	under.light_energy = 3.0
	under.omni_range = 90.0
	under.shadow_enabled = false
	under.position = Vector3(0,6.0,0)
	island.add_child(under)
	# embers drifting up over the whole island
	var em := CPUParticles3D.new()
	em.amount = 150
	em.lifetime = 5.0
	em.preprocess = 5.0
	em.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	em.emission_box_extents = Vector3(84,0.5,84)
	em.direction = Vector3(0,1,0)
	em.spread = 25.0
	em.gravity = Vector3(0,0.8,0)
	em.initial_velocity_min = 2.0
	em.initial_velocity_max = 6.0
	em.scale_amount_min = 0.5
	em.scale_amount_max = 1.4
	var emm := SphereMesh.new()
	emm.radius = 0.12
	emm.height = 0.24
	emm.radial_segments = 5
	emm.rings = 2
	emm.material = g._fc_glow(Color("ffb02e"))
	em.mesh = emm
	em.position = Vector3(0,0.5,0)
	em.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	island.add_child(em)
	var pad := MeshInstance3D.new()
	pad.mesh = g._fc_torus(2.6,3.2)
	pad.material_override = g._fc_glow(Color("6ad8ff"))
	pad.scale = Vector3(1,0.2,1)
	pad.position = Vector3(0,0.34,62.0)
	island.add_child(pad)
	var lb := Label3D.new()
	lb.text = "RAID ISLAND  ·  THE WORLD EATER\nTap LEAVE (top left) to go back"
	lb.font_size = 40
	lb.pixel_size = 0.011
	lb.modulate = Color("ffd9b0")
	lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb.position = Vector3(0,5.0,80.0)
	island.add_child(lb)

func in_lava(p: Vector3) -> bool:
	# The moat between the crust (58 m) and the rim (86 m); the arrival bridge is safe.
	var c := RAID_C
	var d := Vector2(p.x-c.x,p.z-c.z).length()
	if d < 58.5 or d > 86.0 or p.y > c.y+1.8:
		return false
	return not (absf(p.x-c.x) < 4.5 and p.z > c.z)

func music_add(kind: int, s0: int, n: int, f: float, vol: float) -> void:
	# long notes are cut into beats so one frame never renders more than a beat of sound
	var k := 0
	while k < n:
		var seg := mini(MQ,n-k)
		m_ev.append([kind,s0+k,seg,f,vol,s0,n])
		k += seg

func music_score() -> void:
	m_buf.resize(MLEN)
	m_buf.fill(0.0)
	m_ev.clear()
	m_i = 0
	m_pack = -1
	var e16 := 2900
	var low := [36.71,36.71,49.0,55.0]
	var chords := [[146.83,174.61,220.0],[116.54,146.83,174.61],[98.0,116.54,146.83],[110.0,138.59,164.81]]
	var chant := [349.23,329.63,349.23,293.66,329.63,261.63,293.66,293.66]
	for c in 4:
		var s0 := c*8*MQ
		music_add(0,s0,8*MQ,float(low[c]),0.5)
		for note in chords[c]:
			music_add(2,s0,8*MQ,float(note),0.1)
		music_add(4,s0,3*MQ,146.83,0.3)
	for bar in 8:
		var hits: Array = [0,6,8,14] if bar < 4 else [0,3,6,8,10,12,14,15]
		for h: int in hits:
			music_add(1,bar*4*MQ+h*e16,8000,0.0,(0.85 if h == 0 else 0.5))
	for q in 8:
		music_add(3,q*2*MQ,2*MQ,float(chant[q])*0.5,0.16)
		music_add(3,(8+q)*2*MQ,2*MQ,float(chant[q]),0.2)
	music_add(5,8*MQ,8*MQ,0.0,0.12)
	music_add(5,24*MQ,8*MQ,0.0,0.22)

func music_step(budget_ms: int) -> void:
	if m_ev.is_empty() and m_pack < 0:
		return
	var t0 := Time.get_ticks_msec()
	var inv := 1.0/float(MSR)
	while m_i < m_ev.size():
		var ev: Array = m_ev[m_i]
		var kind: int = ev[0]
		var s0: int = ev[1]
		var n: int = ev[2]
		var f: float = ev[3]
		var vol: float = ev[4]
		var org: int = ev[5]
		var dur := float(int(ev[6]))*inv
		for i in n:
			var ta := float(s0+i-org)*inv
			var ph := TAU*f*ta
			var v := 0.0
			match kind:
				0:
					v = (sin(ph)+0.6*sin(ph*2.0)+0.35*sin(ph*3.0))*(0.8+0.2*sin(TAU*0.9*ta))*minf(ta*4.0,1.0)*minf((dur-ta)*4.0,1.0)
				1:
					v = (sin(TAU*(50.0*ta+5.0*(1.0-exp(-ta*16.0))))*exp(-ta*5.5)+(randf()*2.0-1.0)*0.35*exp(-ta*28.0))*minf((dur-ta)*20.0,1.0)
				2:
					v = (sin(ph)+sin(ph*1.007)+0.45*sin(ph*2.0)+0.2*sin(ph*3.0))*(1.0+0.12*sin(TAU*5.0*ta))*minf(ta*1.5,1.0)*minf((dur-ta)*2.0,1.0)
				3:
					v = (sin(ph)+0.5*sin(ph*2.0)+0.33*sin(ph*3.0)+0.25*sin(ph*4.0))*minf(ta*25.0,1.0)*exp(-ta*1.1)*minf((dur-ta)*10.0,1.0)
				4:
					v = (sin(ph)*exp(-ta*1.2)+0.6*sin(ph*2.0)*exp(-ta*1.8)+0.45*sin(ph*2.76)*exp(-ta*2.6)+0.25*sin(ph*5.4)*exp(-ta*4.0))*minf((dur-ta)*10.0,1.0)
				5:
					v = (randf()*2.0-1.0)*pow(ta/dur,2.0)*minf((dur-ta)*30.0,1.0)
			m_buf[(s0+i) % MLEN] += v*vol
		m_i += 1
		if Time.get_ticks_msec()-t0 >= budget_ms:
			return
	if m_pack < 0:
		m_pack = 0
		m_bytes.resize(MLEN*2)
	while m_pack < MLEN:
		var end := mini(MLEN,m_pack+12000)
		for i in range(m_pack,end):
			m_bytes.encode_s16(i*2,int(tanh(m_buf[i]*0.6)*30000.0))
		m_pack = end
		if Time.get_ticks_msec()-t0 >= budget_ms:
			return
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = MSR
	wav.stereo = false
	wav.data = m_bytes
	wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wav.loop_begin = 0
	wav.loop_end = MLEN
	g.set_meta("raid_music",wav)
	m_ev.clear()
	m_buf = PackedFloat32Array()
	m_bytes = PackedByteArray()
	m_pack = -1

func music_tick() -> void:
	if g.paris.dry or "--smoke-test" in OS.get_cmdline_user_args():
		return
	if not g.has_meta("raid_music"):
		if m_ev.is_empty() and m_pack < 0:
			music_score()
		music_step(5)
		return
	if hp <= 0.0:
		music_stop()
		return
	if mus == null or not is_instance_valid(mus):
		mus = AudioStreamPlayer.new()
		mus.volume_db = -5.0
		g.add_child(mus)
	if not mus.playing:
		mus.stream = g.get_meta("raid_music")
		mus.play()
		if g.radio_player != null and is_instance_valid(g.radio_player) and not g.radio_player.stream_paused:
			g.radio_player.stream_paused = true
			m_radio = true
	mus.pitch_scale = 1.07 if hp < UHP*0.25 else 1.0

func music_stop() -> void:
	if mus != null and is_instance_valid(mus) and mus.playing:
		mus.stop()
	if m_radio and g.radio_player != null and is_instance_valid(g.radio_player):
		g.radio_player.stream_paused = false
	m_radio = false

func red_sky(v: bool) -> void:
	# The same dark red sky the infected cities use.
	if v == sky_red:
		return
	sky_red = v
	g.infect_amt = 1.0 if v else 0.0
	g.raid_dark = 1.0 if v else 0.0
	g._daynight_apply(true)

func four_done() -> bool:
	if g.paris == null or g.paris.list.size() < 4:
		return false
	for w in g.paris.list:
		if not (bool(w.cu.boss_won) and String(w.cu.boss_day) == today()):
			return false
	return true

func send(payload: Dictionary) -> void:
	payload["u"] = 1
	payload["w"] = 0
	g._online_event_send("bz",payload)

# ---------- appearing ----------
func summon(mine: bool) -> void:
	if invaded or won_day == today():
		return
	invaded = true
	on = false
	hp = UHP
	t = 0.0
	phase = 0
	atk_i = 0
	charge = 0.0
	php = 100.0
	if mine:
		send({"a":"summon"})
	g._show_toast("THE WORLD EATER is invading the HARBOR DOME! It needs %d players. Go to the Dome and fight it!" % UNEED)
	g._feed_add("THE WORLD EATER is invading Harbor Dome! It needs %d players." % UNEED,"")
	title_t = 4.0
	if title_lbl != null:
		title_lbl.text = "THE WORLD EATER\nINVADES THE HARBOR DOME"
	if helper():
		cu.roar()

func build_node() -> void:
	if node != null and is_instance_valid(node):
		return
	if models == null:
		models = BossModels.new(g)
	node = models.build("ultimate")
	node.scale = Vector3(SCALE,SCALE,SCALE)
	var c := centre()
	node.position = c+Vector3(0,HOVER,0)
	g.add_child(node)
	var lb := Label3D.new()
	lb.text = "THE WORLD EATER"
	lb.font_size = 40
	lb.pixel_size = 0.01
	lb.modulate = Color("d9c2ff")
	lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb.no_depth_test = true
	lb.position = Vector3(0,6.2,0)
	node.add_child(lb)
	light = OmniLight3D.new()
	light.light_color = Color("8a4aff")
	light.light_energy = 4.0
	light.omni_range = 60.0
	light.shadow_enabled = false
	light.position = Vector3(0,2.9,0)
	node.add_child(light)
	if rm == null:
		rm = StandardMaterial3D.new()
		rm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		rm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		rm.albedo_color = Color(0.62,0.35,1.0,0.85)
	for k in 12:
		var mr := MeshInstance3D.new()
		mr.mesh = g._fc_torus(2.3,2.7)
		mr.material_override = rm
		mr.visible = false
		g.add_child(mr)
		var ball: MeshInstance3D = g._fc_part(g,g._bsph(1.0),Vector3.ZERO,g._fc_glow(Color("b68aff")))
		ball.visible = false
		mets.append([mr,ball,Vector3.ZERO,3.2])

func free_node() -> void:
	if node != null and is_instance_valid(node):
		node.queue_free()
	node = null
	light = null
	for m in mets:
		for q in 2:
			if is_instance_valid(m[q]):
				(m[q] as Node).queue_free()
	mets.clear()
	slam_live = false

# ---------- every frame ----------
func tick(delta: float) -> void:
	if not ENABLED:
		hud_hide()
		return
	if g.player == null or not helper():
		return
	clk += delta
	party_tick(delta)
	var here := at_raid()
	net_tick(delta,here)
	if not here:
		hud_hide()
		if node != null:
			free_node()
		on = false
		red_sky(false)
		music_stop()
		return
	red_sky(true)
	music_tick()
	var p: Vector3 = g.player.position
	var c := centre()
	var d := Vector2(p.x-c.x,p.z-c.z).length()
	build_island()
	if p.y < c.y-25.0:
		g.paris.list[0].move_player(spawn_pos())
		php = pmax()
		return
	invaded = hp > 0.0
	if hp <= 0.0:
		on = false
		if node != null and party_t <= 0.0:
			free_node()
		hud(p,d)
		return
	build_node()
	if node == null or not is_instance_valid(node):
		hud(p,d)
		return
	if not on and d < ENGAGE and not g.paused:
		engage(hp,0.0,true)
	if on:
		lava_t = maxf(0.0,lava_t-delta)
		if in_lava(p):
			php -= pmax()*LAVA_BURN*delta
			if lava_t <= 0.0:
				lava_t = 3.0
				g._show_toast("The lava burns! Get back on the dark crust.")
		fight_tick(delta,p)
	else:
		models.animate(node,clk,0.6)
		var k := clk*0.12
		node.position = c+Vector3(cos(k)*10.0,HOVER+1.6*sin(clk*1.1),sin(k*1.3)*10.0)
		node.rotation.y = lerp_angle(node.rotation.y,atan2(p.x-node.position.x,p.z-node.position.z),minf(1.0,1.5*delta))
	hud(p,d)

# ---------- the shared health bar (server) ----------
func net_tick(delta: float, here: bool) -> void:
	if g.paris.dry or "--smoke-test" in OS.get_cmdline_user_args():
		return
	if not g._online_load_config():
		# No server: a local week, so the raid still works offline.
		var now := Time.get_unix_time_from_system()
		if hp_week <= 0.0 or now-hp_week > WEEK:
			hp_week = now
			hp = UHP
			my_dmg = 0.0
		week_end = hp_week+WEEK
		week_id = "local-%d" % int(hp_week)
		pending = 0.0
		return
	flush_t -= delta
	if busy or flush_t > 0.0:
		return
	if not here and pending < 1.0 and srv:
		flush_t = 30.0
		return
	if http == null:
		http = HTTPRequest.new()
		http.timeout = 12.0
		g.add_child(http)
		http.request_completed.connect(_on_hit)
	sending = minf(pending,float(SEND_MAX))
	var body := JSON.stringify({"p_id":String(g._uid()),"p_name":String(g._online_clean_name(g._my_name())),"p_dmg":int(sending)})
	if http.request(g._lb_url("rpc/raid_hit"),g._lb_headers(),HTTPClient.METHOD_POST,body) == OK:
		busy = true
		flush_t = FLUSH if here else 30.0
	else:
		flush_t = 10.0

func _on_hit(_result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	busy = false
	if code < 200 or code >= 300:
		flush_t = 15.0
		return
	var data = JSON.parse_string(body.get_string_from_utf8())
	if not (data is Array) or (data as Array).is_empty() or not ((data as Array)[0] is Dictionary):
		return
	var r: Dictionary = (data as Array)[0]
	pending = maxf(0.0,pending-float(int(sending)))
	sending = 0.0
	srv = true
	var wk := String(r.get("wk",""))
	if wk != week_id:
		week_id = wk
		week_end = float(Time.get_unix_time_from_datetime_string(wk.substr(0,19)))+WEEK
	my_dmg = float(r.get("my_dmg",0))+pending
	var was := hp
	hp = clampf(float(r.get("cur_hp",UHP))-pending,0.0,UHP)
	if float(r.get("cur_hp",1)) <= 0.0:
		hp = 0.0
		if on:
			win()
		elif was > 0.0 or paid_week != week_id:
			reward()

func reward() -> void:
	# The boss is dead this week: pay once, and ask the server who the top five were.
	if my_dmg <= 0.0 or paid_week == week_id or week_id == "":
		return
	paid_week = week_id
	g.cash += PAY_ALL
	g._show_toast("THE WORLD EATER IS DEFEATED! You were one of the raiders: +%s. Checking the top five..." % g._money(PAY_ALL))
	g._feed_add("THE WORLD EATER was defeated! Every raider gets %s." % g._money(PAY_ALL),"")
	if not g.paris.dry:
		g._save_progress()
	if week_id.begins_with("local") or g.paris.dry or not g._online_load_config():
		top_pay(0)
		return
	if http_top == null:
		http_top = HTTPRequest.new()
		http_top.timeout = 12.0
		g.add_child(http_top)
		http_top.request_completed.connect(_on_top)
	http_top.request(g._lb_url("raid_damage?select=player_id,name,dmg&week_start=eq.%s&order=dmg.desc&limit=5" % week_id.uri_encode()),g._lb_headers())

func _on_top(_result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	if code < 200 or code >= 300:
		return
	var data = JSON.parse_string(body.get_string_from_utf8())
	if not (data is Array):
		return
	var names: Array = []
	var mine := -1
	for i in (data as Array).size():
		var row = (data as Array)[i]
		if row is Dictionary:
			names.append("%d. %s %s" % [i+1,String(row.get("name","?")),num(float(row.get("dmg",0)))])
			if String(row.get("player_id","")) == String(g._uid()):
				mine = i
	if mine >= 0:
		top_pay(mine)
	if not names.is_empty():
		g._feed_add("Raid top five: "+"  ".join(names),"")

func top_pay(rank: int) -> void:
	if rank < 0 or rank >= PAY_TOP.size():
		return
	g.cash += int(PAY_TOP[rank])
	g._show_toast("RAID TOP FIVE: you were number %d by damage! +%s" % [rank+1,g._money(int(PAY_TOP[rank]))])
	g.toast_time = 10.0
	if not g.paris.dry:
		g._save_progress()

func engage(start_hp: float, elapsed: float, mine: bool) -> void:
	if on or hp <= 0.0:
		return
	on = true
	if start_hp > 0.0:
		hp = minf(hp,start_hp)
	t = elapsed
	wait = 4.0
	slam_live = false
	atk_i = 0
	php = pmax()
	charge = 0.0
	phase = mini(3,int((1.0-clampf(hp/UHP,0.0,1.0))*4.0))
	shake = 2.0
	if mine:
		send({"a":"start","hp":int(hp),"e":int(t)})
	title_t = 3.5
	if title_lbl != null:
		title_lbl.text = "THE WORLD EATER\nWORLD RAID"
	if helper():
		cu.roar()
	g._show_toast("WORLD RAID! Every hit counts for everyone, all week. 5 players: x1.5, 10: x2, 20: x3. Stay out of the purple rings!")

func fight_tick(delta: float, p: Vector3) -> void:
	t += delta
	var c := centre()
	var k := t*(0.2+0.06*float(phase))
	var np := c+Vector3(cos(k)*18.0,HOVER+2.2*sin(t*1.3),sin(k*1.3)*18.0)
	node.position = np
	node.rotation.y = lerp_angle(node.rotation.y,atan2(p.x-np.x,p.z-np.z),minf(1.0,2.5*delta))
	models.animate(node,t,1.0+0.35*float(phase))
	if light != null:
		light.light_energy = move_toward(light.light_energy,4.0+1.5*sin(t*4.0)+float(phase),delta*10.0)
	var np2 := mini(3,int((1.0-clampf(hp/UHP,0.0,1.0))*4.0))
	if np2 > phase:
		phase = np2
		shake = 1.4
		title_t = 2.6
		if title_lbl != null:
			title_lbl.text = ["","THE WORLD EATER\nGROWS ANGRY","THE WORLD EATER\nDOUBLE ATTACKS!","THE WORLD EATER\nFINAL RAGE!"][phase]
		if helper():
			cu.roar()
	# every few seconds an attack: purple rings show where, then they explode
	if not slam_live:
		wait -= delta
		if wait <= 0.0:
			start_attack(p,np)
	else:
		slam -= delta
		for m in mets:
			if (m[1] as MeshInstance3D).visible:
				var tp: Vector3 = m[2]
				(m[1] as MeshInstance3D).position = tp+Vector3(5.0,34.0,0)*clampf(slam/2.0,0.0,1.0)+Vector3(0,1.0,0)
				var s := 1.0+0.12*sin(t*18.0)
				var r := float(m[3])/2.5
				(m[0] as MeshInstance3D).scale = Vector3(r*s,1.0,r*s)
		if slam <= 0.0:
			resolve(p)
	# v0.78: only a Healer heals in a boss fight. A Warlock's poison burns, a pet (Mage, Warlock, Hunter) bites.
	if php < pmax() and rl() == 2:
		php = minf(pmax(),php+pmax()*0.04*delta)
	if dot_t > 0.0:
		dot_t -= delta
		dot_acc += dot_dps*delta
		if dot_acc >= 8.0:
			hit(dot_acc,true)
			dot_acc = 0.0
	if [0,4,5].has(rl()) and g.pet_on > 0 and g.pet_node != null and is_instance_valid(g.pet_node):
		pet_cd -= delta
		if pet_cd <= 0.0:
			pet_cd = 1.5 if rl() == 5 else 2.5
			hit(20.0*(3.0 if rl() == 5 else 1.0)*lvl_mult()*power(),true)
			g._quick_fx(node.position+Vector3(randf_range(-4.0,4.0),randf_range(-3.0,3.0),randf_range(-4.0,4.0)))
	sync += delta
	if sync > 2.0:
		sync = 0.0
		send({"a":"st","hp":int(hp),"e":int(t)})
	if php <= 0.0:
		php = pmax()
		g.paris.list[0].move_player(spawn_pos())
		g._show_toast("THE WORLD EATER knocked you out! You wake up at the edge of Raid Island. Run back in!")

func start_attack(p: Vector3, bp3: Vector3) -> void:
	pat = String(ATK[atk_i % ATK.size()])
	var you := Vector3(p.x,p.y-0.7,p.z)
	var bpos := Vector3(bp3.x,you.y,bp3.z)
	var to_me := you-bpos
	to_me.y = 0.0
	var dir := to_me.normalized() if to_me.length() > 0.5 else Vector3(1,0,0)
	var side := Vector3(-dir.z,0,dir.x)
	for k in mets.size():
		var at := you
		var rad := 3.4
		var used := true
		match pat:
			"rail":
				at = you+dir*(float(k)-5.5)*4.4
			"shatter":
				at = bpos+Vector3(cos(float(k)*TAU/6.0),0,sin(float(k)*TAU/6.0))*9.0 if k < 6 else bpos+Vector3(cos(float(k-6)*TAU/6.0+0.5),0,sin(float(k-6)*TAU/6.0+0.5))*18.0
			"tentacles":
				at = you if k == 0 else (you+Vector3(cos(float(k-1)*TAU/8.0+0.39),0,sin(float(k-1)*TAU/8.0+0.39))*10.0 if k < 9 else you+Vector3(cos(float(k-9)*TAU/3.0),0,sin(float(k-9)*TAU/3.0))*20.0)
			"eye":
				used = k < 6
				rad = 9.0 if k == 0 else 3.4
				at = you if k == 0 else you+Vector3(randf_range(-16.0,16.0),0,randf_range(-16.0,16.0))
			_:
				at = you+Vector3(randf_range(-4.0,4.0),0,randf_range(-4.0,4.0)) if k < 3 else you+Vector3(randf_range(-17.0,17.0),0,randf_range(-17.0,17.0))
		var mt: Array = mets[k]
		mt[2] = at
		mt[3] = rad
		(mt[0] as MeshInstance3D).position = at+Vector3(0,0.15,0)
		(mt[0] as MeshInstance3D).visible = used
		(mt[1] as MeshInstance3D).visible = used
		(mt[1] as MeshInstance3D).scale = Vector3.ONE*(rad/3.4)
	slam = 2.0
	slam_live = true
	title_t = 1.2
	if title_lbl != null:
		title_lbl.text = String(ATK_NAMES[pat])

func resolve(p: Vector3) -> void:
	slam_live = false
	atk_i += 1
	wait = maxf(1.6,3.8-0.6*float(phase))
	if phase >= 2 and atk_i % 2 == 1:
		wait = 0.6
	shake = 0.8
	if helper():
		cu.thud()
	var burned := 0.0
	for m in mets:
		var vis: bool = (m[0] as MeshInstance3D).visible
		(m[0] as MeshInstance3D).visible = false
		(m[1] as MeshInstance3D).visible = false
		if not vis:
			continue
		var at: Vector3 = m[2]
		g._quick_fx(at)
		if Vector2(at.x-p.x,at.z-p.z).length() < float(m[3]):
			burned = maxf(burned,45.0 if float(m[3]) > 5.0 else 26.0)
	if burned > 0.0:
		php -= burned*(0.5 if rl() == 1 else 1.0)
		if hurt != null:
			hurt.color.a = 0.4

func retreat() -> void:
	# Time ran out: it pulls back, healed, and will come again.
	on = false
	slam_live = false
	for m in mets:
		(m[0] as MeshInstance3D).visible = false
		(m[1] as MeshInstance3D).visible = false
	hp = UHP
	calm = 25.0
	g._show_toast("Time's up! THE WORLD EATER pulls back to heal. Bring %d players and try again." % UNEED)
	title_t = 3.0
	if title_lbl != null:
		title_lbl.text = "TIME'S UP!"

# ---------- fighting back ----------
func rl() -> int:
	return int(g.paris.role) if g.paris != null else 0

func fire() -> void:
	if g.player == null or g.paused or cd > 0.0 or not on or node == null:
		return
	cd = GUN_CD
	var p: Vector3 = g.player.position
	if Vector2(p.x-node.position.x,p.z-node.position.z).length() > RANGE:
		g._show_toast("Too far. Get closer to THE WORLD EATER.")
		return
	hit(SHOT*power()*lvl_mult()*(2.0 if rl() == 3 else 1.0),true)
	if rl() == 4:
		dot_t = 4.0
		dot_dps = SHOT*power()*lvl_mult()*1.2
	charge = minf(100.0,charge+5.0)
	g._quick_fx(node.position+Vector3(randf_range(-4.0,4.0),randf_range(-3.0,3.0),randf_range(-4.0,4.0)))

func blast() -> void:
	if g.player == null or g.paused or not on or node == null or charge < 100.0:
		return
	charge = 0.0
	if rl() == 2:
		php = pmax()
		g._show_toast("HEAL WAVE! You are at full health.")
		return
	var bd := BLAST*power()*lvl_mult()*(2.0 if rl() == 3 else 1.0)
	hit(bd,true)
	shake = 0.6
	g._quick_fx(node.position)
	g._show_toast("BLAST! -%d on THE WORLD EATER" % int(bd))

func hit(dmg: float, mine: bool) -> void:
	if not on or dmg <= 0.0 or hp <= 0.0:
		return
	dmg = minf(dmg,hp)
	hp -= dmg
	if mine:
		pending += dmg
		my_dmg += dmg
		send({"a":"hit","d":snappedf(dmg,0.1)})
	if light != null:
		light.light_energy = 8.0
	if hp <= 0.0:
		if mine:
			send({"a":"win"})
			flush_t = 0.0
		win()

func win() -> void:
	if not on:
		return
	on = false
	invaded = false
	slam_live = false
	hp = 0.0
	won_day = today()
	for m in mets:
		(m[0] as MeshInstance3D).visible = false
		(m[1] as MeshInstance3D).visible = false
	if helper():
		cu.fanfare()
	party_t = 14.0
	party_next = 0.0
	title_t = 6.0
	if title_lbl != null:
		title_lbl.text = "VICTORY!\nTHE WORLD EATER IS DEFEATED"
	php = pmax()
	shake = 1.5
	if node != null and is_instance_valid(node):
		var tw: Tween = node.create_tween()
		tw.tween_property(node,"scale",Vector3(0.1,0.1,0.1),2.4)
		tw.parallel().tween_property(node,"rotation:y",node.rotation.y+6.0,2.4)
		tw.tween_callback(free_node)
	reward()

func party_tick(delta: float) -> void:
	if party_t <= 0.0:
		return
	party_t -= delta
	party_next -= delta
	if party_next <= 0.0 and helper():
		party_next = 0.45
		var c := centre()
		var cols := [Color("ffd84a"),Color("ff6aa8"),Color("6ad8ff"),Color("9aff8a"),Color("c28aff")]
		cu.firework(c+Vector3(randf_range(-30.0,30.0),randf_range(14.0,34.0),randf_range(-30.0,30.0)),cols[randi() % cols.size()])

# ---------- online ----------
func net(p: Dictionary) -> void:
	if not ENABLED:
		return
	var a := String(p.get("a",""))
	var rhp := clampf(float(p.get("hp",0.0)),0.0,UHP)
	if a == "start" or a == "st":
		if rhp > 0.0:
			hp = minf(hp,rhp)
	elif a == "hit" and on:
		hit(clampf(float(p.get("d",0.0)),0.0,BLAST*12.0),false)
	elif a == "win" and on:
		hp = 0.0
		win()

# ---------- save ----------
func save_state(file: ConfigFile) -> void:
	file.set_value("ultimate","won_day",won_day)
	file.set_value("ultimate","paid_week",paid_week)
	file.set_value("ultimate","hp",hp)
	file.set_value("ultimate","hp_week",hp_week)
	file.set_value("ultimate","my_dmg",my_dmg)
	file.set_value("ultimate","week_id",week_id)
	file.set_value("ultimate","pending",pending)

func load_state(file: ConfigFile) -> void:
	won_day = String(file.get_value("ultimate","won_day",""))
	paid_week = String(file.get_value("ultimate","paid_week",""))
	hp = clampf(float(file.get_value("ultimate","hp",UHP)),0.0,UHP)
	hp_week = float(file.get_value("ultimate","hp_week",0.0))
	my_dmg = maxf(0.0,float(file.get_value("ultimate","my_dmg",0.0)))
	week_id = String(file.get_value("ultimate","week_id",""))
	pending = clampf(float(file.get_value("ultimate","pending",0.0)),0.0,2000000.0)

# ---------- the screen ----------
func bar(parent: Node, size: Vector2, col: Color) -> Array:
	return cu.bar(parent,Vector2.ZERO,size,col)

func build_hud() -> void:
	layer = CanvasLayer.new()
	layer.layer = 57
	g.add_child(layer)
	hurt = ColorRect.new()
	hurt.color = Color(0.9,0.0,0.0,0.0)
	hurt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hurt.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(hurt)
	title_lbl = cu.out_label(64,Color("c28aff"))
	title_lbl.size = Vector2(1300,190)
	title_lbl.add_theme_constant_override("outline_size",18)
	title_lbl.add_theme_constant_override("line_spacing",-6)
	layer.add_child(title_lbl)
	fire_btn = g._button("FIRE\ncure gun",fire)
	fire_btn.add_theme_font_size_override("font_size",22)
	fire_btn.add_theme_stylebox_override("normal",g._panel(Color("7a3aff"),22))
	fire_btn.add_theme_stylebox_override("hover",g._panel(Color("9a5aff"),22))
	fire_btn.add_theme_stylebox_override("pressed",g._panel(Color("5a22c0"),22))
	layer.add_child(fire_btn)
	blast_btn = g._button("BLAST",blast)
	blast_btn.add_theme_font_size_override("font_size",19)
	layer.add_child(blast_btn)
	# v0.83.2: the fight hides the menu, so leaving needs its own button.
	leave_btn = g._button("LEAVE",go_raid)
	leave_btn.add_theme_font_size_override("font_size",20)
	leave_btn.add_theme_stylebox_override("normal",g._panel(Color("3a2a2a"),18))
	leave_btn.add_theme_stylebox_override("hover",g._panel(Color("5a3a3a"),18))
	leave_btn.add_theme_stylebox_override("pressed",g._panel(Color("2a1a1a"),18))
	leave_btn.size = Vector2(150,58)
	leave_btn.position = Vector2(24,24)
	layer.add_child(leave_btn)
	stick_view = Control.new()
	stick_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stick_view.size = Vector2(180,180)
	stick_view.draw.connect(func():
		stick_view.draw_circle(Vector2(90,90),86,Color(0.05,0.12,0.18,0.55))
		stick_view.draw_arc(Vector2(90,90),85,0,TAU,64,Color(0.8,0.94,0.95,0.6),2,true)
		stick_view.draw_circle(Vector2(90,90)+(g.stick as Vector2)*58,32,Color(0.6,0.87,0.88,0.85)))
	layer.add_child(stick_view)
	toast = cu.out_label(21,Color("fff2c0"))
	toast.size = Vector2(900,30)
	layer.add_child(toast)
	var hb := bar(layer,Vector2(340,30),Color("43d65a"))
	hp_bg = hb[0]
	hp_fill = hb[1]
	var bb := bar(layer,Vector2(720,30),Color("a050ff"))
	boss_bg = bb[0]
	boss_fill = bb[1]
	boss_lbl = cu.out_label(24,Color("e0c8ff"))
	boss_lbl.size = Vector2(1000,32)
	layer.add_child(boss_lbl)
	power_lbl = cu.out_label(22,Color("ffe28a"))
	power_lbl.size = Vector2(1000,30)
	layer.add_child(power_lbl)
	hint_lbl = cu.out_label(22,Color("e0c8ff"))
	hint_lbl.size = Vector2(1100,30)
	layer.add_child(hint_lbl)

func simple(v: bool) -> void:
	if v == simple_on:
		return
	simple_on = v
	if v:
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

func hud_hide() -> void:
	if layer != null:
		simple(false)
		layer.visible = false

func hud(p: Vector3, d: float) -> void:
	if layer == null:
		build_hud()
	var show: bool = not g.paused and not (g.explore != null and bool(g.explore.on))
	layer.visible = show
	simple(on and show)
	if shake > 0.0:
		shake = maxf(0.0,shake-0.016)
		var cam: Camera3D = g.camera
		cam.h_offset = randf_range(-1.0,1.0)*0.25*minf(shake,1.0)
		cam.v_offset = randf_range(-1.0,1.0)*0.25*minf(shake,1.0)
	if hurt.color.a > 0.0:
		hurt.color.a = maxf(0.0,hurt.color.a-0.02)
	title_t = maxf(0.0,title_t-0.016)
	title_lbl.visible = title_t > 0.0
	var vs: Vector2 = g.get_viewport().get_visible_rect().size
	if title_t > 0.0:
		title_lbl.position = Vector2(vs.x*0.5-650.0,vs.y*0.24)
		title_lbl.modulate.a = clampf(title_t*2.0,0.0,1.0)
	cd = maxf(0.0,cd-0.016)
	hud_acc += 0.016
	if hud_acc < 0.1:
		return
	hud_acc = 0.0
	stick_view.visible = simple_on
	toast.visible = simple_on
	if simple_on:
		stick_view.queue_redraw()
		toast.text = String(g.status_label.text) if float(g.toast_time) > 0.0 else ""
	stick_view.position = Vector2(32,vs.y-210.0)
	toast.position = Vector2(vs.x*0.5-450.0,vs.y-150.0)
	fire_btn.visible = on
	blast_btn.visible = on
	fire_btn.position = Vector2(vs.x-432.0,vs.y-228.0)
	fire_btn.size = Vector2(170,92)
	blast_btn.position = Vector2(vs.x-432.0,vs.y-292.0)
	blast_btn.size = Vector2(170,56)
	var ready := charge >= 100.0
	blast_btn.text = "⚡ BLAST!" if ready else "BLAST %d%%" % int(charge)
	var bc := (Color("ffb020") if int(clk*4.0) % 2 == 0 else Color("ff6a2a")) if ready else Color("213d4f").lerp(Color("7a4a1c"),charge/100.0)
	blast_btn.add_theme_stylebox_override("normal",g._panel(bc,18))
	blast_btn.add_theme_stylebox_override("hover",g._panel(bc,18))
	hp_bg.visible = on
	hp_bg.position = Vector2(vs.x*0.5-170.0,vs.y-96.0)
	var pf := clampf(php/pmax(),0.0,1.0)
	hp_fill.size.x = 332.0*pf
	hp_fill.color = Color("43d65a") if pf > 0.5 else (Color("e8c23a") if pf > 0.25 else Color("e5392e"))
	boss_bg.visible = on
	boss_lbl.visible = on
	power_lbl.visible = on
	hint_lbl.visible = not on and show
	if not on:
		hint_lbl.position = Vector2(vs.x*0.5-550.0,150.0)
		if hp <= 0.0:
			hint_lbl.text = "THE WORLD EATER is defeated this week  ·  it returns in %s  ·  your damage: %s" % [left_text(),num(my_dmg)]
		else:
			hint_lbl.text = "THE WORLD EATER  ·  %s of %s health left  ·  walk closer to fight  ·  refills in %s" % [num(hp),num(UHP),left_text()]
	if on:
		var by := 14.0 if simple_on else 128.0
		boss_lbl.position = Vector2(vs.x*0.5-500.0,by)
		boss_bg.position = Vector2(vs.x*0.5-360.0,by+34.0)
		power_lbl.position = Vector2(vs.x*0.5-500.0,by+66.0)
		boss_fill.size.x = 712.0*clampf(hp/UHP,0.0,1.0)
		boss_lbl.text = "THE WORLD EATER   %s / %s   ·   refills in %s" % [num(hp),num(UHP),left_text()]
		var n := players_here()
		var pw := power()
		if pw > 1.0:
			power_lbl.text = "RAID POWER x%s!  %d players  ·  your damage this week: %s" % [str(pw),n,num(my_dmg)]
			power_lbl.add_theme_color_override("font_color",Color("8dffb0") if int(clk*4.0) % 2 == 0 else Color("ffe28a"))
		else:
			power_lbl.text = "%d player%s here (5 = x1.5, 10 = x2, 20 = x3)  ·  your damage this week: %s" % [n,"" if n == 1 else "s",num(my_dmg)]
			power_lbl.add_theme_color_override("font_color",Color("ffe28a"))
