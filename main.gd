extends Node3D

const CC = [0x1f4e9c, 0xb3261e, 0xe07b1a, 0x6b7480, 0x2f7d4f, 0xd9d9d9, 0x8a5a2b, 0x1c7c8c]
const CAT = [["volvo750", "Volvo FH 750", 0], ["vw24280", "VW Constellation 24.280", 520000], ["cam3", "Caminhão Especial", 780000]]
const PAL = [-1, 0xc0392b, 0x1f4e9c, 0x2f7d4f, 0xe07b1a, 0x222222, 0xd9d9d9, 0xf2c200]
const CABS = {"fh540": Vector3(0.6, 1.85, 2.1), "volvo750": Vector3(0.62, 1.78, 2.4), "vw24280": Vector3(0.55, 1.45, 2.75), "cam3": Vector3(0.62, 1.7, 2.4)}
const HUBS = {"volvo750": [[2.75, true], [-0.4, false]], "vw24280": [[3.3, true], [-2.1, false], [-3.4, false]], "cam3": [[3.1, true], [0.0, false]]}
const CITYDEF = [["Recife", "Brasil", 40, 5, 6], ["João Pessoa", "Brasil", 115, 0, 5], ["Natal", "Brasil", 290, -20, 5], ["Fortaleza", "Brasil", 515, -385, 6], ["Maceió", "Brasil", -140, -85, 5], ["Salvador", "Brasil", -510, -385, 7], ["Brasília", "Brasil", -820, -1420, 6], ["Rio de Janeiro", "Brasil", -1600, -910, 8], ["São Paulo", "Brasil", -1690, -1280, 9], ["Buenos Aires", "Argentina", -2890, -2570, 9], ["Montevidéu", "Uruguai", -2930, -2330, 5], ["Assunção", "Paraguai", -1860, -2500, 5], ["La Paz", "Bolívia", -890, -3650, 5], ["Lima", "Peru", -400, -4610, 8], ["Bogotá", "Colômbia", 1440, -4300, 8]]
const DEAL = ["Recife", "Fortaleza", "Salvador", "Brasília", "Rio de Janeiro", "São Paulo"]
const SHOPN = ["Supermercado", "Padaria", "Farmácia", "Borracharia", "Oficina Mecânica", "Restaurante", "Autopeças", "Banco", "Hotel", "Churrascaria", "Loja de Pneus", "Lanchonete"]
const CARGO = ["Eletrônicos", "Alimentos", "Peças de motor", "Bebidas", "Móveis", "Medicamentos", "Café", "Roupas"]
const BCOL = [0xcfd2d6, 0xe0cdb0, 0xb9c4cc, 0xd9a79a, 0x9fb0a0]
const CO = {"Brasil": [1.6, Color(0.36, 0.6, 0.31)], "Argentina": [1.0, Color(0.56, 0.7, 0.85)], "Uruguai": [0.45, Color(0.85, 0.76, 0.48)], "Paraguai": [0.55, Color(0.79, 0.55, 0.55)], "Bolívia": [0.9, Color(0.77, 0.64, 0.35)], "Peru": [1.0, Color(0.79, 0.49, 0.36)], "Colômbia": [0.9, Color(0.88, 0.76, 0.3)]}
const MX0 = -32000.0
const MX1 = 62000.0
const MZ0 = -8000.0
const MZ1 = 100000.0
const MIX = 22050.0
const HZS = {"volvo750": 0.2, "vw24280": 3.2, "cam3": -0.3}
const GT = [0.0, 0.13, 0.25, 0.39, 0.56, 0.76, 1.0]
const GM = [0.0, 1.1, 1.05, 1.0, 0.95, 0.9, 0.85]
const CW = {"Eletrônicos": [6, 16], "Alimentos": [12, 28], "Peças de motor": [18, 32], "Bebidas": [16, 30], "Móveis": [8, 20], "Medicamentos": [4, 12], "Café": [14, 28], "Roupas": [5, 14]}

var mats = {}
var K = []
var cranes = []
var data = []
var body_mats = []
var own = {"volvo750": {"paint": -1, "mo": 0, "fr": 0, "pn": 0}}
var cur = "volvo750"
var show_id = "volvo750"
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
var load_lbl
var ready_done = false
var clock_t = 0.0
var tire_cache = {}
var tire_mat
var rim_mat
var cloud_mat
var cloud_mi
var posts_mm
var posts_cell = Vector2(1e9, 1e9)
var water_mat
var proc_on = true
var hz_model = 1.5
var body_meshes = []
var shell
var cfg = {"q": 1, "vol": 70, "sens": 1.0, "mph": 0, "mini": 1, "lights": 1, "gear": 0, "wload": 1, "rel": 1, "wx": 0}
var tod = 9.0
var fuel = 1.0
var contract = null
var offers = []
var gps = null
var sel_city = null
var cities = []
var roads = []
var shops = []
var traffic = []
var seeds = []
var tex = {}
var sky_mat
var env_ref
var bmat
var lamp_mat
var spots = []
var K_near = []
var k_t = 0.0
var near_obj = null
var mission_msg = ""
var arrow_target = null
var map_open = false
var map_root
var bigmap
var map_info
var mini
var arrow_ctrl
var mapbg
var pb = null
var gen_player
var ph1 = 0.0
var ph2 = 0.0
var ph3 = 0.0
var ph4 = 0.0
var nz = 0.0
var tree_cell = Vector2(1e9, 1e9)
var tree_tr
var tree_cr
var lpit = 0.0
var tbs = []
var fingers = {}
var tb_on = {}
var gear = 1
var gear_cd = 0.0
var rpm01 = 0.1
var grade = 0.0
var job_t = 12.0
var rain = 0.0
var fogk = 0.0
var wet = 0.0
var wet_last = -1.0
var wx_t = 20.0
var wx_tg = 0
var rain_fx
var rain_mat
var rel_k = 0.0
var rel_lv = 0
var ter_hg = {}
var ter_tiles = {}
var ter_queue = []
var ter_cell = Vector2(1e9, 1e9)
var road_mat
var road_nodes = []
var hwy_nodes = []
var grass_mat
var asph_mat
var set_open = false
var set_btn
var set_pn
var set_box
var gear_btns = []

func load_step(t):
	load_lbl.text = "Carregando: " + t + "…"
	await get_tree().process_frame

func _ready():
	RenderingServer.set_default_clear_color(Color(0.04, 0.07, 0.1))
	var ll = CanvasLayer.new()
	add_child(ll)
	load_lbl = Label.new()
	load_lbl.position = Vector2(40, 40)
	load_lbl.add_theme_font_size_override("font_size", 32)
	ll.add_child(load_lbl)
	await load_step("iniciando")
	randomize()
	touch = DisplayServer.is_touchscreen_available()
	cfg["q"] = 0 if touch else 2
	var keys = {"acc": [KEY_W, KEY_UP], "brk": [KEY_S, KEY_DOWN], "left": [KEY_A, KEY_LEFT], "right": [KEY_D, KEY_RIGHT], "hand": [KEY_SPACE], "cam": [KEY_C], "reset": [KEY_R], "enter": [KEY_E], "horn": [KEY_H], "map": [KEY_M], "gup": [KEY_X, KEY_PAGEUP], "gdn": [KEY_Z, KEY_PAGEDOWN]}
	for a in keys:
		InputMap.add_action(a)
		for k in keys[a]:
			var e = InputEventKey.new()
			e.physical_keycode = k
			InputMap.action_add_event(a, e)
	load_game()
	rel_lv = clampi(int(cfg["rel"]), 0, 2)
	rel_k = [0.0, 0.5, 1.0][rel_lv]
	await load_step("texturas")
	make_textures()
	await load_step("ambiente")
	env_ref = Environment.new()
	env_ref.background_mode = Environment.BG_SKY
	var sky = Sky.new()
	sky_mat = ProceduralSkyMaterial.new()
	sky.sky_material = sky_mat
	env_ref.sky = sky
	env_ref.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env_ref.fog_enabled = true
	env_ref.fog_density = 0.0012
	env_ref.tonemap_mode = Environment.TONE_MAPPER_ACES
	env_ref.tonemap_exposure = 1.1
	var we = WorldEnvironment.new()
	we.environment = env_ref
	add_child(we)
	sun = DirectionalLight3D.new()
	sun.directional_shadow_max_distance = 160.0
	add_child(sun)
	cam = Camera3D.new()
	cam.far = 1500.0
	cam.near = 0.05
	cam.current = true
	add_child(cam)
	await load_step("porto")
	build_world()
	await load_step("cidades e estradas")
	build_cities()
	await load_step("relevo")
	ter_update()
	var tcnt = 0
	while not ter_queue.is_empty():
		ter_step()
		tcnt += 1
		if tcnt % 3 == 0:
			await load_step("relevo")
	await load_step("vegetação e céu")
	build_trees()
	build_clouds()
	build_posts()
	build_rain()
	await load_step("caminhão")
	build_truck()
	ring = make_ring(0xf2b600)
	add_shop(-45, 150, "Garagem Suape", "garagem", "Suape")
	add_shop(45, 150, "Posto Suape", "posto", "Suape")
	add_shop(0, 140, "Central de Cargas – Suape", "carga", "Suape")
	await load_step("trânsito")
	init_traffic()
	await load_step("interface")
	build_ui()
	setup_audio()
	await load_step("finalizando")
	set_truck(cur)
	new_job()
	apply_cfg()
	refresh_k()
	lobby("home")
	ll.queue_free()
	ready_done = true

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
	wheels_proc.append(make_wheel(par, x, y, z, r, w, front))

func tire_mesh(r, w):
	var key = "%d_%d" % [int(r * 100), int(w * 100)]
	if tire_cache.has(key):
		return tire_cache[key]
	var prof = [[0.62, -0.46], [0.78, -0.50], [0.93, -0.46], [0.985, -0.34], [1.0, -0.26], [1.0, 0.26], [0.985, 0.34], [0.93, 0.46], [0.78, 0.50], [0.62, 0.46]]
	var seg = 36
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in seg:
		var a0 = i * TAU / seg
		var a1 = (i + 1) * TAU / seg
		for k in prof.size() - 1:
			var p0 = prof[k]
			var p1 = prof[k + 1]
			var da = (p1[1] - p0[1]) * w
			var dr = (p1[0] - p0[0]) * r
			var nl = Vector2(-dr, da).normalized()
			var pts = []
			var nrm = []
			var uvs = []
			for q in [[p0, a0, 0.0], [p1, a0, 1.0], [p1, a1, 1.0], [p0, a1, 0.0]]:
				var ang = q[1]
				pts.append(Vector3(q[0][1] * w, q[0][0] * r * cos(ang), q[0][0] * r * sin(ang)))
				nrm.append(Vector3(nl.x, nl.y * cos(ang), nl.y * sin(ang)))
				uvs.append(Vector2(ang / TAU * 24.0, (k + q[2]) / float(prof.size() - 1)))
			for tri in [[0, 1, 2], [0, 2, 3]]:
				var ia = tri[0]
				var ib = tri[1]
				var ic = tri[2]
				var gn = (pts[ib] - pts[ia]).cross(pts[ic] - pts[ia])
				if gn.dot(nrm[ia]) > 0.0:
					var tmp = ib
					ib = ic
					ic = tmp
				for idx in [ia, ib, ic]:
					st.set_normal(nrm[idx])
					st.set_uv(uvs[idx])
					st.add_vertex(pts[idx])
	var mesh = st.commit()
	tire_cache[key] = mesh
	return mesh

func make_wheel(par, x, y, z, r, w, front):
	var n = Node3D.new()
	n.position = Vector3(x, y, z)
	par.add_child(n)
	var t = MeshInstance3D.new()
	t.mesh = tire_mesh(r, w)
	t.material_override = tire_mat
	n.add_child(t)
	var rim = MeshInstance3D.new()
	var cm = CylinderMesh.new()
	cm.top_radius = r * 0.6
	cm.bottom_radius = r * 0.6
	cm.height = w * 0.84
	cm.radial_segments = 32
	cm.rings = 1
	rim.mesh = cm
	rim.material_override = rim_mat
	rim.rotation_degrees = Vector3(0, 0, 90)
	n.add_child(rim)
	for sx in [-1, 1]:
		var hub = MeshInstance3D.new()
		var hm = CylinderMesh.new()
		hm.top_radius = r * 0.2
		hm.bottom_radius = r * 0.24
		hm.height = 0.05
		hm.radial_segments = 16
		hub.mesh = hm
		hub.material_override = mat(0x2b2e33)
		hub.rotation_degrees = Vector3(0, 0, 90)
		hub.position = Vector3(sx * (w * 0.43 + 0.02), 0, 0)
		n.add_child(hub)
		for i in 6:
			var a = i * TAU / 6.0
			box(n, Vector3(0.05, 0.07, 0.07), 0xdfe3e6, Vector3(sx * (w * 0.43 + 0.02), cos(a) * r * 0.4, sin(a) * r * 0.4))
	return {"n": n, "r": r, "front": front, "ang": 0.0}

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
	m.albedo_texture = tex["cont"]
	mi.material_override = m
	par.add_child(mi)

# ---------- mundo ----------
func build_world():
	grass_mat = tri_mat(tex["grass"], 0.2)
	grass_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	asph_mat = tri_mat(tex["asphalt"], 0.25)
	box(self, Vector3(100000, 0.2, 105070), 0x5f7f45, Vector3(15000, -0.15, 52465)).material_override = grass_mat
	box(self, Vector3(540, 0.1, 270), 0x4a4d50, Vector3(0, -0.05, 65)).material_override = asph_mat
	box(self, Vector3(100000, 0.1, 20000), 0x1f6f9a, Vector3(15000, -0.3, -10070)).material_override = water_mat
	box(self, Vector3(540, 1, 1), 0x777777, Vector3(0, 0.3, -69.5))
	var lst = []
	for bx in [-128, -62, 62, 128]:
		for bz in [-15, 20, 55, 90, 125]:
			K.append([bx - 26.2, bx + 26.2, bz - 9.0, bz + 9.0])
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
	build_lights()

func set_truck(id):
	show_id = id
	if model:
		model.queue_free()
		model = null
	body_meshes = []
	wheels_mod = []
	hz_model = 1.5
	var path = "res://t_%s.glb" % id
	if ResourceLoader.exists(path):
		var ps = load(path)
		if ps:
			model = ps.instantiate()
			truck.add_child(model)
			collect_model(model)
	proc_on = (model == null)
	hz = 1.5 if proc_on else hz_model
	cabn.position = CABS.get(id, CABS["volvo750"])
	apply_paint()
	apply_upg()

func collect_model(n):
	for c in n.get_children():
		var nm = String(c.name)
		if c is MeshInstance3D and nm.begins_with("BODY"):
			var bm0 = c.mesh.surface_get_material(0)
			if bm0 is StandardMaterial3D:
				bm0.metallic = 0.4
				bm0.roughness = 0.28
				bm0.clearcoat_enabled = true
				bm0.clearcoat = 0.6
			body_meshes.append([c, bm0])
		elif c is Node3D and nm.begins_with("W") and nm.contains("_r"):
			var pr = nm.split("_")
			wheels_mod.append(make_wheel(c.get_parent(), c.position.x, c.position.y, c.position.z, float(pr[1].substr(1)) / 100.0, float(pr[2].substr(1)) / 100.0, nm.substr(1, 1) == "F"))
		elif nm == "HITCH":
			hz_model = -c.position.z
		collect_model(c)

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
	build_shell()

func build_shell():
	shell = Node3D.new()
	cabn.add_child(shell)
	shell.visible = false
	box(shell, Vector3(2.4, 0.08, 2.4), 0x8d9096, Vector3(-0.6, 1.52, 0.3))
	box(shell, Vector3(2.4, 0.12, 0.1), 0x2a2c30, Vector3(-0.6, 1.44, 1.5))
	for x in [0.55, -1.75]:
		box(shell, Vector3(0.12, 0.95, 0.15), 0x2a2c30, Vector3(x, 0.98, 1.42), Vector3(-0.3, 0, 0))
		box(shell, Vector3(0.1, 0.5, 1.7), 0x44484d, Vector3(x, 0.38, 0.55))
		box(shell, Vector3(0.1, 0.1, 1.7), 0x2a2c30, Vector3(x, 1.46, 0.6))
		box(shell, Vector3(0.1, 0.95, 0.12), 0x2a2c30, Vector3(x, 1.0, -0.5))
	box(shell, Vector3(2.4, 1.7, 0.1), 0x3a3d40, Vector3(-0.6, 0.75, -0.7))
	for x in [1.05, -2.25]:
		box(shell, Vector3(0.12, 0.42, 0.26), 0x1a1a1a, Vector3(x, 0.85, 1.45))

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
	for bm in body_meshes:
		if bm[1] == null:
			continue
		if c < 0:
			bm[0].material_override = null
		else:
			var m2 = bm[1].duplicate()
			m2.albedo_color = col
			bm[0].material_override = m2

func apply_upg():
	var o = own.get(cur, {"mo": 0, "fr": 0, "pn": 0})
	maxs = 28.0 + 3.0 * o["mo"]
	acc = 1.0 + 0.2 * o["mo"]
	brk = 1.0 + 0.25 * o["fr"]
	strg = 1.0 + 0.08 * o["pn"]

# ---------- jogo ----------
func push(p, r):
	for k in K_near:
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

func refresh_k():
	K_near = []
	for k in K:
		var dx = maxf(maxf(k[0] - pos.x, pos.x - k[1]), 0.0)
		var dz = maxf(maxf(k[2] - pos.z, pos.z - k[3]), 0.0)
		if dx * dx + dz * dz < 22500.0:
			K_near.append(k)

func auto_shift(dt):
	gear_cd -= dt
	if gear_cd > 0.0:
		return
	var v = maxf(speed, 0.0)
	if gear < 6 and v > maxs * GT[gear] * 0.85:
		gear += 1
		gear_cd = 0.6
	elif gear > 1 and v < maxs * GT[gear - 1] * 0.72:
		gear -= 1
		gear_cd = 0.4

func load_t():
	if int(cfg["wload"]) == 0:
		return 0.0
	if contract != null:
		return float(contract.get("ton", 0.0))
	if stage == 1:
		return job_t
	return 0.0

func drive(dt):
	var up = Input.is_action_pressed("acc")
	var dn = Input.is_action_pressed("brk")
	var l = 1.0 if Input.is_action_pressed("left") else 0.0
	var r = 1.0 if Input.is_action_pressed("right") else 0.0
	if int(cfg["gear"]) == 1:
		if Input.is_action_just_pressed("gup"):
			gear = mini(6, gear + 1)
		if Input.is_action_just_pressed("gdn"):
			gear = maxi(1, gear - 1)
	else:
		auto_shift(dt)
	var lm = load_t()
	var mf = 1.0 + lm / 30.0
	var bf = 1.0 + 0.6 * lm / 30.0
	var sf = 1.0 / (1.0 + 0.25 * lm / 30.0)
	var grip = 1.0 - 0.45 * wet
	var top = maxf(1.0, maxs * GT[gear])
	var rpr = clampf(speed / top, 0.0, 1.3)
	rpm01 = lerpf(rpm01, maxf(rpr, 0.12 + (0.1 if up else 0.0)), minf(1.0, dt * 8.0))
	var gs = grade / sqrt(1.0 + grade * grade)
	var a = 0.0
	var hold = false
	if up:
		if speed < -0.5:
			a = 14.0 * grip / bf
		else:
			var rq = clampf(speed / top, 0.0, 1.0)
			var lug = 1.0
			if gear > 1 and rq < 0.18:
				lug = 0.3 + rq * 3.9
			a = minf(5.5 * GM[gear] * acc / mf * (1.0 - rq * rq * rq) * lug, 8.3 * grip)
	elif dn:
		a = -14.0 * brk * grip / bf if speed > 0.5 else -4.0
	elif absf(speed) < 0.4:
		hold = true
	else:
		a = -signf(speed) * minf(absf(speed) / dt, 0.8 + 2.0 * minf(rpr, 1.0))
	if speed > top:
		a -= minf((speed - top) * 1.6, 5.0)
	if fuel <= 0.0 and a > 0.0:
		a = 0.0
	a -= 9.0 * gs
	if hold:
		a = -speed / dt
	if Input.is_action_pressed("hand"):
		a = -signf(speed) * minf(absf(speed) / dt, 16.0 * grip / bf)
	speed = clampf(speed + a * dt, -6.0, maxs * 1.12)
	fuel = maxf(0.0, fuel - absf(speed) * dt * (1.0 + 0.6 * lm / 30.0 + 3.0 * maxf(0.0, grade)) / 60000.0)
	steer += ((l - r) * 0.55 * strg * sf / (1.0 + absf(speed) * 0.06) - steer) * minf(1.0, dt * 5.0 * sf)
	var yr = speed * tan(steer) / 5.0
	if absf(speed) > 1.0:
		var ym = 10.8 * grip / (1.0 + 0.45 * lm / 30.0) / absf(speed)
		if absf(yr) > ym:
			yr = ym * signf(yr)
			speed *= 1.0 - minf(0.5, 0.35 * dt)
	h += yr * dt
	pos += fwd(h) * speed * dt
	th = h - clampf(h - th, -1.3, 1.3)
	th += speed * sin(h - th) / 10.0 * dt
	var hit = false
	var np = push(pos, 1.25)
	if np != pos:
		pos = np
		hit = true
	var tc = pos - fwd(h) * hz - fwd(th) * 6.0
	var n2 = push(tc, 1.3)
	if n2 != tc:
		pos += n2 - tc
		hit = true
	var rr = pos - fwd(h) * hz - fwd(th) * 11.0
	var n3 = push(rr, 1.2)
	if n3 != rr:
		pos += n3 - rr
		hit = true
	tc = pos - fwd(h) * hz - fwd(th) * 6.0
	for v in traffic:
		var g = v["g"]
		if not g.visible or absf(g.position.x - pos.x) > 45.0 or absf(g.position.z - pos.z) > 45.0:
			continue
		for c in v["rad"]:
			var cc = g.position + fwd(g.rotation.y) * c[0]
			for q in [pos, tc]:
				var dv = Vector3(q.x - cc.x, 0, q.z - cc.z)
				var dl = dv.length()
				if dl < c[1] + 1.4 and dl > 0.001:
					pos += dv / dl * (c[1] + 1.4 - dl) * 0.6
					hit = true
	if hit:
		speed *= 0.6
		if hit_cd <= 0.0:
			money = maxf(0.0, money - 1500.0)
			hit_cd = 1.5
	hit_cd -= dt
	pos.z = maxf(-66.0, pos.z)
	if absf(pos.x) < 235.0 and pos.z < 195.0 and absf(speed) * 3.6 > 30.0:
		money = maxf(0.0, money - 150.0 * dt)

func sync_truck():
	var f = fwd(h)
	pos.y = ter_y(pos.x, pos.z)
	var yf = ter_y(pos.x + f.x * 4.0, pos.z + f.z * 4.0)
	var yb = ter_y(pos.x - f.x * 4.0, pos.z - f.z * 4.0)
	grade = (yf - yb) / 8.0
	truck.position = pos
	truck.rotation = Vector3(-atan(grade), h, 0.0)
	var hp = pos - f * hz
	var ft = fwd(th)
	var ty = ter_y(hp.x, hp.z)
	var tb = ter_y(hp.x - ft.x * 11.0, hp.z - ft.z * 11.0)
	trailer.position = Vector3(hp.x, ty, hp.z)
	trailer.rotation = Vector3(-atan((ty - tb) / 11.0), th, 0.0)

func new_job():
	pk = Vector3([-110, -45, 45, 110][randi() % 4], 0, [2.5, 37.5, 72.5, 107.5][randi() % 4])
	dp = Vector3([-75, -25, 25, 75][randi() % 4], 0, -60)
	stage = 0
	prog = 0.0
	jt = 0.0
	job_t = float(randi_range(8, 28))
	load_mesh.material_override = mat(CC[randi() % CC.size()])

func mission(dt):
	jt += dt
	var tgt = pk if stage == 0 else (dp if stage == 1 else gate)
	ring.position = tgt
	arrow_target = tgt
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
		msg = ("Porto 1/3 Coleta: vá ao círculo amarelo no pátio e pare" if stage == 0 else "Porto 2/3 Entrega: leve ao guindaste de cais e pare embaixo") + "  [%d%%]" % int(prog * 100)
	else:
		msg = "Porto 3/3 Saída: volte à portaria"
		if Vector2(pos.x - tgt.x, pos.z - tgt.z).length() < 7.0:
			money += 8000.0 + maxf(0.0, roundf(300.0 - jt)) * 20.0
			save_game()
			new_job()
	mission_msg = msg + "\nDistância: %d m" % int(Vector2(pos.x - tgt.x, pos.z - tgt.z).length())

func _process(dt):
	if not ready_done:
		return
	var t = Time.get_ticks_msec() / 1000.0
	for i in cranes.size():
		cranes[i].position.z = -73.0 + 27.0 * sin(t * 0.25 + i)
	clock_t += dt
	update_weather(dt)
	update_sky(dt)
	update_traffic(t)
	fill_audio()
	ter_update()
	ter_step()
	k_t -= dt
	if k_t <= 0.0:
		k_t = 0.25
		refresh_k()
	if Input.is_action_just_pressed("cam"):
		cab_view = not cab_view
		ly = 0.0
		lpit = 0.0
	if started and not map_open and Input.is_action_just_pressed("ui_cancel"):
		if set_open:
			close_set()
		else:
			open_set()
	if Input.is_action_just_pressed("map") and started and not set_open:
		toggle_map()
	if Input.is_action_just_pressed("reset") and started:
		pos = Vector3(4, 0, 182)
		h = PI
		th = PI
		speed = 0.0
	var cv = cab_view and started
	proc.visible = proc_on and not cv
	if model:
		model.visible = not cv
	shell.visible = cv
	for n in driver_nodes:
		n.visible = not cv
	if started:
		near_obj = find_near()
		if not map_open and not set_open:
			drive(dt)
			if contract == null:
				mission(dt)
			else:
				contract_logic(dt)
			if near_obj != null and near_obj["t"] == "posto" and absf(speed) < 1.5 and fuel < 1.0:
				var add = minf(1.0 - fuel, dt * 0.15)
				fuel += add
				money = maxf(0.0, money - add * 400.0 * 6.2)
			if near_obj != null and near_obj["t"] != "posto" and Input.is_action_just_pressed("enter"):
				open_obj(near_obj)
		sync_truck()
		for w in wheels_proc + wheels_mod:
			w["ang"] = fposmod(w["ang"] + speed * dt / w["r"], TAU)
			w["n"].rotation = Vector3(w["ang"], steer if w["front"] else 0.0, 0.0)
		update_interior()
		refresh_trees()
		refresh_posts()
		near_shop = near_obj != null and near_obj["t"] != "posto"
		update_hud()
		if absf(speed) > 1.0:
			yaw = yaw * maxf(0.0, 1.0 - dt * 1.5)
		ch += wrapf(h - ch, -PI, PI) * minf(1.0, dt * 3.0)
		if cv:
			var eye = truck.to_global(cabn.position + Vector3(0, 0.78, 0.1))
			cam.global_position = eye
			cam.look_at(eye + fwd(h + ly) * cos(lpit) + Vector3(0, sin(lpit) + grade * cos(lpit), 0))
		else:
			var ay = ch + yaw
			cam.global_position = pos - fwd(ay) * zoom * cos(cp) + Vector3(0, zoom * sin(cp) + 1.0, 0)
			cam.look_at(pos + fwd(ay) * 5.0 + Vector3(0, 2.2, 0))
	else:
		near_shop = false
		rpm01 = lerpf(rpm01, 0.1, minf(1.0, dt * 4.0))
		sync_truck()
		update_interior()
		var a = t * 0.35
		cam.global_position = pos + Vector3(sin(a) * 11.0, 3.2, cos(a) * 11.0)
		cam.look_at(pos + Vector3(0, 1.8, -1))
	rain_fx.global_position = cam.global_position + Vector3(0, 12, 0)
	var rn_on = rain > 0.12
	if rain_fx.emitting != rn_on:
		rain_fx.emitting = rn_on
	rain_mat.albedo_color = Color(0.75, 0.82, 0.9, 0.1 + 0.3 * rain)
	set_btn.visible = started and not map_open and not set_open
	if touch:
		touch_ui.visible = started and not map_open and not set_open
		for gb in gear_btns:
			if is_instance_valid(gb):
				gb.visible = int(cfg["gear"]) == 1
		if is_instance_valid(te_btn):
			te_btn.visible = near_shop
	arrow_ctrl.visible = started and (gps != null or arrow_target != null) and not map_open
	if started:
		if gps != null:
			arrow_target = gps
		arrow_ctrl.queue_redraw()
		mini.queue_redraw()
	if map_open:
		bigmap.queue_redraw()

func _unhandled_input(e):
	if e is InputEventMouseMotion and (e.button_mask & MOUSE_BUTTON_MASK_LEFT) != 0:
		if touch and e.position.y > get_viewport().get_visible_rect().size.y * 0.6:
			return
		if cab_view and started:
			ly = clampf(ly - e.relative.x * 0.004 * cfg["sens"], -2.4, 2.4)
			lpit = clampf(lpit - e.relative.y * 0.004 * cfg["sens"], -0.7, 0.7)
		else:
			yaw -= e.relative.x * 0.005 * cfg["sens"]
			cp = clampf(cp + e.relative.y * 0.005 * cfg["sens"], 0.05, 1.3)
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
		if started and not set_open and not over_tb(e.position):
			yaw -= e.relative.x * 0.005 * cfg["sens"]
			cp = clampf(cp + e.relative.y * 0.005 * cfg["sens"], 0.05, 1.3)
		fingers[e.index] = e.position

func unlock_all():
	for c in CAT:
		if not own.has(c[0]):
			own[c[0]] = {"paint": -1, "mo": 0, "fr": 0, "pn": 0}

# ---------- texturas ----------
func hsh(a, b):
	var q = sin(a * 127.1 + b * 311.7) * 43758.5453
	return q - floor(q)

func px_tex(w, hh, fn):
	var im = Image.create(w, hh, false, Image.FORMAT_RGB8)
	for y in hh:
		for x in w:
			im.set_pixel(x, y, Callable(self, fn).call(x, y))
	return ImageTexture.create_from_image(im)

func tx_asphalt(x, y):
	var v = 0.22 + randf() * 0.1
	return Color(v, v, v * 1.05)

func tx_grass(x, y):
	return Color(0.3 + randf() * 0.1, 0.45 + randf() * 0.12, 0.2)

func tx_road(x, y):
	var v = 0.22 + randf() * 0.08
	var c = Color(v, v, v * 1.05)
	if (x >= 2 and x <= 3) or (x >= 60 and x <= 61):
		c = Color(0.92, 0.92, 0.9)
	if x >= 31 and x <= 32 and y < 32:
		c = Color(0.95, 0.85, 0.3)
	return c

func tx_cont(x, y):
	var v = 0.88 if (x % 4) < 2 else 1.0
	if y < 3 or y > 60:
		v = 0.6
	if randf() < 0.01:
		v *= 0.7
	return Color(v, v, v)

func tx_fac(x, y):
	if (x % 8) >= 2 and (x % 8) <= 5 and (y % 8) >= 2 and (y % 8) <= 5:
		return Color(0.29, 0.38, 0.46)
	return Color(0.9, 0.9, 0.88)

func tx_win(x, y):
	if (x % 8) >= 2 and (x % 8) <= 5 and (y % 8) >= 2 and (y % 8) <= 5 and hsh(int(x / 8), int(y / 8)) < 0.45:
		return Color(1.0, 0.85, 0.5)
	return Color(0, 0, 0)

func tx_tread(x, y):
	var v = 0.09 + randf() * 0.03
	if (x % 8) < 3:
		v += 0.06
	if (y % 16) < 2:
		v += 0.04
	return Color(v, v, v)

func make_textures():
	tex["asphalt"] = px_tex(64, 64, "tx_asphalt")
	tex["grass"] = px_tex(128, 128, "tx_grass")
	tex["road"] = px_tex(64, 64, "tx_road")
	tex["cont"] = px_tex(64, 64, "tx_cont")
	tex["fac"] = px_tex(64, 64, "tx_fac")
	tex["win"] = px_tex(64, 64, "tx_win")
	bmat = StandardMaterial3D.new()
	bmat.albedo_texture = tex["fac"]
	bmat.vertex_color_use_as_albedo = true
	bmat.emission_enabled = true
	bmat.emission_texture = tex["win"]
	bmat.emission_energy_multiplier = 0.0
	lamp_mat = StandardMaterial3D.new()
	lamp_mat.albedo_color = Color(1, 0.95, 0.7)
	lamp_mat.emission_enabled = true
	lamp_mat.emission = Color(1, 0.9, 0.6)
	lamp_mat.emission_energy_multiplier = 0.0
	var seed_list = []
	for d in CITYDEF:
		seed_list.append([-d[2] * 20.0, maxf(330.0, -d[3] * 20.0 + 250.0), d[1]])
	seed_list.append([-5000.0, 40000.0, "Brasil"])
	seed_list.append([6000.0, 18000.0, "Brasil"])
	seed_list.append([0.0, 55000.0, "Brasil"])
	seeds = seed_list
	var im = Image.create(110, 96, false, Image.FORMAT_RGB8)
	var own_map = []
	for j in 96:
		for i in 110:
			var z = MZ1 - (i + 0.5) / 110.0 * (MZ1 - MZ0)
			var x = MX0 + (j + 0.5) / 96.0 * (MX1 - MX0)
			var best = 1e18
			var bs = ""
			if z >= -70.0:
				for sd in seeds:
					var dd = Vector2(x - sd[0], z - sd[1]).length() / CO[sd[2]][0]
					if dd < best:
						best = dd
						bs = sd[2]
			own_map.append(bs)
	for k in own_map.size():
		var i = k % 110
		var j = k / 110
		var o = own_map[k]
		var edge = (i < 109 and own_map[k + 1] != o) or (k + 110 < own_map.size() and own_map[k + 110] != o)
		var c = Color(0.2, 0.4, 0.58) if o == "" else CO[o][1]
		if edge:
			c = Color(0.16, 0.2, 0.16)
		im.set_pixel(i, j, c)
	mapbg = ImageTexture.create_from_image(im)
	tex["tread"] = px_tex(32, 32, "tx_tread")
	tire_mat = StandardMaterial3D.new()
	tire_mat.albedo_texture = tex["tread"]
	tire_mat.roughness = 0.9
	rim_mat = StandardMaterial3D.new()
	rim_mat.albedo_color = Color(0.72, 0.74, 0.77)
	rim_mat.metallic = 0.85
	rim_mat.roughness = 0.3
	water_mat = StandardMaterial3D.new()
	water_mat.albedo_color = Color(0.1, 0.32, 0.5)
	water_mat.metallic = 0.3
	water_mat.roughness = 0.08

func tri_mat(t, sc):
	var m = StandardMaterial3D.new()
	m.albedo_texture = t
	m.uv1_triplanar = true
	m.uv1_world_triplanar = true
	m.uv1_scale = Vector3(sc, sc, sc)
	m.roughness = 0.9
	return m

# ---------- cidades, estradas, lojas ----------
func segd(px, pz, r):
	var dx = r[2] - r[0]
	var dz = r[3] - r[1]
	var t = clampf(((px - r[0]) * dx + (pz - r[1]) * dz) / (dx * dx + dz * dz), 0.0, 1.0)
	return Vector2(r[0] + t * dx - px, r[1] + t * dz - pz).length()

func near_road(x, z, d):
	for r in roads:
		if segd(x, z, r) < d:
			return true
	return false

func near_city(x, z):
	for c in cities:
		if Vector2(x - c["x"], z - c["z"]).length() < c["R"] + 40.0:
			return true
	return false

func sign3(par, text, p, ry, sz, bb = false, col = Color(1, 1, 1)):
	var l = Label3D.new()
	l.text = text
	l.font_size = 48
	l.pixel_size = 0.03 * sz
	l.modulate = col
	l.outline_size = 10
	l.double_sided = false
	l.position = p
	l.rotation.y = ry
	if bb:
		l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	par.add_child(l)

func add_shop(x, z, n, t, city):
	shops.append({"x": x, "z": z, "n": n, "t": t, "city": city})
	var col = {"loja": 0x35a7ff, "garagem": 0x35a7ff, "posto": 0x2ecc71, "carga": 0xff8c1a}[t]
	var nm = {"loja": "CONCESSIONÁRIA", "garagem": "GARAGEM", "posto": "POSTO", "carga": "CENTRAL DE CARGAS"}[t]
	var r = make_ring(col)
	r.position = Vector3(x, ter_y(x, z), z)
	shops[shops.size() - 1]["ring"] = r
	sign3(r, nm, Vector3(0, 9, 0), 0.0, 1.6, true, Color.hex((col << 8) | 0xff))

func station_vis(p):
	var g = Node3D.new()
	add_child(g)
	g.position = Vector3(p.x, ter_y(p.x, p.z), p.z)
	hwy_nodes.append(g)
	box(g, Vector3(18, 0.5, 11), 0xd62020, Vector3(0, 7.2, 0))
	for sx in [-8.0, 8.0]:
		box(g, Vector3(0.8, 1.4, 0.6), 0xf2f2f2, Vector3(sx, 0.7, 0))

func build_cities():
	for d in CITYDEF:
		cities.append({"n": d[0], "c": d[1], "sz": d[4], "x": -d[2] * 20.0, "z": maxf(330.0, -d[3] * 20.0 + 250.0), "R": (d[4] + 0.5) * 64.0})
	var nodes = [Vector2(4, 182)]
	for c in cities:
		nodes.append(Vector2(c["x"], c["z"]))
	var inn = [0]
	while inn.size() < nodes.size():
		var best = 1e18
		var bi = 0
		var bj = 0
		for j in nodes.size():
			if inn.has(j):
				continue
			for i in inn:
				var dd = nodes[i].distance_to(nodes[j])
				if dd < best:
					best = dd
					bi = i
					bj = j
		roads.append([nodes[bi].x, nodes[bi].y, nodes[bj].x, nodes[bj].y])
		inn.append(bj)
	road_mat = StandardMaterial3D.new()
	road_mat.albedo_texture = tex["road"]
	road_mat.roughness = 0.9
	road_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	build_road_meshes()
	for r in roads:
		var a = Vector3(r[0], 0, r[1])
		var b = Vector3(r[2], 0, r[3])
		var L = a.distance_to(b)
		if L > 6000.0:
			var dir = (b - a) / L
			var sp = (a + b) / 2.0 + Vector3(-dir.z, 0, dir.x) * 22.0
			station_vis(sp)
			add_shop(sp.x, sp.z, "Posto rodoviário", "posto", "")
	for x in range(-220, 221, 55):
		for z in [-45, 48, 125]:
			box(self, Vector3(0.5, 24, 0.5), 0x888888, Vector3(x, 12, z))
			box(self, Vector3(3, 0.5, 1.2), 0xfff3c0, Vector3(x, 24.3, z)).material_override = lamp_mat
	for c in cities:
		city_build(c)

func city_build(c):
	var pt = 64.0
	var rad = c["sz"]
	var ls = []
	for i in range(-rad, rad):
		for j in range(-rad, rad):
			var bx = c["x"] + (i + 0.5) * pt
			var bz = c["z"] + (j + 0.5) * pt
			var dd = Vector2(i + 0.5, j + 0.5).length()
			if dd > rad or hsh(bx, bz) < 0.12 or near_road(bx, bz, 26.0):
				continue
			var w = 26.0 + hsh(bz, bx) * 8.0
			var hh = (8.0 + hsh(bx + 3.0, bz) * 40.0) * (1.6 - dd / rad) * (c["sz"] / 4.0)
			ls.append([bx, bz, w, hh, BCOL[int(hsh(bx, bz + 7.0) * 5.0)]])
	var sg = Node3D.new()
	add_child(sg)
	c["sg"] = sg
	if DEAL.has(c["n"]):
		var bi = -1
		var bd = 1e9
		for k in ls.size():
			var dd = Vector2(ls[k][0] - c["x"], ls[k][1] - c["z"]).length()
			if dd > 70.0 and dd < bd:
				bd = dd
				bi = k
		if bi >= 0:
			var b = ls[bi]
			ls.remove_at(bi)
			var br = "VW Caminhões" if DEAL.find(c["n"]) % 2 == 1 else "Concessionária Volvo"
			box(sg, Vector3(b[2], 10, b[2]), 0xf4f4f4, Vector3(b[0], 5, b[1]))
			box(sg, Vector3(b[2] + 0.4, 4.5, b[2] - 6.0), 0x203a55, Vector3(b[0] - 0.1, 3, b[1]))
			box(sg, Vector3(b[2] + 1.0, 0.8, b[2] + 1.0), 0xd62020, Vector3(b[0], 10.4, b[1]))
			sign3(sg, br, Vector3(b[0] - b[2] / 2.0 - 0.3, 7.6, b[1]), -PI / 2.0, 2.2)
			K.append([b[0] - b[2] / 2.0, b[0] + b[2] / 2.0, b[1] - b[2] / 2.0, b[1] + b[2] / 2.0])
			add_shop(b[0] - 32.0, b[1], br + " – " + c["n"], "loja", c["n"])
	for b in ls:
		K.append([b[0] - b[2] / 2.0, b[0] + b[2] / 2.0, b[1] - b[2] / 2.0, b[1] + b[2] / 2.0])
		if hsh(b[0] + 1.0, b[1]) < 0.16:
			var nm = SHOPN[int(hsh(b[1], b[0] + 2.0) * SHOPN.size())]
			sign3(sg, nm, Vector3(b[0], 3.6, b[1] + b[2] / 2.0 + 0.15), 0.0, 1.0)
			sign3(sg, nm, Vector3(b[0], 3.6, b[1] - b[2] / 2.0 - 0.15), PI, 1.0)
	var mm = MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	mm.mesh = BoxMesh.new()
	mm.instance_count = ls.size()
	for k in ls.size():
		var b = ls[k]
		mm.set_instance_transform(k, Transform3D(Basis().scaled(Vector3(b[2], b[3], b[2])), Vector3(b[0], b[3] / 2.0, b[1])))
		mm.set_instance_color(k, Color.hex((b[4] << 8) | 0xff))
	var mi = MultiMeshInstance3D.new()
	mi.multimesh = mm
	mi.material_override = bmat
	add_child(mi)
	c["mm"] = mi
	var dm = MeshInstance3D.new()
	var cy = CylinderMesh.new()
	cy.top_radius = c["R"]
	cy.bottom_radius = c["R"]
	cy.height = 0.05
	dm.mesh = cy
	dm.material_override = tri_mat(tex["asphalt"], 0.25)
	dm.position = Vector3(c["x"], 0.02, c["z"])
	add_child(dm)
	add_shop(c["x"], c["z"], "Central de Cargas – " + c["n"], "carga", c["n"])
	var sp = Vector3(c["x"] - 64.0, 0, c["z"] + 32.0)
	station_vis(sp)
	add_shop(sp.x, sp.z, "Posto – " + c["n"], "posto", c["n"])

func build_trees():
	var t1 = MultiMesh.new()
	t1.transform_format = MultiMesh.TRANSFORM_3D
	var cm = CylinderMesh.new()
	cm.top_radius = 0.3
	cm.bottom_radius = 0.4
	cm.height = 4.0
	t1.mesh = cm
	t1.instance_count = 300
	tree_tr = MultiMeshInstance3D.new()
	tree_tr.multimesh = t1
	tree_tr.material_override = mat(0x6b4a2b)
	add_child(tree_tr)
	var t2 = MultiMesh.new()
	t2.transform_format = MultiMesh.TRANSFORM_3D
	var sm = SphereMesh.new()
	sm.radius = 3.0
	sm.height = 6.0
	sm.radial_segments = 8
	sm.rings = 4
	t2.mesh = sm
	t2.instance_count = 300
	tree_cr = MultiMeshInstance3D.new()
	tree_cr.multimesh = t2
	tree_cr.material_override = mat(0x2f6b2f)
	add_child(tree_cr)

func refresh_trees():
	var cx = roundi(pos.x / 30.0)
	var cz = roundi(pos.z / 30.0)
	if Vector2(cx, cz) == tree_cell:
		return
	tree_cell = Vector2(cx, cz)
	var n = 0
	for i in range(-8, 9):
		for j in range(-8, 9):
			var gx = cx + i
			var gz = cz + j
			var x = gx * 30.0 + (hsh(gx, gz) - 0.5) * 24.0
			var z = gz * 30.0 + (hsh(gz, gx) - 0.5) * 24.0
			if z < -60.0 or (absf(x) < 250.0 and z < 210.0) or hsh(gx + 9.0, gz) < 0.3 or near_road(x, z, 14.0) or near_city(x, z):
				continue
			var q = 0.8 + hsh(gx, gz + 5.0) * 0.9
			var bs = Basis().scaled(Vector3(q, q, q))
			var ty = ter_y(x, z)
			tree_tr.multimesh.set_instance_transform(n, Transform3D(bs, Vector3(x, ty + 2.0 * q, z)))
			tree_cr.multimesh.set_instance_transform(n, Transform3D(bs, Vector3(x, ty + 5.5 * q, z)))
			n += 1
	tree_tr.multimesh.visible_instance_count = n
	tree_cr.multimesh.visible_instance_count = n

# ---------- nuvens e postes ----------
func build_clouds():
	var fn = FastNoiseLite.new()
	fn.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	fn.frequency = 0.006
	fn.fractal_octaves = 4
	var gr = Gradient.new()
	gr.offsets = PackedFloat32Array([0.45, 0.78])
	gr.colors = PackedColorArray([Color(1, 1, 1, 0), Color(1, 1, 1, 0.85)])
	var nt = NoiseTexture2D.new()
	nt.noise = fn
	nt.width = 512
	nt.height = 512
	nt.seamless = true
	nt.color_ramp = gr
	cloud_mat = StandardMaterial3D.new()
	cloud_mat.albedo_texture = nt
	cloud_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	cloud_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	cloud_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	cloud_mat.uv1_scale = Vector3(5, 5, 1)
	var pm = PlaneMesh.new()
	pm.size = Vector2(9000, 9000)
	cloud_mi = MeshInstance3D.new()
	cloud_mi.mesh = pm
	cloud_mi.material_override = cloud_mat
	cloud_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	cloud_mi.position = Vector3(0, 700, 0)
	add_child(cloud_mi)

func build_posts():
	var mm = MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	var bm = BoxMesh.new()
	bm.size = Vector3(0.14, 1.0, 0.14)
	mm.mesh = bm
	mm.instance_count = 260
	posts_mm = MultiMeshInstance3D.new()
	posts_mm.multimesh = mm
	posts_mm.material_override = mat(0xf2f2f2)
	add_child(posts_mm)

func refresh_posts():
	var cx = roundi(pos.x / 40.0)
	var cz = roundi(pos.z / 40.0)
	if Vector2(cx, cz) == posts_cell:
		return
	posts_cell = Vector2(cx, cz)
	var n = 0
	for r in roads:
		if segd(pos.x, pos.z, r) > 260.0:
			continue
		var a = Vector3(r[0], 0, r[1])
		var b = Vector3(r[2], 0, r[3])
		var L = a.distance_to(b)
		var base = (b - a) / L
		var s0 = (pos.x - a.x) * base.x + (pos.z - a.z) * base.z
		var right = Vector3(-base.z, 0, base.x)
		for k in range(-6, 7):
			var s = (floor(s0 / 40.0) + k) * 40.0
			if s < 0.0 or s > L:
				continue
			var p = a + base * s
			if near_city(p.x, p.z):
				continue
			for sd in [-1.0, 1.0]:
				if n < 260:
					var pq = p + right * 8.0 * sd
					posts_mm.multimesh.set_instance_transform(n, Transform3D(Basis(), Vector3(pq.x, ter_y(pq.x, pq.z) + 0.5, pq.z)))
					n += 1
	posts_mm.multimesh.visible_instance_count = n

# ---------- faróis ----------
func build_lights():
	for x in [-0.8, 0.8]:
		var sl = SpotLight3D.new()
		sl.position = Vector3(x, 2.3, 3.9)
		sl.rotation.y = PI
		sl.spot_range = 70.0
		sl.spot_angle = 32.0
		sl.light_energy = 4.0
		sl.visible = false
		truck.add_child(sl)
		spots.append(sl)
	var em = StandardMaterial3D.new()
	em.albedo_color = Color(1, 0.1, 0.1)
	em.emission_enabled = true
	em.emission = Color(1, 0.1, 0.1)
	em.emission_energy_multiplier = 1.5
	for x in [-1.1, 1.1]:
		box(trailer, Vector3(0.3, 0.2, 0.05), 0xff2020, Vector3(x, 1.4, -12.7)).material_override = em

# ---------- sol, noite ----------
func update_sky(dt):
	tod = fposmod(tod + dt * 24.0 / 900.0, 24.0)
	var e = sin((tod - 6.0) / 24.0 * TAU)
	var day = clampf(e * 2.5 + 0.35, 0.0, 1.0)
	var oc = maxf(rain * 0.8, fogk * 0.6)
	sun.rotation_degrees = Vector3(-maxf(e, 0.02) * 70.0, (tod - 12.0) * 12.0 - 30.0, 0)
	sun.light_energy = clampf(e * 1.6, 0.0, 1.1) * (1.0 - 0.65 * oc)
	sun.visible = e > 0.0
	var top = Color(0.02, 0.03, 0.09).lerp(Color(0.25, 0.5, 0.85), day)
	var hor = Color(0.05, 0.06, 0.1).lerp(Color(0.75, 0.85, 0.92), day)
	if e > -0.05 and e < 0.25:
		hor = hor.lerp(Color(0.95, 0.5, 0.25), 0.5)
	var gk = 0.2 + 0.8 * day
	top = top.lerp(Color(0.5 * gk, 0.52 * gk, 0.56 * gk), oc)
	hor = hor.lerp(Color(minf(0.58 * gk, 1.0), minf(0.6 * gk, 1.0), minf(0.64 * gk, 1.0)), oc)
	env_ref.fog_density = 0.0012 + 0.003 * rain + 0.009 * fogk
	sky_mat.sky_top_color = top
	sky_mat.sky_horizon_color = hor
	sky_mat.ground_horizon_color = hor
	sky_mat.ground_bottom_color = top * 0.5
	env_ref.ambient_light_energy = lerpf(0.3, 1.0, day) * (1.0 - 0.3 * oc)
	cloud_mat.albedo_color = Color(0.25 + 0.75 * day, 0.25 + 0.75 * day, 0.3 + 0.7 * day, 1.0)
	cloud_mat.uv1_offset = Vector3((pos.x / 9000.0 + clock_t * 0.0004) * 5.0, (pos.z / 9000.0) * 5.0, 0.0)
	cloud_mi.position = Vector3(pos.x, 700.0, pos.z)
	env_ref.fog_light_color = hor
	var dark = day < 0.5 or oc > 0.6
	bmat.emission_energy_multiplier = (1.0 - day) * 1.5
	lamp_mat.emission_energy_multiplier = (1.0 - day) * 3.0
	for sp in spots:
		sp.visible = dark and int(cfg["lights"]) == 1

# ---------- trânsito ----------
func tyre(par, x, y, z, r, w):
	var m = MeshInstance3D.new()
	var cm = CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r
	cm.height = w
	cm.radial_segments = 10
	m.mesh = cm
	m.material_override = mat(0x151515)
	m.rotation_degrees = Vector3(0, 0, 90)
	m.position = Vector3(x, y, z)
	par.add_child(m)

func mk_vehicle(kind):
	var g = Node3D.new()
	add_child(g)
	var col = CC[randi() % CC.size()]
	if kind == 0:
		box(g, Vector3(1.8, 0.7, 4.2), col, Vector3(0, 0.75, 0))
		box(g, Vector3(1.6, 0.6, 2.2), 0x9fb6c4, Vector3(0, 1.4, -0.2))
		for p in [[0.85, 1.3], [-0.85, 1.3], [0.85, -1.3], [-0.85, -1.3]]:
			tyre(g, p[0], 0.35, p[1], 0.35, 0.25)
		return [g, [[0.0, 2.6]]]
	elif kind == 1:
		box(g, Vector3(2.4, 3.0, 2.4), col, Vector3(0, 2.3, 3.6))
		box(g, Vector3(2.4, 0.5, 12.0), 0x333333, Vector3(0, 1.1, -2.0))
		box(g, Vector3(2.5, 3.0, 9.5), 0xeeeeee, Vector3(0, 2.8, -3.2))
		for p in [[1.2, 3.8], [-1.2, 3.8], [1.2, -5.5], [-1.2, -5.5], [1.2, -6.8], [-1.2, -6.8]]:
			tyre(g, p[0], 0.55, p[1], 0.55, 0.4)
		return [g, [[3.5, 3.0], [-3.5, 6.0]]]
	elif kind == 2:
		box(g, Vector3(2.5, 3.0, 11.0), col, Vector3(0, 2.2, 0))
		box(g, Vector3(2.52, 1.0, 10.0), 0x9fb6c4, Vector3(0, 2.8, 0))
		for p in [[1.2, 3.5], [-1.2, 3.5], [1.2, -3.5], [-1.2, -3.5]]:
			tyre(g, p[0], 0.55, p[1], 0.55, 0.4)
		return [g, [[0.0, 6.0]]]
	elif kind == 3:
		box(g, Vector3(2.4, 2.4, 2.6), 0xf2c200, Vector3(0, 2.3, 1.8))
		box(g, Vector3(2.4, 0.6, 6.0), 0x333333, Vector3(0, 1.1, 0))
		box(g, Vector3(2.6, 0.5, 12.5), 0x444444, Vector3(0, 1.5, -9))
		box(g, Vector3(2.6, 2.6, 12.2), col, Vector3(0, 3.05, -9))
		for p in [[1.2, 2.4], [-1.2, 2.4], [1.2, -1.5], [-1.2, -1.5]]:
			tyre(g, p[0], 0.6, p[1], 0.6, 0.4)
		return [g, [[3.0, 3.2], [-9.0, 6.2]]]
	box(g, Vector3(3.2, 2.4, 7.0), 0xe8a500, Vector3(0, 2.0, 0))
	box(g, Vector3(1.0, 1.0, 9.0), 0x555555, Vector3(0, 4.6, 5.0))
	box(g, Vector3(2.6, 2.6, 12.2), col, Vector3(0, 6.4, 10.0))
	for p in [[1.5, 2.5], [-1.5, 2.5], [1.5, -2.2], [-1.5, -2.2]]:
		tyre(g, p[0], 0.9, p[1], 0.9, 0.6)
	return [g, [[4.0, 5.0], [10.0, 6.0]]]

func add_traffic(kind, a, b, spd, ph, lane):
	var v = mk_vehicle(kind)
	traffic.append({"g": v[0], "rad": v[1], "a": a, "b": b, "L": a.distance_to(b), "v": spd, "ph": ph, "lane": lane})

func init_traffic():
	add_traffic(3, Vector3(-95, 0, -29), Vector3(95, 0, -29), 7.0, 0.0, 0.0)
	add_traffic(3, Vector3(-95, 0, -37), Vector3(95, 0, -37), 6.0, 140.0, 0.0)
	add_traffic(4, Vector3(-95, 0, -45), Vector3(95, 0, -45), 5.0, 60.0, 0.0)
	for r in roads:
		var a = Vector3(r[0], 0, r[1])
		var b = Vector3(r[2], 0, r[3])
		var L = a.distance_to(b)
		for i in clampi(int(L / 1800.0), 1, 4):
			add_traffic(randi() % 3, a, b, randf_range(10.0, 20.0), randf() * 2.0 * L, 3.6)

func update_traffic(t):
	for v in traffic:
		var L = v["L"]
		var d = fposmod(v["ph"] + t * v["v"], 2.0 * L)
		var up = d < L
		var s = d if up else 2.0 * L - d
		var base = (v["b"] - v["a"]) / L
		var dir = base if up else -base
		var g = v["g"]
		g.position = v["a"] + base * s + Vector3(-dir.z, 0, dir.x) * v["lane"]
		g.rotation.y = atan2(dir.x, dir.z)
		g.visible = absf(g.position.x - pos.x) < 600.0 and absf(g.position.z - pos.z) < 600.0
		if g.visible:
			g.position.y = ter_y(g.position.x, g.position.z)

# ---------- som ----------
func setup_audio():
	var gen = AudioStreamGenerator.new()
	gen.mix_rate = MIX
	gen.buffer_length = 0.2
	gen_player = AudioStreamPlayer.new()
	gen_player.stream = gen
	add_child(gen_player)
	gen_player.play()
	pb = gen_player.get_stream_playback()

func fill_audio():
	if pb == null:
		return
	var n = pb.get_frames_available()
	if n <= 0:
		return
	var thr = 1.0 if (started and Input.is_action_pressed("acc") and fuel > 0.0) else 0.0
	var f = 30.0 + rpm01 * 48.0 + thr * 12.0
	var horn = Input.is_action_pressed("horn")
	var vol = cfg["vol"] / 100.0
	var ag = clampf(1.2 - Vector2(pos.x, pos.z - 65.0).length() / 500.0, 0.05, 1.0)
	var buf = PackedVector2Array()
	buf.resize(n)
	for i in n:
		ph1 = fposmod(ph1 + f / MIX, 1.0)
		ph3 = fposmod(ph3 + 55.0 / MIX, 1.0)
		var e = ((ph1 * 2.0 - 1.0) * 0.5 + sin(ph1 * TAU * 2.0) * 0.35) * (0.09 + thr * 0.05)
		nz = nz * 0.997 + randf_range(-1.0, 1.0) * 0.012
		var smp = e + nz * 0.6 * ag + sin(ph3 * TAU) * 0.012 * ag + rain * randf_range(-1.0, 1.0) * 0.05
		if horn:
			ph2 = fposmod(ph2 + 220.0 / MIX, 1.0)
			ph4 = fposmod(ph4 + 277.0 / MIX, 1.0)
			smp += (signf(sin(ph2 * TAU)) + signf(sin(ph4 * TAU))) * 0.06
		buf[i] = Vector2(smp, smp) * vol
	pb.push_buffer(buf)

# ---------- mapa, GPS, viagem rápida ----------
func build_map_ui(root):
	mini = Control.new()
	root.add_child(mini)
	mini.anchor_left = 1.0
	mini.anchor_right = 1.0
	mini.offset_left = -194.0
	mini.offset_right = -14.0
	mini.offset_top = 14.0
	mini.offset_bottom = 194.0
	mini.clip_contents = true
	mini.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mini.draw.connect(draw_mini)
	arrow_ctrl = Control.new()
	root.add_child(arrow_ctrl)
	arrow_ctrl.anchor_left = 0.5
	arrow_ctrl.anchor_right = 0.5
	arrow_ctrl.offset_left = -35.0
	arrow_ctrl.offset_right = 35.0
	arrow_ctrl.offset_top = 10.0
	arrow_ctrl.offset_bottom = 80.0
	arrow_ctrl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	arrow_ctrl.draw.connect(draw_arrow)
	map_root = ColorRect.new()
	map_root.color = Color(0.03, 0.07, 0.1, 0.96)
	root.add_child(map_root)
	map_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	map_root.visible = false
	var vb = VBoxContainer.new()
	vb.alignment = BoxContainer.ALIGNMENT_CENTER
	map_root.add_child(vb)
	vb.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bigmap = Control.new()
	bigmap.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	bigmap.draw.connect(draw_big)
	bigmap.gui_input.connect(map_input)
	vb.add_child(bigmap)
	map_info = Label.new()
	map_info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(map_info)
	var hb = HBoxContainer.new()
	hb.alignment = BoxContainer.ALIGNMENT_CENTER
	vb.add_child(hb)
	bt("Definir GPS", set_gps, hb)
	bt("Viagem rápida", do_travel, hb)
	bt("Remover GPS", clear_gps, hb)
	bt("Fechar", toggle_map, hb)

func toggle_map():
	map_open = not map_open
	map_root.visible = map_open
	if map_open:
		var vs = get_viewport().get_visible_rect().size
		var w = minf(vs.x - 40.0, (vs.y - 190.0) * 1.15)
		bigmap.custom_minimum_size = Vector2(w, w * 0.871)
		sel_city = null
		map_info.text = "Toque em uma cidade"

func set_gps():
	if sel_city != null:
		gps = sel_city
		toggle_map()

func clear_gps():
	gps = null
	toggle_map()

func travel_cost(c):
	return 2000.0 + Vector2(c["x"] - pos.x, c["z"] - pos.z).length() * 3.0

func do_travel():
	if sel_city == null:
		return
	if contract != null:
		map_info.text = "Viagem rápida indisponível durante um frete."
		return
	var cost = travel_cost(sel_city)
	if money < cost:
		map_info.text = "Dinheiro insuficiente: R$ %s" % fmt(cost)
		return
	money -= cost
	pos = Vector3(sel_city["x"], 0, sel_city["z"] + 40.0)
	h = PI
	th = PI
	speed = 0.0
	ch = h
	gps = null
	refresh_k()
	save_game()
	toggle_map()

func bp(x, z, sz):
	return Vector2((MZ1 - z) / (MZ1 - MZ0) * sz.x, (x - MX0) / (MX1 - MX0) * sz.y)

func map_input(e):
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		var sz = bigmap.custom_minimum_size
		var best = 28.0
		sel_city = null
		for c in cities:
			var d = bp(c["x"], c["z"], sz).distance_to(e.position)
			if d < best:
				best = d
				sel_city = c
		if sel_city == null:
			map_info.text = "Toque em uma cidade"
		else:
			map_info.text = "%s (%s) · %.1f km · viagem rápida R$ %s" % [sel_city["n"], sel_city["c"], Vector2(sel_city["x"] - pos.x, sel_city["z"] - pos.z).length() / 1000.0, fmt(travel_cost(sel_city))]

func draw_big():
	var sz = bigmap.custom_minimum_size
	bigmap.draw_texture_rect(mapbg, Rect2(Vector2.ZERO, sz), false)
	var fnt = ThemeDB.fallback_font
	for r in roads:
		bigmap.draw_line(bp(r[0], r[1], sz), bp(r[2], r[3], sz), Color(1, 1, 1, 0.6), 1.5)
	for cl in [["BRASIL", 8000.0, 32000.0], ["ARGENTINA", 54000.0, 60000.0], ["URUGUAI", 58000.0, 47500.0], ["PARAGUAI", 38000.0, 53000.0], ["BOLÍVIA", 20000.0, 68000.0], ["PERU", 6000.0, 86000.0], ["COLÔMBIA", -24000.0, 83000.0]]:
		bigmap.draw_string(fnt, bp(cl[1], cl[2], sz) - Vector2(30, 0), cl[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color(0, 0, 0, 0.55))
	for c in cities:
		var p = bp(c["x"], c["z"], sz)
		var col = Color(1, 0.3, 0.2) if c == sel_city else (Color(1, 0.85, 0) if c == gps else Color(1, 1, 1))
		bigmap.draw_circle(p, 5.0 if c == sel_city else 3.5, col)
		bigmap.draw_string(fnt, p + Vector2(7, 4), c["n"], HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(0, 0, 0))
	var q = bp(pos.x, pos.z, sz)
	bigmap.draw_set_transform(q, atan2(sin(h), -cos(h)), Vector2.ONE)
	bigmap.draw_colored_polygon(PackedVector2Array([Vector2(10, 0), Vector2(-7, 6), Vector2(-7, -6)]), Color(0.1, 0.35, 0.8))
	bigmap.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	bigmap.draw_rect(Rect2(Vector2.ZERO, sz), Color(0.95, 0.7, 0), false, 3.0)

func draw_mini():
	var w = 180.0
	var sc = w / 3000.0
	var mid = Vector2(w / 2.0, w / 2.0)
	mini.draw_rect(Rect2(0, 0, w, w), Color(0.22, 0.34, 0.22))
	var sx = w / 2.0 + (pos.z + 70.0) * sc
	if sx < w:
		mini.draw_rect(Rect2(sx, 0, w - sx, w), Color(0.17, 0.36, 0.53))
	for r in roads:
		mini.draw_line(Vector2(w / 2.0 + (pos.z - r[1]) * sc, w / 2.0 + (r[0] - pos.x) * sc), Vector2(w / 2.0 + (pos.z - r[3]) * sc, w / 2.0 + (r[2] - pos.x) * sc), Color(0.8, 0.8, 0.8), 2.0)
	var t1 = Vector2(w / 2.0 + (pos.z - 200.0) * sc, w / 2.0 + (-235.0 - pos.x) * sc)
	var t2 = Vector2(w / 2.0 + (pos.z + 70.0) * sc, w / 2.0 + (235.0 - pos.x) * sc)
	mini.draw_rect(Rect2(t1, t2 - t1), Color(0.54, 0.55, 0.56))
	for c in cities:
		mini.draw_circle(Vector2(w / 2.0 + (pos.z - c["z"]) * sc, w / 2.0 + (c["x"] - pos.x) * sc), c["R"] * sc, Color(0.6, 0.62, 0.64))
	for q in shops:
		if absf(q["x"] - pos.x) < 1500.0 and absf(q["z"] - pos.z) < 1500.0:
			var colr = {"loja": Color(0.2, 0.65, 1), "garagem": Color(0.2, 0.65, 1), "posto": Color(0.2, 0.85, 0.4), "carga": Color(1, 0.55, 0.1)}[q["t"]]
			mini.draw_circle(Vector2(w / 2.0 + (pos.z - q["z"]) * sc, w / 2.0 + (q["x"] - pos.x) * sc), 3.0, colr)
	if gps != null:
		var p = Vector2(w / 2.0 + (pos.z - gps["z"]) * sc, w / 2.0 + (gps["x"] - pos.x) * sc)
		var d = p - mid
		var k = minf(1.0, (w / 2.0 - 8.0) / maxf(maxf(absf(d.x), absf(d.y)), 1.0))
		mini.draw_circle(mid + d * k, 6.0, Color(1, 0.2, 0.2))
	mini.draw_set_transform(mid, atan2(sin(h), -cos(h)), Vector2.ONE)
	mini.draw_colored_polygon(PackedVector2Array([Vector2(9, 0), Vector2(-6, 5), Vector2(-6, -5)]), Color(0.1, 0.35, 0.8))
	mini.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	mini.draw_rect(Rect2(0, 0, w, w), Color(0.95, 0.7, 0), false, 3.0)

func draw_arrow():
	if arrow_target == null:
		return
	var tx = arrow_target["x"] if arrow_target is Dictionary else arrow_target.x
	var tz = arrow_target["z"] if arrow_target is Dictionary else arrow_target.z
	var rel = atan2(tx - pos.x, tz - pos.z) - h
	arrow_ctrl.draw_set_transform(Vector2(35, 40), -rel, Vector2.ONE)
	arrow_ctrl.draw_colored_polygon(PackedVector2Array([Vector2(0, -28), Vector2(17, 20), Vector2(0, 10), Vector2(-17, 20)]), Color(1, 0.8, 0.1))
	arrow_ctrl.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

# ---------- cargas e postos ----------
func gen_offers(org):
	offers = []
	var pool = cities.duplicate()
	pool.shuffle()
	for d in pool:
		if d["n"] == org["n"]:
			continue
		if offers.size() >= 5:
			break
		var dist = Vector2(d["x"] - org["x"], d["z"] - org["z"]).length()
		var cg = CARGO[randi() % CARGO.size()]
		var cwr = CW.get(cg, [8, 24])
		var ton = randi_range(cwr[0], cwr[1])
		var pay = (5000.0 + dist * 8.0) * (1.5 if d["c"] != org["c"] else 1.0) * (0.8 + ton / 50.0)
		offers.append({"dest": d, "cargo": cg, "pay": pay, "dist": dist, "ton": ton})

func open_obj(o):
	started = false
	if o["t"] == "carga":
		var org = {"n": "Suape", "c": "Brasil", "x": 0.0, "z": 140.0}
		for c in cities:
			if c["n"] == o["city"]:
				org = c
		gen_offers(org)
		lobby("cargo")
	elif o["t"] == "garagem":
		lobby("garage")
	else:
		lobby("shop")

func find_near():
	for q in shops:
		if absf(q["x"] - pos.x) < 9.0 and absf(q["z"] - pos.z) < 9.0 and Vector2(q["x"] - pos.x, q["z"] - pos.z).length() < 9.0 and absf(speed) < 2.0:
			return q
	return null

func update_hud():
	var hh = int(tod)
	var mm = int((tod - hh) * 60.0)
	var u = 2.237 if int(cfg["mph"]) == 1 else 3.6
	var s = "R$ %s    %d %s    Comb. %d%%    %02d:%02d\n" % [fmt(money), int(absf(speed) * u), "mph" if int(cfg["mph"]) == 1 else "km/h", int(fuel * 100.0), hh, mm]
	if fuel <= 0.0:
		s += "SEM COMBUSTÍVEL! Procure um posto.\n"
	elif fuel < 0.15:
		s += "Combustível baixo!\n"
	var gtxt = "R" if speed < -0.3 else str(gear)
	s += "Câmbio %s · Marcha %s · %d rpm\n" % ["manual" if int(cfg["gear"]) == 1 else "automático", gtxt, int(650.0 + minf(rpm01, 1.15) * 1750.0)]
	if rel_k > 0.0:
		s += "Altitude %d m · Inclinação %s%d%%\n" % [int(pos.y), "+" if grade >= 0.0 else "", int(grade * 100.0)]
	var lm = load_t()
	if lm > 0.0:
		s += "Carga: %d t\n" % int(lm)
	if rain > 0.3:
		s += "Chuva · pista molhada\n" if wet > 0.3 else "Chuva\n"
	elif fogk > 0.3:
		s += "Neblina\n"
	elif wet > 0.3:
		s += "Pista molhada\n"
	s += mission_msg
	if gps != null:
		s += "\nGPS: %s – %.1f km" % [gps["n"], Vector2(gps["x"] - pos.x, gps["z"] - pos.z).length() / 1000.0]
	if near_obj != null:
		if near_obj["t"] == "posto":
			s += "\nAbastecendo… (pare no círculo verde)"
		else:
			s += "\n" + ("Toque em ENTRAR" if touch else "Tecle E") + " · " + near_obj["n"]
	hud.text = s

func contract_logic(dt):
	var d = contract["dest"]
	arrow_target = d
	mission_msg = "Frete: %s (%d t) para %s (%s) · R$ %s\nChegue à Central de Cargas de %s e pare no círculo laranja." % [contract["cargo"], int(contract.get("ton", 0)), d["n"], d["c"], fmt(contract["pay"]), d["n"]]
	if near_obj != null and near_obj["t"] == "carga" and near_obj["city"] == d["n"] and absf(speed) < 1.5:
		money += contract["pay"]
		contract = null
		gps = null
		load_mesh.visible = false
		ring.visible = true
		save_game()
		new_job()

# ---------- salvar ----------
func save_game():
	var cf = ConfigFile.new()
	cf.set_value("g", "money", money)
	cf.set_value("g", "own", own)
	cf.set_value("g", "cur", cur)
	cf.set_value("g", "cfg", cfg)
	cf.save("user://save.cfg")

func load_game():
	var cf = ConfigFile.new()
	if cf.load("user://save.cfg") == OK:
		money = cf.get_value("g", "money", money)
		own = cf.get_value("g", "own", own)
		cur = cf.get_value("g", "cur", cur)
		var lc = cf.get_value("g", "cfg", cfg)
		for k in lc:
			cfg[k] = lc[k]
		if not own.has("volvo750"):
			own["volvo750"] = {"paint": -1, "mo": 0, "fr": 0, "pn": 0}
		var okc = false
		for c in CAT:
			if c[0] == cur:
				okc = true
		if not okc:
			cur = "volvo750"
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
		["BUZ", "horn", vs.x - b * 1.5 - g * 2.0, yb - b * 1.1, b, b * 0.7],
		["MAPA", "map", vs.x - b * 2.5 - g * 3.0, yb - b * 1.1, b, b * 0.7],
		["ENTRAR", "enter", b * 1.0 + g, yb - b * 1.1, b * 1.6, b * 0.7],
		["MAR+", "gup", b * 0.5 + g, yb - b * 2.1, b, b * 0.7],
		["MAR-", "gdn", b * 1.5 + g * 2.0, yb - b * 2.1, b, b * 0.7]]
	te_btn = null
	gear_btns = []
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
		elif d[1] == "gup" or d[1] == "gdn":
			gear_btns.append(tb)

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
	build_map_ui(root)
	set_btn = Button.new()
	set_btn.text = "CONFIGURAÇÕES"
	set_btn.custom_minimum_size = Vector2(250, 54)
	set_btn.pressed.connect(open_set)
	set_btn.visible = false
	root.add_child(set_btn)
	set_pn = PanelContainer.new()
	set_pn.visible = false
	root.add_child(set_pn)
	var sc2 = ScrollContainer.new()
	sc2.custom_minimum_size = Vector2(520, 560)
	set_pn.add_child(sc2)
	set_box = VBoxContainer.new()
	set_box.custom_minimum_size = Vector2(490, 0)
	sc2.add_child(set_box)
	get_viewport().size_changed.connect(place_set)
	place_set()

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
	elif tab == "cargo":
		lab("Central de Cargas")
		lab(info)
		if contract != null:
			lab("Frete ativo: %s (%d t) para %s (R$ %s)" % [contract["cargo"], int(contract.get("ton", 0)), contract["dest"]["n"], fmt(contract["pay"])])
			bt("Cancelar frete (−R$ 5.000)", cancel_contract)
		else:
			lab("Escolha um frete. Fretes para outros países pagam 50% a mais.")
			for o in offers:
				bt("%s %d t → %s (%s) %.1f km · R$ %s" % [o["cargo"], int(o["ton"]), o["dest"]["n"], o["dest"]["c"], o["dist"] / 1000.0, fmt(o["pay"])], func(): take(o))
		bt("Voltar", back)
	else:
		lab("Configurações")
		gameplay_opts(lp_box)
		lab("Qualidade gráfica")
		var hq = HBoxContainer.new()
		lp_box.add_child(hq)
		for q in 3:
			bt(["Baixa", "Média", "Alta"][q] + (" ✓" if cfg["q"] == q else ""), func(): set_cfg("q", q), hq)
		lab("Volume: %d" % int(cfg["vol"]))
		var hv = HBoxContainer.new()
		lp_box.add_child(hv)
		bt("−", func(): bump("vol", -10.0, 0.0, 100.0), hv)
		bt("+", func(): bump("vol", 10.0, 0.0, 100.0), hv)
		lab("Sensibilidade da câmera: %.1f" % cfg["sens"])
		var hs = HBoxContainer.new()
		lp_box.add_child(hs)
		bt("−", func(): bump("sens", -0.1, 0.3, 3.0), hs)
		bt("+", func(): bump("sens", 0.1, 0.3, 3.0), hs)
		bt("Velocímetro: " + ("mph" if cfg["mph"] == 1 else "km/h"), func(): set_cfg("mph", 1 - cfg["mph"]))
		bt("Minimapa: " + ("ligado" if cfg["mini"] == 1 else "desligado"), func(): set_cfg("mini", 1 - cfg["mini"]))
		bt("Faróis automáticos à noite: " + ("sim" if cfg["lights"] == 1 else "não"), func(): set_cfg("lights", 1 - cfg["lights"]))
		bt("Sair do jogo", func(): get_tree().quit())
		bt("Voltar", back)

func back():
	set_truck(cur)
	lobby("home")

func set_cfg(k, v):
	cfg[k] = v
	apply_cfg()
	save_game()
	if set_open:
		set_panel()
	else:
		lobby("cfg")

func bump(k, d, lo, hi):
	cfg[k] = snappedf(clampf(cfg[k] + d, lo, hi), 0.1)
	apply_cfg()
	save_game()
	lobby("cfg")

func apply_cfg():
	var q = int(cfg["q"])
	sun.shadow_enabled = q > 0
	sun.directional_shadow_max_distance = 120.0 if q == 1 else 220.0
	cam.far = [500.0, 900.0, 1500.0][q]
	get_viewport().msaa_3d = Viewport.MSAA_4X if q == 2 else Viewport.MSAA_DISABLED
	mini.visible = int(cfg["mini"]) == 1
	var fx = q == 2 and RenderingServer.get_rendering_device() != null
	env_ref.ssao_enabled = fx
	env_ref.glow_enabled = fx
	env_ref.adjustment_enabled = fx
	env_ref.adjustment_saturation = 1.12
	env_ref.adjustment_contrast = 1.06
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS if q == 2 else DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
	var rl = clampi(int(cfg["rel"]), 0, 2)
	if rl != rel_lv:
		rel_lv = rl
		apply_relief()
	ter_cell = Vector2(1e9, 1e9)
	var ra = 250 if q == 0 else 450
	if rain_fx != null and rain_fx.amount != ra:
		rain_fx.amount = ra

func take(o):
	contract = o
	gps = o["dest"]
	load_mesh.material_override = mat(CC[randi() % CC.size()])
	load_mesh.visible = true
	load_mesh.position = Vector3(0, 3.05, -6.3)
	ring.visible = false
	start_game()

func cancel_contract():
	contract = null
	gps = null
	money = maxf(0.0, money - 5000.0)
	load_mesh.visible = false
	ring.visible = true
	new_job()
	lobby("cargo")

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

# ---------- relevo ----------
func ter_base(x, z):
	if rel_k <= 0.0:
		return 0.0
	var m = smoothstep(200.0, 700.0, z)
	if m <= 0.0:
		return 0.0
	var dx = maxf(absf(x) - 300.0, 0.0)
	var dz = maxf(maxf(-100.0 - z, z - 260.0), 0.0)
	m *= smoothstep(0.0, 700.0, sqrt(dx * dx + dz * dz))
	if m <= 0.0:
		return 0.0
	for c in cities:
		var ex = x - c["x"]
		var ez = z - c["z"]
		var d = sqrt(ex * ex + ez * ez) - c["R"] - 60.0
		if d < 600.0:
			m *= smoothstep(0.0, 600.0, d)
			if m <= 0.0:
				return 0.0
	var s = 0.45 + 0.75 * (0.5 + 0.5 * sin(x * 0.00031 + z * 0.00023 + 1.0))
	var f = 26.0 * sin(x * 0.00224 + sin(z * 0.0011) * 1.7 + 0.4) * sin(z * 0.0017 + 1.3)
	f += 9.0 * sin(x * 0.0045 + z * 0.0038 + 0.7)
	f += 3.0 * sin(x * 0.011 - z * 0.009 + 2.1)
	f = (f + 7.0) * s
	if f <= 0.0:
		return 0.0
	return f * f / (f + 8.0) * m * rel_k

func ter_h(x, z, chk = true):
	if rel_k <= 0.0:
		return 0.0
	if not chk:
		return ter_base(x, z)
	var best = 1e18
	var bx = x
	var bz = z
	for r in roads:
		var dx = r[2] - r[0]
		var dz = r[3] - r[1]
		var t = clampf(((x - r[0]) * dx + (z - r[1]) * dz) / (dx * dx + dz * dz), 0.0, 1.0)
		var qx = r[0] + t * dx
		var qz = r[1] + t * dz
		var d2 = (qx - x) * (qx - x) + (qz - z) * (qz - z)
		if d2 < best:
			best = d2
			bx = qx
			bz = qz
	var hh = ter_base(x, z)
	if best < 14400.0:
		var w = 1.0 - smoothstep(40.0, 120.0, sqrt(best))
		if w > 0.0:
			hh = lerpf(hh, ter_base(bx, bz), w)
	return hh

func ter_y(x, z):
	if rel_k <= 0.0:
		return 0.0
	var ix = floori(x / 400.0)
	var iz = floori(z / 400.0)
	var key = Vector2i(ix, iz)
	if not ter_hg.has(key):
		return ter_h(x, z)
	var a = ter_hg[key]
	if a.size() == 0:
		return 0.0
	var u = (x - ix * 400.0) / 25.0
	var v = (z - iz * 400.0) / 25.0
	var i0 = clampi(floori(u), 0, 15)
	var j0 = clampi(floori(v), 0, 15)
	var fu = u - i0
	var fv = v - j0
	var b = j0 * 17 + i0
	return lerpf(lerpf(a[b], a[b + 1], fu), lerpf(a[b + 17], a[b + 18], fu), fv)

func ter_make(ix, iz):
	var key = Vector2i(ix, iz)
	var n = 16
	var cs = 25.0
	var x0 = ix * 400.0
	var z0 = iz * 400.0
	var w = n + 3
	var hg = PackedFloat32Array()
	hg.resize(w * w)
	var mx = 0.0
	var chk = false
	for r in roads:
		if segd(x0 + 200.0, z0 + 200.0, r) < 420.0:
			chk = true
	for j in w:
		for i in w:
			var v = ter_h(x0 + (i - 1) * cs, z0 + (j - 1) * cs, chk)
			hg[j * w + i] = v
			if v > mx:
				mx = v
	var inner = PackedFloat32Array()
	if mx < 0.03:
		ter_hg[key] = inner
		ter_tiles[key] = null
		return
	inner.resize((n + 1) * (n + 1))
	var verts = PackedVector3Array()
	var nrm = PackedVector3Array()
	var idx = PackedInt32Array()
	for j in range(n + 1):
		for i in range(n + 1):
			var c = (j + 1) * w + (i + 1)
			var y = hg[c]
			inner[j * (n + 1) + i] = y
			verts.append(Vector3(x0 + i * cs, y - 0.07, z0 + j * cs))
			var gx = (hg[c - 1] - hg[c + 1]) / (2.0 * cs)
			var gz = (hg[c - w] - hg[c + w]) / (2.0 * cs)
			nrm.append(Vector3(gx, 1.0, gz).normalized())
	for j in n:
		for i in n:
			var q = j * (n + 1) + i
			idx.append(q)
			idx.append(q + 1)
			idx.append(q + n + 1)
			idx.append(q + 1)
			idx.append(q + n + 2)
			idx.append(q + n + 1)
	var arr = []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts
	arr[Mesh.ARRAY_NORMAL] = nrm
	arr[Mesh.ARRAY_INDEX] = idx
	var am = ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var mi = MeshInstance3D.new()
	mi.mesh = am
	mi.material_override = grass_mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)
	ter_tiles[key] = mi
	ter_hg[key] = inner

func ter_update():
	if rel_k <= 0.0:
		return
	var cx = floori(pos.x / 400.0)
	var cz = floori(pos.z / 400.0)
	if Vector2(cx, cz) == ter_cell:
		return
	ter_cell = Vector2(cx, cz)
	var rad = [2, 3, 4][clampi(int(cfg["q"]), 0, 2)]
	var need = {}
	for i in range(-rad, rad + 1):
		for j in range(-rad, rad + 1):
			need[Vector2i(cx + i, cz + j)] = true
	for k in ter_tiles.keys():
		if not need.has(k):
			var nd = ter_tiles[k]
			if nd != null:
				nd.queue_free()
			ter_tiles.erase(k)
			ter_hg.erase(k)
	ter_queue = []
	for k in need.keys():
		if not ter_tiles.has(k):
			ter_queue.append(k)
	ter_queue.sort_custom(func(p1, p2): return Vector2(p1.x - cx, p1.y - cz).length() > Vector2(p2.x - cx, p2.y - cz).length())

func ter_step():
	if ter_queue.is_empty():
		return
	var k = ter_queue.pop_back()
	if ter_tiles.has(k):
		return
	ter_make(k.x, k.y)

func build_road_meshes():
	for nd in road_nodes:
		if is_instance_valid(nd):
			nd.queue_free()
	road_nodes = []
	for r in roads:
		var a = Vector2(r[0], r[1])
		var b = Vector2(r[2], r[3])
		var L = a.distance_to(b)
		var dir = (b - a) / L
		var rt = Vector2(-dir.y, dir.x)
		var steps = maxi(1, int(ceil(L / 25.0)))
		var ds = L / float(steps)
		var i0 = 0
		while i0 < steps:
			var i1 = mini(i0 + 80, steps)
			var verts = PackedVector3Array()
			var nrm = PackedVector3Array()
			var uvs = PackedVector2Array()
			var idx = PackedInt32Array()
			for i in range(i0, i1 + 1):
				var sd = float(i) * ds
				var pc = a + dir * sd
				var y = ter_base(pc.x, pc.y) + 0.04
				var pl = pc + rt * 7.0
				var pr = pc - rt * 7.0
				verts.append(Vector3(pl.x, y, pl.y))
				verts.append(Vector3(pr.x, y, pr.y))
				nrm.append(Vector3.UP)
				nrm.append(Vector3.UP)
				uvs.append(Vector2(0.0, sd / 16.0))
				uvs.append(Vector2(1.0, sd / 16.0))
			for k in range(i1 - i0):
				var q = k * 2
				idx.append(q)
				idx.append(q + 1)
				idx.append(q + 2)
				idx.append(q + 1)
				idx.append(q + 3)
				idx.append(q + 2)
			var arr = []
			arr.resize(Mesh.ARRAY_MAX)
			arr[Mesh.ARRAY_VERTEX] = verts
			arr[Mesh.ARRAY_NORMAL] = nrm
			arr[Mesh.ARRAY_TEX_UV] = uvs
			arr[Mesh.ARRAY_INDEX] = idx
			var am = ArrayMesh.new()
			am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
			var mi = MeshInstance3D.new()
			mi.mesh = am
			mi.material_override = road_mat
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			add_child(mi)
			road_nodes.append(mi)
			i0 = i1

func apply_relief():
	rel_k = [0.0, 0.5, 1.0][clampi(rel_lv, 0, 2)]
	for k in ter_tiles.keys():
		var nd = ter_tiles[k]
		if nd != null:
			nd.queue_free()
	ter_tiles = {}
	ter_hg = {}
	ter_queue = []
	ter_cell = Vector2(1e9, 1e9)
	build_road_meshes()
	for q in shops:
		if q.has("ring"):
			q["ring"].position.y = ter_y(q["x"], q["z"])
	for g in hwy_nodes:
		g.position.y = ter_y(g.position.x, g.position.z)
	tree_cell = Vector2(1e9, 1e9)
	posts_cell = Vector2(1e9, 1e9)
	ter_update()
	for i in 4:
		ter_step()

# ---------- clima ----------
func update_weather(dt):
	var mode = int(cfg["wx"])
	if mode == 0:
		wx_t -= dt
		if wx_t <= 0.0:
			var q = randf()
			wx_tg = 0 if q < 0.5 else (1 if q < 0.78 else 2)
			wx_t = randf_range(150.0, 360.0)
	else:
		wx_tg = [0, 0, 1, 2][mode]
	rain = move_toward(rain, 1.0 if wx_tg == 1 else 0.0, dt / 12.0)
	fogk = move_toward(fogk, 1.0 if wx_tg == 2 else 0.0, dt / 12.0)
	var wt = 1.0 if rain > 0.25 else 0.0
	wet = move_toward(wet, wt, dt / (10.0 if wt > 0.5 else 60.0))
	if absf(wet - wet_last) > 0.01:
		wet_last = wet
		road_mat.albedo_color = Color(1, 1, 1).darkened(0.4 * wet)
		road_mat.roughness = lerpf(0.9, 0.3, wet)
		asph_mat.albedo_color = Color(1, 1, 1).darkened(0.4 * wet)
		asph_mat.roughness = lerpf(0.9, 0.3, wet)
		grass_mat.albedo_color = Color(1, 1, 1).darkened(0.22 * wet)

func build_rain():
	rain_fx = CPUParticles3D.new()
	rain_fx.amount = 450
	rain_fx.lifetime = 0.8
	rain_fx.local_coords = false
	rain_fx.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	rain_fx.set("emission_box_extents", Vector3(22.0, 0.5, 22.0))
	rain_fx.set("preprocess", 0.8)
	rain_fx.direction = Vector3(0, -1, 0)
	rain_fx.spread = 2.0
	rain_fx.gravity = Vector3(0, -22.0, 0)
	rain_fx.initial_velocity_min = 14.0
	rain_fx.initial_velocity_max = 18.0
	var bm = BoxMesh.new()
	bm.size = Vector3(0.025, 0.9, 0.025)
	rain_fx.mesh = bm
	rain_mat = StandardMaterial3D.new()
	rain_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rain_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	rain_mat.albedo_color = Color(0.75, 0.82, 0.9, 0.1)
	rain_fx.material_override = rain_mat
	rain_fx.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	rain_fx.emitting = false
	add_child(rain_fx)

# ---------- configurações durante o jogo ----------
func open_set():
	set_open = true
	set_pn.visible = true
	set_panel()

func close_set():
	set_open = false
	set_pn.visible = false

func set_panel():
	for c in set_box.get_children():
		c.queue_free()
	lab("Configurações de direção", set_box)
	gameplay_opts(set_box)
	bt("Fechar", close_set, set_box)

func opt_row(par, title, items, key):
	lab(title, par)
	var hb = HBoxContainer.new()
	par.add_child(hb)
	for i in items.size():
		bt(items[i] + (" ✓" if int(cfg[key]) == i else ""), func(): set_cfg(key, i), hb)

func gameplay_opts(par):
	opt_row(par, "Câmbio", ["Automático", "Manual"], "gear")
	if int(cfg["gear"]) == 1:
		lab("Subir marcha: tecla X ou PgUp (botão MAR+). Descer marcha: Z ou PgDn (botão MAR-).", par)
	opt_row(par, "Peso da carga (afeta frenagem, subidas e curvas)", ["Desligado", "Ligado"], "wload")
	lab("Carga atual: %d t" % int(load_t()) if int(cfg["wload"]) == 1 else "Peso da carga desligado.", par)
	opt_row(par, "Relevo (ladeiras e serras)", ["Desligado", "Suave", "Forte"], "rel")
	opt_row(par, "Clima", ["Automático", "Limpo", "Chuva", "Neblina"], "wx")

func place_set():
	var vs = get_viewport().get_visible_rect().size
	set_btn.position = Vector2((vs.x - 250.0) / 2.0, 8.0)
	set_pn.position = Vector2((vs.x - 540.0) / 2.0, maxf(8.0, (vs.y - 620.0) / 2.0))
