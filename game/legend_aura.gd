extends RefCounted
# v0.82: the top level (40) look. Rainbow wings of light on the back, one small star orbiting the character
# and a flat golden sigil under the feet (replaces the v0.77 rings, halo, haze and spark shower).
# Local player only. Cheap enough for the phone: about 40 small unshaded meshes, one light, 12 particles.

const GOLD := Color("ffc93c")
const PALE := Color("fff1b8")
const WING_IN := Color(1.0,1.0,1.0,0.55)
const FOOT_Y := -0.85

var g
var root: Node3D
var wing_r: Node3D
var wing_l: Node3D
var star: Node3D
var sigil: Node3D
var light: OmniLight3D
var trail: CPUParticles3D
var t := 0.0
var flap := 0.0
var move := 0.0
var check_t := 0.0
var ring_hidden := false
var wing_mats: Array = []   # one per feather, top to bottom: a rainbow that slowly drifts
var force := false     # tests

func _init(main) -> void:
	g = main

func is_max() -> bool:
	return force or (g.player != null and g._level() >= g._level_table().size())

func tick(delta: float) -> void:
	if g.player == null:
		return
	check_t -= delta
	if check_t <= 0.0:
		check_t = 1.0
		var want := is_max()
		if want and root == null:
			build()
		if root != null:
			root.visible = want and g.player.visible
	var on := root != null and root.visible
	# Profile switches (v0.82): each part can be turned off.
	var hide_ring: bool = on and g.fx_sigil
	# The sigil takes the place of the plain level ring while it is showing.
	if g.my_ring != null and hide_ring != ring_hidden:
		ring_hidden = hide_ring
		g.my_ring.scale = Vector3(0.001,0.001,0.001) if hide_ring else Vector3(1,0.3,1)
	if not on:
		return
	wing_r.visible = g.fx_wings
	wing_l.visible = g.fx_wings
	star.visible = g.fx_star
	sigil.visible = g.fx_sigil
	t += delta
	for k in wing_mats.size():
		(wing_mats[k] as StandardMaterial3D).albedo_color = Color.from_hsv(fposmod(float(k)*0.14+t*0.07,1.0),0.55,1.0,0.7)
	# Wings: a slow breath when standing, a full beat when moving.
	var v: Vector3 = g.player.velocity
	var moving := Vector2(v.x,v.z).length() > 0.6
	move = move_toward(move,1.0 if moving else 0.0,delta*3.0)
	flap += delta*lerpf(1.8,7.5,move)
	var sweep := 0.5+sin(flap)*lerpf(0.07,0.3,move)
	wing_r.rotation.y = -sweep
	wing_l.rotation.y = sweep
	wing_r.rotation.z = sin(flap*0.5)*0.04
	wing_l.rotation.z = -wing_r.rotation.z
	# The star circles the body, bobbing a little, and spins.
	var a := t*1.7
	star.position = Vector3(cos(a)*0.78,0.25+sin(t*2.3)*0.12,sin(a)*0.78)
	star.rotation.y += delta*3.0
	star.rotation.x += delta*1.3
	sigil.rotation.y += delta*0.5
	var pulse := 1.0+sin(t*2.2)*0.03
	sigil.scale = Vector3(pulse,1,pulse)
	light.light_energy = 0.55+sin(t*2.2)*0.12

func build() -> void:
	root = Node3D.new()
	root.name = "LegendAura"
	g.player.add_child(root)
	# ---- wings of light (the character faces -Z, so the back is +Z)
	var wi := _alpha(WING_IN)
	for k in 6:
		wing_mats.append(_alpha(Color.from_hsv(float(k)*0.14,0.55,1.0,0.7)))
	wing_r = _wing(1.0,wi)
	wing_l = _wing(-1.0,wi)
	# ---- the orbiting star
	star = Node3D.new()
	root.add_child(star)
	var glow: StandardMaterial3D = g._fc_glow(PALE)
	var core := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.07
	sm.height = 0.14
	sm.radial_segments = 8
	sm.rings = 4
	core.mesh = sm
	core.material_override = glow
	core.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	star.add_child(core)
	for ax: Vector3 in [Vector3(0.34,0.035,0.035),Vector3(0.035,0.34,0.035),Vector3(0.035,0.035,0.34)]:
		var ray := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = ax
		ray.mesh = bm
		ray.material_override = glow
		ray.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		star.add_child(ray)
	trail = CPUParticles3D.new()
	trail.amount = 12
	trail.lifetime = 0.55
	trail.local_coords = false
	trail.emission_shape = CPUParticles3D.EMISSION_SHAPE_POINT
	trail.direction = Vector3.ZERO
	trail.spread = 0.0
	trail.gravity = Vector3.ZERO
	trail.initial_velocity_min = 0.0
	trail.initial_velocity_max = 0.0
	trail.scale_amount_min = 0.35
	trail.scale_amount_max = 0.7
	var tm := SphereMesh.new()
	tm.radius = 0.05
	tm.height = 0.1
	tm.radial_segments = 6
	tm.rings = 3
	tm.material = g._fc_glow(GOLD)
	trail.mesh = tm
	trail.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	star.add_child(trail)
	# ---- the sigil on the ground: two thin rings and a five-point star, slowly turning
	sigil = Node3D.new()
	sigil.position = Vector3(0,-0.57,0)   # just above the ground, where the level ring sits
	root.add_child(sigil)
	var gm: StandardMaterial3D = g._fc_glow(GOLD)
	_flat_ring(1.04,1.1,gm)
	_flat_ring(0.56,0.6,gm)
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var pts: Array = []
	for k in 5:
		var ang := float(k)*TAU/5.0
		pts.append(Vector3(sin(ang),0,cos(ang))*1.0)
	for k in 5:
		_line(st,pts[k],pts[(k+2) % 5],0.035)
	var smesh := st.commit()
	var smi := MeshInstance3D.new()
	smi.mesh = smesh
	var lm: StandardMaterial3D = gm.duplicate()
	lm.cull_mode = BaseMaterial3D.CULL_DISABLED
	smi.material_override = lm
	smi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sigil.add_child(smi)
	light = OmniLight3D.new()
	light.light_color = PALE
	light.omni_range = 3.5
	light.position = Vector3(0,0.3,0.4)
	root.add_child(light)

func _alpha(col: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_color = col
	return m

func _wing(side: float, inner: Material) -> Node3D:
	# Six feathers fanned from the shoulder blade, longest on top. The left wing is the right one mirrored.
	var pv := Node3D.new()
	pv.position = Vector3(side*0.1,0.38,0.2)
	pv.scale = Vector3(side,1,1)
	root.add_child(pv)
	for k in 6:
		var f := float(k)/5.0
		var ang := lerpf(1.05,-0.75,f)
		var length := lerpf(1.25,0.5,f)
		var width := lerpf(0.3,0.2,f)
		var fe := _feather(length,width,wing_mats[k])
		fe.rotation.z = ang
		fe.position = Vector3(0,0,0.004*float(k))
		pv.add_child(fe)
		var fi := _feather(length*0.72,width*0.42,inner)
		fi.rotation.z = ang
		fi.position = Vector3(0,0,0.004*float(k)+0.002)
		pv.add_child(fi)
	return pv

func _feather(length: float, width: float, mat: Material) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var a := Vector3(0,0,0)
	var b := Vector3(length*0.45,width*0.5,0)
	var c := Vector3(length,0,0)
	var d := Vector3(length*0.45,-width*0.5,0)
	for p: Vector3 in [a,b,c,a,c,d]:
		st.add_vertex(p)
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

func _flat_ring(inner: float, outer: float, mat: Material) -> void:
	var mi := MeshInstance3D.new()
	mi.mesh = g._fc_torus(inner,outer)
	mi.material_override = mat
	mi.scale = Vector3(1,0.25,1)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sigil.add_child(mi)

func _line(st: SurfaceTool, a: Vector3, b: Vector3, half: float) -> void:
	var dir := (b-a).normalized()
	var n := Vector3(-dir.z,0,dir.x)*half
	for p: Vector3 in [a-n,a+n,b+n,a-n,b+n,b-n]:
		st.add_vertex(p)
