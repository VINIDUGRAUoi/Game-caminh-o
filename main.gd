extends Node3D

const CC = [0x1f4e9c, 0xb3261e, 0xe07b1a, 0x6b7480, 0x2f7d4f, 0xd9d9d9, 0x8a5a2b, 0x1c7c8c]
const CAT = [["fh540", "Volvo FH 540", 0], ["volvo750", "Volvo FH 750", 1250000], ["vw24280", "VW Constellation 24.280", 520000], ["cam3", "Caminhão Especial", 780000]]
const PAL = [-1, 0xc0392b, 0x1f4e9c, 0x2f7d4f, 0xe07b1a, 0x222222, 0xd9d9d9, 0xf2c200]
const CABS = {"fh540": Vector3(0.6, 1.85, 2.1), "volvo750": Vector3(0.6, 1.8, 2.5), "vw24280": Vector3(0.55, 1.2, 2.85), "cam3": Vector3(0.6, 1.6, 2.5)}
const HUBS = {"volvo750": [[2.75, true], [-0.4, false]], "vw24280": [[3.3, true], [-2.1, false], [-3.4, false]], "cam3": [[3.1, true], [0.0, false]]}
const HZS = {"volvo750": 0.2, "vw24280": 3.2, "cam3": -0.3}

var mats = {}
var K = []
var cranes = []
var data = []
var body_mats = []
var own = {"fh540": {"paint": -1, "mo": 0, "fr": 0, "pn": 0}}
var cur = "fh540"
var show_id = "fh540"
var money = 600000.0
var pos = Vector3(4, 0, 182)
var h = PI
var th = PI
var ch = PI
var speed = 0.0
var steer = 0.0
var yaw = 0.0
var cp = 0.3
var zoom = 11.0
var maxs = 28.0
var acc = 1.0
var brk = 1.0
var strg = 1.0
var hz = 1.5
var stage = 0
var prog = 0.0
var jt = 0.0
var hit_cd = 0.0
var started = false
var lobby_in = false
var cab_view = false
var near_shop = false
var touch = false
var pk = Vector3.ZERO
var dp = Vector3.ZERO
var gate = Vector3(4, 0, 162)
var truck
var trailer
var proc
var model = null
var cam
var sun
var cab_mat
var load_mesh
var ring
var shop_ring
var hud
var lp
var lp_box
var touch_ui
var te_btn
var wheels_proc = []
var wheels_mod = []
var glass = []
var glass_proc = []
var driver_nodes = []
var cabn
var steer_wheel
var hand_l
var hand_r
var sh_l
var sh_r
var arm_l
var arm_r
var ly = 0.0
var lpit = 0.0
var tbs = []
var fingers = {}
var tb_on = {}

func _ready():
	randomize()
	touch = DisplayServer.is_touchscreen_available()
	var keys = {"acc": [KEY_W, KEY_UP], "brk": [KEY_S, KEY_DOWN], "left": [KEY_A, KEY_LEFT], "right": [KEY_D, KEY_RIGHT], "hand": [KEY_SPACE], "cam": [KEY_C], "reset": [KEY_R], "enter": [KEY_E]}
	for a in keys:
		InputMap.add_action(a)
		for k in keys[a]:
			var e = InputEventKey.new()
			e.physical_keycode = k
			InputMap.action_add_event(a, e)
	var f = FileAccess.open("res://trucks.json", FileAccess.READ)
	if f:
		data = JSON.parse_string(f.get_as_text())
	if data == null:
		data = []
	load_game()
	unlock_all()
	var env = Environment.new()
	env.background_mode = Environment.BG_SKY
	var sky = Sky.new()
	sky.sky_material = ProceduralSkyMaterial.new()
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.fog_enabled = true
	env.fog_light_color = Color(0.82, 0.9, 0.94)
	env.fog_density = 0.0012
	var we = WorldEnvironment.new()
	we.environment = env
	add_child(we)
	sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, -30, 0)
	sun.shadow_enabled = not touch
	sun.directional_shadow_max_distance = 160.0
	add_child(sun)
	cam = Camera3D.new()
	cam.far = 1500.0
	cam.near = 0.05
	cam.current = true
	add_child(cam)
	build_world()
	build_truck()
	ring = make_ring(0xf2b600)
	shop_ring = make_ring(0x35a7ff)
	shop_ring.position = Vector3(-45, 0, 150)
	build_ui()
	set_truck(cur)
	new_job()
	lobby("home")

# ---------- utilidades ----------
func mat(c):
	if mats.has(c):
		return mats[c]
	var m = StandardMaterial3D.new()
	m.albedo_color = Color.hex((c << 8) | 0xff)
	m.roughness = 0.8
	mats[c] = m
	return m

func box(par, size, c, p, rot = Vector3.ZERO):
	var mi = MeshInstance3D.new()
	var bm = BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = mat(c)
	mi.position = p
	mi.rotation = rot
	par.add_child(mi)
	return mi

func wheel(par, x, y, z, r, w, front = false):
	var st = Node3D.new()
	st.position = Vector3(x, y, z)
	par.add_child(st)
	var sp = Node3D.new()
	st.add_child(sp)
	var m = MeshInstance3D.new()
	var cm = CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r
	cm.height = w
	cm.radial_segments = 14
	cm.rings = 1
	m.mesh = cm
	m.material_override = mat(0x151515)
	m.rotation_degrees = Vector3(0, 0, 90)
	sp.add_child(m)
	for i in 2:
		box(sp, Vector3(w + 0.04, r * 1.3, r * 0.14), 0xb8bcc0, Vector3.ZERO, Vector3(i * PI / 2.0, 0, 0))
	wheels_proc.append({"sp": sp, "st": st if front else null, "r": r})

func glow(c, a):
	var m = StandardMaterial3D.new()
	m.albedo_color = Color(Color.hex((c << 8) | 0xff), a)
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	if a < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	return m

func make_ring(c):
	var n = Node3D.new()
	add_child(n)
	var t = MeshInstance3D.new()
	var tm = TorusMesh.new()
	tm.inner_radius = 5.5
	tm.outer_radius = 6.5
	t.mesh = tm
	t.position.y = 0.15
	t.material_override = glow(c, 1.0)
	n.add_child(t)
	var b = MeshInstance3D.new()
	var cm = CylinderMesh.new()
	cm.top_radius = 6.0
	cm.bottom_radius = 6.0
	cm.height = 30.0
	b.mesh = cm
	b.position.y = 15
	b.material_override = glow(c, 0.2)
	n.add_child(b)
	return n

func fmt(n):
	var s = str(int(n))
	var o = ""
	while s.length() > 3:
		o = "." + s.substr(s.length() - 3) + o
		s = s.substr(0, s.length() - 3)
	return s + o

func fwd(a):
	return Vector3(sin(a), 0, cos(a))

func containers(list, par):
	var mm = MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	var bm = BoxMesh.new()
	bm.size = Vector3(12.2, 2.6, 2.6)
	mm.mesh = bm
	mm.instance_count = list.size()
	for i in list.size():
		mm.set_instance_transform(i, Transform3D(Basis(), list[i][0]))
		mm.set_instance_color(i, Color.hex((list[i][1] << 8) | 0xff))
	var mi = MultiMeshInstance3D.new()
	mi.multimesh = mm
	var m = StandardMaterial3D.new()
	m.vertex_color_use_as_albedo = true
	m.roughness = 0.7
	mi.material_override = m
	par.add_child(mi)

# ---------- mundo ----------
func build_world():
	box(self, Vector3(3000, 0.2, 1930), 0x5f7f45, Vector3(0, -0.15, 895))
	box(self, Vector3(540, 0.1, 270), 0x4a4d50, Vector3(0, -0.05, 65))
	box(self, Vector3(6000, 0.1, 2000), 0x1f6f9a, Vector3(0, -0.3, -1070))
	box(self, Vector3(14, 0.06, 900), 0x3b3e41, Vector3(4, 0.0, 630))
	box(self, Vector3(540, 1, 1), 0x777777, Vector3(0, 0.3, -69.5))
	var lst = []
	for bx in [-128, -62, 62, 128]:
		for bz in [-15, 20, 55, 90, 125]:
			K.append([bx - 27, bx + 27, bz - 10, bz + 10])
			box(self, Vector3(56, 0.1, 22), 0x8d9094, Vector3(bx, 0.03, bz))
			for a in 4:
				for r in 6:
					for l in randi_range(1, 3):
						lst.append([Vector3(bx - 19.5 + a * 13, 1.3 + l * 2.6, bz - 7.5 + r * 3), CC[randi() % CC.size()]])
	containers(lst, self)
	box(self, Vector3(270, 7, 32), 0x8f1d1d, Vector3(0, -3, -90))
	box(self, Vector3(270, 10, 32), 0x22313d, Vector3(0, 5.2, -90))
	box(self, Vector3(16, 24, 26), 0xf5f5f5, Vector3(-122, 22, -90))
	box(self, Vector3(5, 8, 5), 0xb3261e, Vector3(-122, 38, -90))
	var sl = []
	for b in 18:
		for r in 11:
			for l in randi_range(2, 4):
				sl.append([Vector3(-105 + b * 13, 11.3 + l * 2.6, -103.5 + r * 2.7), CC[randi() % CC.size()]])
	containers(sl, self)
	for cx in [-75, -25, 25, 75]:
		sts(cx)
	for s in [-1, 1]:
		box(self, Vector3(1, 3, 270), 0x8a8f94, Vector3(s * 235, 1.5, 65))
		K.append([s * 235 - 1, s * 235 + 1, -70, 200])
	box(self, Vector3(223, 3, 1), 0x8a8f94, Vector3(-123.5, 1.5, 178))
	box(self, Vector3(223, 3, 1), 0x8a8f94, Vector3(123.5, 1.5, 178))
	K.append([-235, -12, 177.5, 178.5])
	K.append([12, 235, 177.5, 178.5])
	box(self, Vector3(2.5, 3, 5), 0xcfd8dc, Vector3(0, 1.5, 170))
	K.append([-1.3, 1.3, 167.5, 172.5])
	for x in [-9, 9]:
		box(self, Vector3(1.2, 6, 1.2), 0xdddddd, Vector3(x, 3, 170))
		K.append([x - 0.6, x + 0.6, 169.4, 170.6])
	box(self, Vector3(20, 0.8, 10), 0xe6e6e6, Vector3(0, 6.2, 170))
	for p in [[-90, 152, 40, 20, 14], [100, 152, 70, 24, 12]]:
		box(self, Vector3(p[2], p[4], p[3]), 0xd6dde2, Vector3(p[0], p[4] / 2.0, p[1]))
		K.append([p[0] - p[2] / 2.0, p[0] + p[2] / 2.0, p[1] - p[3] / 2.0, p[1] + p[3] / 2.0])

func sts(cx):
	var g = Node3D.new()
	g.position.x = cx
	add_child(g)
	for dx in [-8, 8]:
		for zz in [-52, -68]:
			box(g, Vector3(2, 40, 2), 0xd0d6da, Vector3(dx, 20, zz))
			K.append([cx + dx - 1, cx + dx + 1, zz - 1, zz + 1])
		box(g, Vector3(1.6, 2, 18), 0x1f5fa8, Vector3(dx, 40, -60))
	box(g, Vector3(3, 3, 66), 0x1f5fa8, Vector3(0, 44, -73))
	box(g, Vector3(18, 2, 2), 0x1f5fa8, Vector3(0, 40, -52))
	box(g, Vector3(18, 2, 2), 0x1f5fa8, Vector3(0, 40, -68))
	var tr = Node3D.new()
	tr.position.y = 42
	g.add_child(tr)
	box(tr, Vector3(5, 2, 5), 0xf2b600, Vector3.ZERO)
	box(tr, Vector3(12.2, 2.6, 2.6), CC[randi() % CC.size()], Vector3(0, -17.3, 0))
	cranes.append(tr)

# ---------- caminhão ----------
func build_truck():
	truck = Node3D.new()
	add_child(truck)
	trailer = Node3D.new()
	add_child(trailer)
	proc = Node3D.new()
	truck.add_child(proc)
	for x in [-0.9, 0.9]:
		box(proc, Vector3(0.3, 0.4, 6.6), 0x1a1a1a, Vector3(x, 1, 0))
	box(proc, Vector3(2.2, 0.15, 6.6), 0x222222, Vector3(0, 1.2, 0))
	cab_mat = StandardMaterial3D.new()
	cab_mat.albedo_color = Color.hex(0xf2f2f2ff)
	box(proc, Vector3(2.5, 1.9, 2.5), 0xf2f2f2, Vector3(0, 2.2, 2.3)).material_override = cab_mat
	box(proc, Vector3(2.5, 1.7, 1.9), 0xf2f2f2, Vector3(0, 4.0, 1.9)).material_override = cab_mat
	glass_proc.append(box(proc, Vector3(2.54, 1, 1.2), 0x23343f, Vector3(0, 4.0, 2.1)))
	glass_proc.append(box(proc, Vector3(2.3, 1.3, 0.08), 0x23343f, Vector3(0, 3.95, 2.9), Vector3(-0.2, 0, 0)))
	box(proc, Vector3(2.4, 0.5, 1.7), 0xeeeeee, Vector3(0, 5.0, 1.5))
	box(proc, Vector3(2.1, 1.1, 0.1), 0x222222, Vector3(0, 2.1, 3.57))
	box(proc, Vector3(2.0, 0.12, 0.12), 0xc9ced2, Vector3(0, 2.1, 3.62), Vector3(0, 0, 0.6))
	box(proc, Vector3(2.56, 0.22, 2.3), 0x1d4e9e, Vector3(0, 1.75, 2.3))
	box(proc, Vector3(2.6, 0.35, 0.5), 0x333333, Vector3(0, 1.2, 3.75))
	for x in [-0.95, 0.95]:
		box(proc, Vector3(0.45, 0.25, 0.1), 0xfff6c8, Vector3(x, 2.75, 3.57))
		box(proc, Vector3(0.5, 0.05, 0.12), 0xffffff, Vector3(x, 2.95, 3.58))
	for p in [[1.25, 3.0, 1], [-1.25, 3.0, 1], [1.2, -1.2], [-1.2, -1.2], [1.2, -2.5], [-1.2, -2.5]]:
		wheel(proc, p[0], 0.6, p[1], 0.6, 0.42, p.size() > 2)
	box(proc, Vector3(1.7, 0.2, 1.7), 0x333333, Vector3(0, 1.35, -1.5))
	for x in [-1, 1]:
		box(trailer, Vector3(0.25, 0.35, 12.4), 0x2a2a2a, Vector3(x, 1.45, -6.3))
	var z = -1.0
	while z > -12.0:
		box(trailer, Vector3(2.2, 0.18, 0.25), 0x2a2a2a, Vector3(0, 1.4, z))
		z -= 1.5
	for zz in [-9.2, -10.5, -11.8]:
		for x in [1.1, -1.1]:
			wheel(trailer, x, 0.55, zz, 0.55, 0.4)
	load_mesh = box(trailer, Vector3(2.6, 2.6, 12.2), 0x1f4e9c, Vector3(0, 3.05, -6.3))
	load_mesh.visible = false
	build_interior()

func build_model(d):
	var root = Node3D.new()
	var q = d["q"]
	for p in d["parts"]:
		var pr = Marshalls.base64_to_raw(p["p"])
		var ir = Marshalls.base64_to_raw(p["i"])
		var n = pr.size() / 6
		var vs = PackedVector3Array()
		vs.resize(n)
		for i in n:
			vs[i] = Vector3(q[0] + pr.decode_u16(i * 6) / 65535.0 * q[3], q[1] + pr.decode_u16(i * 6 + 2) / 65535.0 * q[4], q[2] + pr.decode_u16(i * 6 + 4) / 65535.0 * q[5])
		var w = int(p["w"])
		var st = SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		var tris = ir.size() / w / 3
		for k in tris:
			var ix = []
			for j in 3:
				ix.append(ir.decode_u16((k * 3 + j) * 2) if w == 2 else ir.decode_u32((k * 3 + j) * 4))
			st.add_vertex(vs[ix[0]])
			st.add_vertex(vs[ix[2]])
			st.add_vertex(vs[ix[1]])
		st.generate_normals()
		var m = StandardMaterial3D.new()
		var col = Color.hex((int(p["c"]) << 8) | 0xff)
		m.albedo_color = col
		m.roughness = 0.6
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		if int(p["t"]) == 1:
			m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			m.albedo_color = Color(col, float(p["o"]))
		if int(p["b"]) == 1:
			body_mats.append([m, col])
		var mi = MeshInstance3D.new()
		mi.mesh = st.commit()
		mi.material_override = m
		if int(p["t"]) == 1:
			glass.append(mi)
		root.add_child(mi)
	return root

func set_truck(id):
	show_id = id
	if model:
		model.queue_free()
		model = null
	body_mats = []
	wheels_mod = []
	glass = glass_proc.duplicate()
	var d = null
	for t in data:
		if t["id"] == id:
			d = t
	proc.visible = (d == null)
	if d:
		model = build_model(d)
		truck.add_child(model)
		add_hubs(model, id)
	hz = HZS.get(id, 1.5)
	cabn.position = CABS.get(id, CABS["fh540"])
	apply_paint()
	apply_upg()

func add_hubs(par, id):
	for hb in HUBS.get(id, []):
		for sx in [-1, 1]:
			var st = Node3D.new()
			st.position = Vector3(sx * 1.22, 0.52, hb[0])
			par.add_child(st)
			var sp = Node3D.new()
			st.add_child(sp)
			for i in 2:
				box(sp, Vector3(0.08, 0.7, 0.09), 0xc9ced2, Vector3.ZERO, Vector3(i * PI / 2.0, 0, 0))
			wheels_mod.append({"sp": sp, "st": st if hb[1] else null, "r": 0.5})

func mk_hand(par, p):
	var m = MeshInstance3D.new()
	var sm = SphereMesh.new()
	sm.radius = 0.06
	sm.height = 0.12
	m.mesh = sm
	m.material_override = mat(0xd9a679)
	m.position = p
	par.add_child(m)
	return m

func mk_arm():
	var a = Node3D.new()
	cabn.add_child(a)
	box(a, Vector3(0.09, 0.09, 1.0), 0x1d4e9e, Vector3(0, 0, -0.5))
	return a

func build_interior():
	cabn = Node3D.new()
	truck.add_child(cabn)
	for sx in [0.0, -1.2]:
		box(cabn, Vector3(0.52, 0.14, 0.55), 0x2f3338, Vector3(sx, -0.08, 0.0))
		box(cabn, Vector3(0.52, 0.75, 0.14), 0x2f3338, Vector3(sx, 0.32, -0.3), Vector3(-0.1, 0, 0))
		box(cabn, Vector3(0.34, 0.2, 0.1), 0x2a2e33, Vector3(sx, 0.8, -0.33))
	box(cabn, Vector3(2.3, 0.05, 2.0), 0x1a1c1e, Vector3(-0.6, -0.52, 0.3))
	box(cabn, Vector3(2.2, 0.32, 0.5), 0x1c1d20, Vector3(-0.6, 0.52, 1.0))
	box(cabn, Vector3(0.55, 0.22, 0.06), 0x0b2a3a, Vector3(0.0, 0.76, 0.78), Vector3(-0.3, 0, 0))
	for sx in [0.14, -0.14]:
		box(cabn, Vector3(0.18, 0.16, 0.5), 0x2a3a55, Vector3(sx, 0.02, 0.28))
	driver_nodes.append(box(cabn, Vector3(0.48, 0.62, 0.26), 0x1d4e9e, Vector3(0, 0.42, -0.12)))
	var hd = MeshInstance3D.new()
	var hm = SphereMesh.new()
	hm.radius = 0.11
	hm.height = 0.22
	hd.mesh = hm
	hd.material_override = mat(0xd9a679)
	hd.position = Vector3(0, 0.88, -0.08)
	cabn.add_child(hd)
	driver_nodes.append(hd)
	var piv = Node3D.new()
	piv.position = Vector3(0, 0.5, 0.62)
	piv.rotation.x = deg_to_rad(-65.0)
	cabn.add_child(piv)
	steer_wheel = Node3D.new()
	piv.add_child(steer_wheel)
	var tm = TorusMesh.new()
	tm.inner_radius = 0.17
	tm.outer_radius = 0.21
	var tmi = MeshInstance3D.new()
	tmi.mesh = tm
	tmi.material_override = mat(0x15161a)
	steer_wheel.add_child(tmi)
	box(steer_wheel, Vector3(0.38, 0.03, 0.05), 0x15161a, Vector3.ZERO)
	box(steer_wheel, Vector3(0.05, 0.03, 0.19), 0x15161a, Vector3(0, 0, 0.1))
	hand_l = mk_hand(steer_wheel, Vector3(0.19, 0, 0))
	hand_r = mk_hand(steer_wheel, Vector3(-0.19, 0, 0))
	sh_l = Node3D.new()
	sh_l.position = Vector3(0.22, 0.62, -0.15)
	cabn.add_child(sh_l)
	sh_r = Node3D.new()
	sh_r.position = Vector3(-0.22, 0.62, -0.15)
	cabn.add_child(sh_r)
	arm_l = mk_arm()
	arm_r = mk_arm()

func update_interior():
	steer_wheel.rotation.y = steer * 3.2
	for a in [[arm_l, sh_l, hand_l], [arm_r, sh_r, hand_r]]:
		var sp = a[1].global_position
		var hp = a[2].global_position
		a[0].global_position = sp
		a[0].scale = Vector3.ONE
		a[0].look_at(hp)
		a[0].scale = Vector3(1, 1, sp.distance_to(hp))

func apply_paint():
	var o = own.get(show_id, null)
	var c = o["paint"] if o else -1
	var col = Color.hex(0xf2f2f2ff) if c < 0 else Color.hex((c << 8) | 0xff)
	cab_mat.albedo_color = col
	for m in body_mats:
		m[0].albedo_color = m[1] if c < 0 else col

func apply_upg():
	var o = own.get(cur, {"mo": 0, "fr": 0, "pn": 0})
	maxs = 28.0 + 3.0 * o["mo"]
	acc = 1.0 + 0.2 * o["mo"]
	brk = 1.0 + 0.25 * o["fr"]
	strg = 1.0 + 0.08 * o["pn"]

# ---------- jogo ----------
func push(p, r):
	for k in K:
		var x1 = k[0] - r
		var x2 = k[1] + r
		var z1 = k[2] - r
		var z2 = k[3] + r
		if p.x > x1 and p.x < x2 and p.z > z1 and p.z < z2:
			var o = [p.x - x1, x2 - p.x, p.z - z1, z2 - p.z]
			var i = o.find(o.min())
			if i == 0:
				p.x = x1
			elif i == 1:
				p.x = x2
			elif i == 2:
				p.z = z1
			else:
				p.z = z2
	return p

func drive(dt):
	var up = Input.is_action_pressed("acc")
	var dn = Input.is_action_pressed("brk")
	var l = 1.0 if Input.is_action_pressed("left") else 0.0
	var r = 1.0 if Input.is_action_pressed("right") else 0.0
	var a = 0.0
	if up:
		a = 14.0 if speed < -0.5 else 5.5 * acc * (1.0 - maxf(0.0, speed) / maxs)
	elif dn:
		a = -14.0 * brk if speed > 0.5 else -4.0
	else:
		a = -signf(speed) * minf(absf(speed) / dt, 1.8)
	if Input.is_action_pressed("hand"):
		a = -signf(speed) * minf(absf(speed) / dt, 16.0)
	speed = clampf(speed + a * dt, -6.0, maxs)
	steer += ((l - r) * 0.55 * strg / (1.0 + absf(speed) * 0.06) - steer) * minf(1.0, dt * 5.0)
	h += speed * tan(steer) / 5.0 * dt
	pos += fwd(h) * speed * dt
	th = h - clampf(h - th, -1.3, 1.3)
	th += speed * sin(h - th) / 10.0 * dt
	var hit = false
	var np = push(pos, 1.6)
	if np != pos:
		pos = np
		hit = true
	var tc = pos - fwd(h) * hz - fwd(th) * 6.0
	var n2 = push(tc, 1.8)
	if n2 != tc:
		pos += n2 - tc
		hit = true
	var rr = pos - fwd(h) * hz - fwd(th) * 11.0
	var n3 = push(rr, 1.6)
	if n3 != rr:
		pos += n3 - rr
		hit = true
	if hit:
		speed *= -0.4
		if hit_cd <= 0.0:
			money = maxf(0.0, money - 1500.0)
			hit_cd = 1.5
	hit_cd -= dt
	pos.z = maxf(-66.0, pos.z)
	if absf(pos.x) < 235.0 and pos.z < 195.0 and absf(speed) * 3.6 > 30.0:
		money = maxf(0.0, money - 150.0 * dt)

func sync_truck():
	truck.position = pos
	truck.rotation.y = h
	trailer.position = pos - fwd(h) * hz
	trailer.rotation.y = th

func new_job():
	pk = Vector3([-110, -45, 45, 110][randi() % 4], 0, [2.5, 37.5, 72.5, 107.5][randi() % 4])
	dp = Vector3([-75, -25, 25, 75][randi() % 4], 0, -60)
	stage = 0
	prog = 0.0
	jt = 0.0
	load_mesh.material_override = mat(CC[randi() % CC.size()])

func mission(dt):
	jt += dt
	var tgt = pk if stage == 0 else (dp if stage == 1 else gate)
	ring.position = tgt
	var tc = pos - fwd(h) * hz - fwd(th) * 6.0
	var dc = Vector2(tc.x - tgt.x, tc.z - tgt.z).length()
	var msg = ""
	if stage < 2:
		var inn = dc < 5.0 and absf(speed) < 1.2
		prog = (prog + dt / 3.5) if inn else maxf(0.0, prog - dt)
		load_mesh.visible = stage == 1 or prog > 0.0
		var off = 12.0 * (1.0 - minf(1.0, prog)) if stage == 0 else 12.0 * minf(1.0, prog)
		load_mesh.position = Vector3(0, 3.05 + off, -6.3)
		if prog >= 1.0:
			prog = 0.0
			if stage == 0:
				stage = 1
			else:
				stage = 2
				load_mesh.visible = false
		msg = ("1/3 Coleta: vá ao círculo amarelo no pátio e pare" if stage == 0 else "2/3 Entrega: leve ao guindaste de cais e pare embaixo") + "  [%d%%]" % int(prog * 100)
	else:
		msg = "3/3 Saída: volte à portaria"
		if Vector2(pos.x - tgt.x, pos.z - tgt.z).length() < 7.0:
			money += 8000.0 + maxf(0.0, roundf(300.0 - jt)) * 20.0
			save_game()
			new_job()
	var dist = int(Vector2(pos.x - tgt.x, pos.z - tgt.z).length())
	hud.text = "R$ %s    %d km/h\n%s\nDistância: %d m" % [fmt(money), int(absf(speed) * 3.6), msg, dist]

func _process(dt):
	var t = Time.get_ticks_msec() / 1000.0
	for i in cranes.size():
		cranes[i].position.z = -73.0 + 27.0 * sin(t * 0.25 + i)
	if Input.is_action_just_pressed("cam"):
		cab_view = not cab_view
		ly = 0.0
		lpit = 0.0
	if Input.is_action_just_pressed("reset") and started:
		pos = Vector3(4, 0, 182)
		h = PI
		th = PI
		speed = 0.0
	var cv = cab_view and started
	for g in glass:
		if is_instance_valid(g):
			g.visible = not cv
	for n in driver_nodes:
		n.visible = not cv
	if started:
		drive(dt)
		mission(dt)
		sync_truck()
		for w in wheels_proc + wheels_mod:
			w["sp"].rotation.x = fposmod(w["sp"].rotation.x + speed * dt / w["r"], TAU)
			if w["st"]:
				w["st"].rotation.y = steer
		update_interior()
		near_shop = Vector2(pos.x + 45.0, pos.z - 150.0).length() < 9.0 and absf(speed) < 2.0
		if near_shop:
			hud.text += "\n" + ("Toque em ENTRAR" if touch else "Tecle E") + " · Garagem Suape"
			if Input.is_action_just_pressed("enter"):
				started = false
				lobby("home")
		if absf(speed) > 1.0:
			yaw = yaw * maxf(0.0, 1.0 - dt * 1.5)
		ch += wrapf(h - ch, -PI, PI) * minf(1.0, dt * 3.0)
		if cv:
			var eye = truck.to_global(cabn.position + Vector3(0, 0.78, 0.1))
			cam.global_position = eye
			cam.look_at(eye + fwd(h + ly) * cos(lpit) + Vector3(0, sin(lpit), 0))
		else:
			var ay = ch + yaw
			cam.global_position = pos - fwd(ay) * zoom * cos(cp) + Vector3(0, zoom * sin(cp) + 1.0, 0)
			cam.look_at(pos + fwd(ay) * 5.0 + Vector3(0, 2.2, 0))
	else:
		sync_truck()
		update_interior()
		var a = t * 0.35
		cam.global_position = pos + Vector3(sin(a) * 11.0, 3.2, cos(a) * 11.0)
		cam.look_at(pos + Vector3(0, 1.8, -1))
	if touch:
		touch_ui.visible = started
		if is_instance_valid(te_btn):
			te_btn.visible = near_shop

func _unhandled_input(e):
	if e is InputEventMouseMotion and (e.button_mask & MOUSE_BUTTON_MASK_LEFT) != 0:
		if touch and e.position.y > get_viewport().get_visible_rect().size.y * 0.6:
			return
		if cab_view and started:
			ly = clampf(ly - e.relative.x * 0.004, -2.4, 2.4)
			lpit = clampf(lpit - e.relative.y * 0.004, -0.7, 0.7)
		else:
			yaw -= e.relative.x * 0.005
			cp = clampf(cp + e.relative.y * 0.005, 0.05, 1.3)
	elif e is InputEventMouseButton and e.pressed:
		if e.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom = maxf(6.0, zoom - 1.0)
		elif e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom = minf(30.0, zoom + 1.0)

func over_tb(p):
	for tb in tbs:
		if tb[0].visible and tb[0].get_global_rect().has_point(p):
			return true
	return false

func _input(e):
	if not touch:
		return
	if e is InputEventScreenTouch:
		if e.pressed:
			fingers[e.index] = e.position
		else:
			fingers.erase(e.index)
	elif e is InputEventScreenDrag:
		if started and not over_tb(e.position):
			yaw -= e.relative.x * 0.005
			cp = clampf(cp + e.relative.y * 0.005, 0.05, 1.3)
		fingers[e.index] = e.position

func unlock_all():
	for c in CAT:
		if not own.has(c[0]):
			own[c[0]] = {"paint": -1, "mo": 0, "fr": 0, "pn": 0}

# ---------- salvar ----------
func save_game():
	var cf = ConfigFile.new()
	cf.set_value("g", "money", money)
	cf.set_value("g", "own", own)
	cf.set_value("g", "cur", cur)
	cf.save("user://save.cfg")

func load_game():
	var cf = ConfigFile.new()
	if cf.load("user://save.cfg") == OK:
		money = cf.get_value("g", "money", money)
		own = cf.get_value("g", "own", own)
		cur = cf.get_value("g", "cur", cur)
		show_id = cur

# ---------- interface ----------
func build_touch():
	for c in touch_ui.get_children():
		c.queue_free()
	var vs = get_viewport().get_visible_rect().size
	var b = vs.y * 0.2
	var g = b * 0.12
	var yb = vs.y - b * 0.5 - g
	var defs = [
		["◀", "left", b * 0.5 + g, yb, b, b],
		["▶", "right", b * 1.5 + g * 2.0, yb, b, b],
		["▲", "acc", vs.x - b * 0.5 - g, yb, b, b],
		["▼", "brk", vs.x - b * 1.5 - g * 2.0, yb, b, b],
		["FREIO", "hand", vs.x - b * 2.5 - g * 3.0, yb, b, b],
		["CÂM", "cam", vs.x - b * 0.5 - g, yb - b * 1.1, b, b * 0.7],
		["ENTRAR", "enter", b * 1.0 + g, yb - b * 1.1, b * 1.6, b * 0.7]]
	te_btn = null
	for d in defs:
		var tb = TouchScreenButton.new()
		tb.action = d[1]
		tb.position = Vector2(d[2], d[3])
		var rs = RectangleShape2D.new()
		rs.size = Vector2(d[4], d[5])
		tb.shape = rs
		tb.passby_press = true
		var bg = ColorRect.new()
		bg.size = Vector2(d[4], d[5])
		bg.position = -bg.size / 2.0
		bg.color = Color(0.05, 0.1, 0.15, 0.6)
		bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var lb = Label.new()
		lb.text = d[0]
		lb.add_theme_font_size_override("font_size", int(b * 0.34))
		lb.size = bg.size
		lb.position = bg.position
		lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lb.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tb.add_child(bg)
		tb.add_child(lb)
		tb.pressed.connect(func(): bg.color = Color(0.95, 0.7, 0.0, 0.75))
		tb.released.connect(func(): bg.color = Color(0.05, 0.1, 0.15, 0.6))
		touch_ui.add_child(tb)
		if d[1] == "enter":
			te_btn = tb

func build_ui():
	var layer = CanvasLayer.new()
	add_child(layer)
	var root = Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var thm = Theme.new()
	thm.default_font_size = 22
	root.theme = thm
	layer.add_child(root)
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hud = Label.new()
	hud.position = Vector2(14, 10)
	hud.add_theme_color_override("font_outline_color", Color.BLACK)
	hud.add_theme_constant_override("outline_size", 6)
	root.add_child(hud)
	lp = PanelContainer.new()
	lp.position = Vector2(14, 14)
	root.add_child(lp)
	var sc = ScrollContainer.new()
	sc.custom_minimum_size = Vector2(470, 640)
	lp.add_child(sc)
	lp_box = VBoxContainer.new()
	lp_box.custom_minimum_size = Vector2(440, 0)
	sc.add_child(lp_box)
	touch_ui = Control.new()
	touch_ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(touch_ui)
	touch_ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	touch_ui.visible = false
	if touch:
		build_touch()
		get_viewport().size_changed.connect(build_touch)

func lab(t, par = null):
	var l = Label.new()
	l.text = t
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(300, 0)
	(par if par else lp_box).add_child(l)

func bt(t, cb, par = null, dis = false):
	var b = Button.new()
	b.text = t
	b.disabled = dis
	b.pressed.connect(cb)
	(par if par else lp_box).add_child(b)
	return b

func lobby(tab):
	lp.visible = true
	hud.text = ""
	for c in lp_box.get_children():
		c.queue_free()
	var cn = ""
	for c in CAT:
		if c[0] == cur:
			cn = c[1]
	var info = "R$ %s  ·  %s" % [fmt(money), cn]
	if tab == "home":
		lab("Simulador de Porto de Contêineres")
		lab("Caminhoneiro no Brasil · Porto de Suape (PE)")
		lab(info)
		if data.size() == 0:
			lab("Aviso: os modelos 3D não carregaram (trucks.json)")
		bt("Continuar" if lobby_in else "Jogar", start_game)
		bt("Garagem", func(): lobby("garage"))
		bt("Loja de caminhões", func(): lobby("shop"))
		bt("Configurações", func(): lobby("cfg"))
	elif tab == "shop":
		lab("Loja de caminhões")
		lab(info)
		for c in CAT:
			var hb = HBoxContainer.new()
			lp_box.add_child(hb)
			lab(c[1] + (" (na garagem)" if own.has(c[0]) else "  R$ " + fmt(c[2])), hb)
			bt("Ver", func(): set_truck(c[0]), hb)
			if not own.has(c[0]):
				bt("Comprar", func(): buy(c), hb, money < c[2])
		bt("Voltar", back)
	elif tab == "garage":
		lab("Garagem")
		lab(info)
		for c in CAT:
			if own.has(c[0]):
				bt(("» " if c[0] == cur else "") + c[1], func(): use(c[0]))
		lab("Cor da carroceria")
		var hb2 = HBoxContainer.new()
		lp_box.add_child(hb2)
		for p in PAL:
			var b = bt("", func(): paint(p), hb2)
			b.custom_minimum_size = Vector2(44, 44)
			b.modulate = Color.hex(((p if p >= 0 else 0x888888) << 8) | 0xff)
		lab("Melhorias")
		for u in [["mo", "Motor"], ["fr", "Freios"], ["pn", "Pneus"]]:
			var lv = own[cur][u[0]]
			var cost = 60000 * (lv + 1)
			if lv < 3:
				bt("%s nível %d/3 – R$ %s" % [u[1], lv, fmt(cost)], func(): upgrade(u[0]), null, money < cost)
			else:
				lab(u[1] + " no máximo")
		bt("Voltar", back)
	else:
		lab("Configurações")
		bt("Sombras: " + ("ligadas" if sun.shadow_enabled else "desligadas"), toggle_shadow)
		bt("Sair do jogo", func(): get_tree().quit())
		bt("Voltar", back)

func back():
	set_truck(cur)
	lobby("home")

func toggle_shadow():
	sun.shadow_enabled = not sun.shadow_enabled
	lobby("cfg")

func start_game():
	set_truck(cur)
	lp.visible = false
	started = true
	lobby_in = true
	ch = h
	yaw = 0.0
	save_game()

func buy(c):
	if money >= c[2] and not own.has(c[0]):
		money -= c[2]
		own[c[0]] = {"paint": -1, "mo": 0, "fr": 0, "pn": 0}
		cur = c[0]
		save_game()
		set_truck(c[0])
	lobby("shop")

func use(id):
	cur = id
	set_truck(id)
	save_game()
	lobby("garage")

func paint(c):
	own[cur]["paint"] = c
	apply_paint()
	save_game()

func upgrade(k):
	var cost = 60000 * (own[cur][k] + 1)
	if own[cur][k] < 3 and money >= cost:
		money -= cost
		own[cur][k] += 1
		apply_upg()
		save_game()
	lobby("garage")
