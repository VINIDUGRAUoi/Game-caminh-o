extends Node3D

const CC = [0x1f4e9c, 0xb3261e, 0xe07b1a, 0x6b7480, 0x2f7d4f, 0xd9d9d9, 0x8a5a2b, 0x1c7c8c]
const CAT = [["volvo750", "Volvo FH 750", 0], ["vw24280", "VW Constellation 24.280", 520000], ["cam3", "Caminhão Especial", 780000], ["scania", "Scania R 450", 640000], ["merc", "Mercedes-Benz Actros", 720000], ["daf", "DAF XF 530", 690000]]
const STATS = {"volvo750": [28.0, 1.0, 1.0, 1.0], "vw24280": [26.0, 0.9, 1.0, 1.1], "cam3": [24.0, 1.15, 1.1, 0.9], "scania": [30.0, 1.05, 1.0, 1.0], "merc": [29.0, 1.0, 1.1, 1.05], "daf": [31.0, 1.1, 0.95, 1.0]}
const DEFC = {"scania": 0x1f4e9c, "merc": 0xc7ccd1, "daf": 0xf2f2f2}
const TRL = [["bau", "Baú / contêiner", 0], ["tanque", "Tanque (líquidos)", 190000], ["cacamba", "Caçamba (granel)", 160000]]
const PAL = [-1, 0xc0392b, 0x1f4e9c, 0x2f7d4f, 0xe07b1a, 0x222222, 0xd9d9d9, 0xf2c200]
const CABS = {"fh540": Vector3(0.6, 1.85, 2.1), "volvo750": Vector3(0.62, 1.78, 2.4), "vw24280": Vector3(0.55, 1.45, 2.75), "cam3": Vector3(0.62, 1.7, 2.4)}
const HUBS = {"volvo750": [[2.75, true], [-0.4, false]], "vw24280": [[3.3, true], [-2.1, false], [-3.4, false]], "cam3": [[3.1, true], [0.0, false]]}
const CITYDEF = [["Recife", "Brasil", 40, 5, 6], ["João Pessoa", "Brasil", 115, 0, 5], ["Natal", "Brasil", 290, -20, 5], ["Fortaleza", "Brasil", 515, -385, 6], ["Maceió", "Brasil", -140, -85, 5], ["Salvador", "Brasil", -510, -385, 7], ["Brasília", "Brasil", -820, -1420, 6], ["Rio de Janeiro", "Brasil", -1600, -910, 8], ["São Paulo", "Brasil", -1690, -1280, 9], ["Buenos Aires", "Argentina", -2890, -2570, 9], ["Montevidéu", "Uruguai", -2930, -2330, 5], ["Assunção", "Paraguai", -1860, -2500, 5], ["La Paz", "Bolívia", -890, -3650, 5], ["Lima", "Peru", -400, -4610, 8], ["Bogotá", "Colômbia", 1440, -4300, 8]]
const DEAL = ["Recife", "Fortaleza", "Salvador", "Brasília", "Rio de Janeiro", "São Paulo"]
const SHOPN = ["Supermercado", "Padaria", "Farmácia", "Borracharia", "Oficina Mecânica", "Restaurante", "Autopeças", "Banco", "Hotel", "Churrascaria", "Loja de Pneus", "Lanchonete"]
const CARGO = ["Eletrônicos", "Alimentos", "Peças de motor", "Bebidas", "Móveis", "Medicamentos", "Café", "Roupas", "Vidros", "Combustível", "Produtos químicos", "Areia", "Grãos"]
const CTABS = ["Direção", "Mundo", "Gráficos", "Controles", "Som e tela"]
const STABS = ["Geral", "Economia", "Segurança", "Conquistas"]
const REPN = ["Iniciante", "Conhecido", "Confiável", "Respeitado", "Lendário"]
const SK = [["adr", "ADR (cargas perigosas)", "Libera cargas perigosas. Cada nível: +10% no pagamento delas."], ["frag", "Carga frágil", "Libera cargas frágeis. Cada nível: +10% no pagamento e -20% de dano à carga."], ["long", "Longa distância", "Cada nível: +8% em fretes acima de 20 km."], ["jit", "Entrega no prazo", "Cada nível: +10% em fretes com prazo apertado."], ["eco", "Direção econômica", "Cada nível: -8% no consumo de combustível."]]
const WATER_SHADER = """
shader_type spatial;
uniform vec3 deep_col : source_color = vec3(0.03, 0.18, 0.32);
uniform vec3 shal_col : source_color = vec3(0.12, 0.45, 0.58);
varying vec3 wp;
float hs(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}
float vn(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hs(i), hs(i + vec2(1.0, 0.0)), f.x), mix(hs(i + vec2(0.0, 1.0)), hs(i + vec2(1.0, 1.0)), f.x), f.y);
}
void vertex() {
	wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}
void fragment() {
	vec2 p = wp.xz * 0.06;
	float t = TIME * 0.12;
	float a = vn(p * 2.0 + vec2(t, t * 0.6));
	float b = vn(p * 5.0 - vec2(t * 1.4, t));
	float c = vn(p * 11.0 + vec2(t * 2.0, -t * 1.5));
	vec3 nw = normalize(vec3((a - 0.5) * 0.5 + (b - 0.5) * 0.35 + (c - 0.5) * 0.2, 1.0, (vn(p * 3.0 + vec2(7.3, t)) - 0.5) * 0.5 + (b - 0.5) * 0.3));
	NORMAL = normalize((VIEW_MATRIX * vec4(nw, 0.0)).xyz);
	float fr = pow(1.0 - clamp(dot(NORMAL, normalize(VIEW)), 0.0, 1.0), 3.0);
	ALBEDO = mix(deep_col, shal_col, clamp(a * 0.5 + fr * 0.6, 0.0, 1.0));
	ROUGHNESS = 0.1;
	METALLIC = 0.15;
	SPECULAR = 0.7;
}
"""
const FRAG = ["Eletrônicos", "Medicamentos", "Vidros", "Móveis"]
const HAZ = ["Combustível", "Produtos químicos"]
const NEEDT = {"Combustível": "tanque", "Produtos químicos": "tanque", "Areia": "cacamba", "Grãos": "cacamba"}
const ACH = [["first", "Primeira entrega", "Conclua um frete."], ["d10", "Profissional", "Conclua 10 entregas."], ["d50", "Veterano da estrada", "Conclua 50 entregas."], ["km100", "Na estrada", "Rode 100 km."], ["km1000", "Rodoviário", "Rode 1.000 km."], ["clean5", "Motorista exemplar", "5 entregas seguidas sem multa."], ["rich", "Milionário", "Tenha R$ 1.000.000."], ["fleet", "Dono de frota", "Tenha 3 caminhões."], ["rep50", "Nome respeitado", "Chegue a 50 de reputação."], ["hazard", "Carga perigosa", "Entregue uma carga perigosa."], ["fragile", "Mãos de seda", "Entregue carga frágil com 90% ou mais de integridade."], ["driver", "Chefe", "Contrate um motorista."]]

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
const CW = {"Eletrônicos": [6, 16], "Alimentos": [12, 28], "Peças de motor": [18, 32], "Bebidas": [16, 30], "Móveis": [8, 20], "Medicamentos": [4, 12], "Café": [14, 28], "Roupas": [5, 14], "Vidros": [6, 16], "Combustível": [20, 32], "Produtos químicos": [15, 28], "Areia": [10, 30], "Grãos": [14, 30]}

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
var cfg = {"q": 1, "vol": 70, "sens": 1.0, "mph": 0, "mini": 1, "lights": 1, "gear": 0, "wload": 1, "rel": 1, "wx": 0, "ctl": 0, "bscale": 1.0, "bpos": {}, "lowp": 0, "tiltinv": 0, "mirr": 0, "radio": 0, "ui": 0}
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
var cfg_tab = 0
var home_ui
var hm_left
var hm_right
var hm_bar
var hm_drive
var hm_drive_lbl
var hm_clock
var hm_chips
var hm_name
var hm_lvl
var hm_money
var hm_fleet
var hm_stats
var icon_cache = {}
var cur_tab = "home"
var hud_r
var hr_sb
var sel_g = 0
var sel_btns = []
var hazard = false
var lamp_mode = 0
var stars
var star_mat
var moon
var moon_l
var tail_mat
var wipers = []
var rad_n = 0.0
var cl_lbl
var smoke_mat
var zebra_mat
var pinch_d = 0.0
var city_mat
var cruise = 0.0
var dash
var xp = 0.0
var skills = {"adr": 0, "frag": 0, "long": 0, "jit": 0, "eco": 0}
var stats_tab = 0
var dmg = 0.0
var maxe = 28.0
var fatigue = 0.0
var fat_prev = 0.0
var rep = 10.0
var stats = {"km": 0.0, "deliv": 0, "fines": 0, "crashes": 0, "earned": 0.0, "vmax": 0.0, "time": 0.0, "ontime": 0, "clean": 0}
var ach = {}
var drivers = {}
var drv_t = 0.0
var slot = 1
var note_txt = ""
var note_t = 0.0
var note_lbl
var fat_ov
var fine_cd = 0.0
var police_cd = 0.0
var cargo_hp = 100.0
var ctime = 0.0
var smoke_fx
var autosave_t = 0.0
var cps = []
var drowsy_t = 0.0
var drowsy_dir = 1.0
var drowsy_wait = 6.0
var ach_t = 2.0
var own_tr = {"bau": true}
var steer_in = 0.0
var wang = 0.0
var wheel_ctl
var wheel_finger = -1
var wheel_a0 = 0.0
var tilt0 = 0.0
var edit_mode = false
var edit_done
var tb_list = []
var edit_drag = null
var lr_btns = []
var load_bar
var load_n = 0
var lowp_on = 0
var mir_vp_l
var mir_vp_r
var mir_cam_l
var mir_cam_r
var mir_tr_l
var mir_tr_r
var sig_t = 0.0
var sig_dir = 0.0
var sig_ph = 0.0
var tick_t = 0.0
var hiss = 0.0
var ph5 = 0.0
var lp1 = 0.0
var nz2 = 0.0
var amb = 0.0
var prev_spd = 0.0
var tr_cur = "bau"
var trl_tank
var trl_dump
var lights = []
var peds = []
var light_cell = Vector2(1e9, 1e9)
var light_mats = []
var viol_cd = 0.0
var ped_cd = 0.0
var hitched = true
var trailer_world_pos = Vector3.ZERO
var trailer_world_rot = Vector3.ZERO
var air_pressure = 0.0
var job_size = "20"

func load_step(t):
	load_lbl.text = "Carregando: " + t + "…"
	var pr = {"iniciando": 5, "texturas": 15, "ambiente": 22, "porto": 28, "cidades e estradas": 40, "relevo": 60, "vegetação e céu": 72, "caminhão": 80, "trânsito": 88, "interface": 94, "finalizando": 98}.get(t, 0)
	load_bar.value = maxf(load_bar.value, float(pr))
	await get_tree().process_frame

func _ready():
	RenderingServer.set_default_clear_color(Color(0.04, 0.07, 0.1))
	var ll = CanvasLayer.new()
	add_child(ll)
	var lv = get_viewport().get_visible_rect().size
	var lbg = ColorRect.new()
	lbg.color = Color(0.04, 0.07, 0.1)
	lbg.size = lv
	ll.add_child(lbg)
	var ltt = Label.new()
	ltt.text = "SIMULADOR PORTO"
	ltt.add_theme_font_size_override("font_size", 72)
	ltt.add_theme_color_override("font_color", Color(0.95, 0.7, 0.0))
	ltt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ltt.size = Vector2(lv.x, 100)
	ltt.position = Vector2(0, lv.y * 0.26)
	ll.add_child(ltt)
	var lst = Label.new()
	lst.text = "Caminhoneiro · América do Sul"
	lst.add_theme_font_size_override("font_size", 28)
	lst.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lst.size = Vector2(lv.x, 40)
	lst.position = Vector2(0, lv.y * 0.26 + 100.0)
	ll.add_child(lst)
	load_bar = ProgressBar.new()
	load_bar.size = Vector2(lv.x * 0.5, 18)
	load_bar.position = Vector2(lv.x * 0.25, lv.y * 0.62)
	load_bar.max_value = 100.0
	load_bar.show_percentage = false
	ll.add_child(load_bar)
	load_lbl = Label.new()
	load_lbl.add_theme_font_size_override("font_size", 26)
	load_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	load_lbl.size = Vector2(lv.x, 40)
	load_lbl.position = Vector2(0, lv.y * 0.62 + 30.0)
	ll.add_child(load_lbl)
	await load_step("iniciando")
	randomize()
	touch = DisplayServer.is_touchscreen_available()
	cfg["q"] = 0 if touch else 2
	cfg["ui"] = 1 if touch else 0
	var keys = {"acc": [KEY_W, KEY_UP], "brk": [KEY_S, KEY_DOWN], "left": [KEY_A, KEY_LEFT], "right": [KEY_D, KEY_RIGHT], "hand": [KEY_SPACE], "cam": [KEY_C], "reset": [KEY_R], "enter": [KEY_E], "horn": [KEY_H], "map": [KEY_M], "gup": [KEY_X, KEY_PAGEUP], "gdn": [KEY_Z, KEY_PAGEDOWN], "cruise": [KEY_V], "radio": [KEY_N], "sigl": [KEY_COMMA], "sigr": [KEY_PERIOD], "hazard": [KEY_B], "lamp": [KEY_L], "hitch": [KEY_G]}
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
	cam.near = 0.1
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
	build_checkpoints()
	await load_step("vegetação e céu")
	build_trees()
	build_clouds()
	build_posts()
	build_rain()
	build_night()
	build_lights_pool()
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
	set_trailer(tr_cur)
	new_job()
	apply_cfg()
	refresh_k()
	lobby("home")
	ll.queue_free()
	var bp = get_parent()
	if bp != null:
		for n in bp.get_children():
			if n is CanvasLayer:
				n.queue_free()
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
	for x in [-0.6, 0.6]:
		box(trailer, Vector3(0.22, 0.4, 12.4), 0x2a2a2a, Vector3(x, 1.55, -6.3))
		box(trailer, Vector3(0.5, 0.06, 12.4), 0x222222, Vector3(x, 1.36, -6.3))
	var z = -1.0
	while z > -12.0:
		box(trailer, Vector3(2.3, 0.14, 0.2), 0x2a2a2a, Vector3(0, 1.48, z))
		z -= 1.4
	box(trailer, Vector3(2.4, 0.12, 1.6), 0x3a3a3a, Vector3(0, 1.4, -0.9))
	for x in [-0.95, 0.95]:
		box(trailer, Vector3(0.14, 0.95, 0.14), 0x555555, Vector3(x, 0.95, -3.4))
		box(trailer, Vector3(0.5, 0.06, 0.4), 0x555555, Vector3(x, 0.48, -3.4))
	box(trailer, Vector3(1.9, 0.08, 0.08), 0x555555, Vector3(0, 0.9, -3.4))
	for zz in [-9.0, -10.3, -11.6]:
		box(trailer, Vector3(2.6, 0.16, 0.16), 0x1a1a1a, Vector3(0, 0.5, zz))
		for x in [-0.6, 0.6]:
			box(trailer, Vector3(0.16, 0.12, 1.1), 0x3d3d3d, Vector3(x, 0.72, zz))
			box(trailer, Vector3(0.14, 0.55, 0.14), 0x3d3d3d, Vector3(x, 1.08, zz))
		for x in [-1.14, -0.82, 0.82, 1.14]:
			wheel(trailer, x, 0.5, zz, 0.5, 0.3)
	for x in [-1.08, 1.08]:
		box(trailer, Vector3(0.7, 0.05, 4.1), 0x222222, Vector3(x, 1.12, -10.3))
		box(trailer, Vector3(0.04, 0.32, 4.1), 0x222222, Vector3(x * 1.24, 0.98, -10.3))
		box(trailer, Vector3(0.5, 0.45, 0.04), 0x111111, Vector3(x, 0.5, -12.5))
	box(trailer, Vector3(2.4, 0.3, 0.2), 0x2a2a2a, Vector3(0, 1.25, -12.5))
	box(trailer, Vector3(2.4, 0.14, 0.16), 0x666666, Vector3(0, 0.78, -12.7))
	for x in [-1.0, 1.0]:
		box(trailer, Vector3(0.1, 0.5, 0.1), 0x666666, Vector3(x, 1.03, -12.6))
	trl_tank = Node3D.new()
	trailer.add_child(trl_tank)
	var tcm = MeshInstance3D.new()
	var tcy = CylinderMesh.new()
	tcy.top_radius = 1.3
	tcy.bottom_radius = 1.3
	tcy.height = 12.0
	tcm.mesh = tcy
	tcm.material_override = mat(0xc9ced2)
	tcm.rotation.x = PI / 2.0
	tcm.position = Vector3(0, 2.9, -6.3)
	trl_tank.add_child(tcm)
	trl_dump = Node3D.new()
	trailer.add_child(trl_dump)
	box(trl_dump, Vector3(2.6, 0.3, 12.2), 0xe07b1a, Vector3(0, 1.75, -6.3))
	for sx in [-1.3, 1.3]:
		box(trl_dump, Vector3(0.2, 1.7, 12.2), 0xe07b1a, Vector3(sx, 2.7, -6.3))
	for zz in [-0.2, -12.4]:
		box(trl_dump, Vector3(2.6, 1.7, 0.2), 0xe07b1a, Vector3(0, 2.7, zz))
	trl_tank.visible = false
	trl_dump.visible = false
	load_mesh = box(trailer, Vector3(2.6, 2.6, 12.2), 0x1f4e9c, Vector3(0, 3.05, -6.3))
	lm_vis(false)
	build_interior()
	build_lights()
	build_smoke()

func set_truck(id):
	show_id = id
	if model:
		model.queue_free()
		model = null
	body_meshes = []
	wheels_mod = []
	hz_model = 1.5
	var path = "res://t_%s.glb" % id
	if int(cfg["lowp"]) == 0 and ResourceLoader.exists(path):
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
	box(cabn, Vector3(2.2, 0.28, 0.5), 0x1c1d20, Vector3(-0.6, 0.32, 1.0))
	box(cabn, Vector3(0.46, 0.15, 0.04), 0x0b2a3a, Vector3(0.0, 0.5, 0.9))
	cl_lbl = Label3D.new()
	cl_lbl.font_size = 40
	cl_lbl.pixel_size = 0.0014
	cl_lbl.modulate = Color(0.3, 1.0, 0.5)
	cl_lbl.position = Vector3(0.0, 0.5, 0.875)
	cl_lbl.rotation.y = PI
	cl_lbl.double_sided = false
	cabn.add_child(cl_lbl)
	wipers = []
	for wx in [-0.3, 0.5]:
		var wpv = Node3D.new()
		wpv.position = Vector3(wx, 0.42, 1.3)
		cabn.add_child(wpv)
		box(wpv, Vector3(0.02, 0.5, 0.02), 0x111111, Vector3(0, 0.25, 0))
		wipers.append(wpv)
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
	if cl_lbl != null:
		cl_lbl.visible = cab_view and started
		var gt = "R" if speed < -0.3 else str(gear)
		cl_lbl.text = "%d km/h  M%s\n%d%% comb." % [int(absf(speed) * 3.6), gt, int(fuel * 100.0)]
	var wa = (0.5 + 0.5 * sin(clock_t * 4.5)) * 1.1 if rain > 0.25 else 0.0
	for wpv in wipers:
		wpv.visible = cab_view and started
		wpv.rotation.z = wa - 0.55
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
	var col = Color.hex((DEFC.get(show_id, 0xf2f2f2) << 8) | 0xff) if c < 0 else Color.hex((c << 8) | 0xff)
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
	var stt = STATS.get(cur, [28.0, 1.0, 1.0, 1.0])
	maxs = stt[0] + 3.0 * o["mo"]
	acc = stt[1] + 0.2 * o["mo"]
	brk = stt[2] + 0.25 * o["fr"]
	strg = stt[3] + 0.08 * o["pn"]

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
	if gear < 6 and v > maxe * GT[gear] * 0.85:
		gear += 1
		gear_cd = 0.6
	elif gear > 1 and v < maxe * GT[gear - 1] * 0.72:
		gear -= 1
		gear_cd = 0.4

func load_t():
	if not hitched:
		return 0.0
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
	maxe = maxs * (1.0 - 0.3 * dmg / 100.0)
	var thr_k = 1.0
	if Input.is_action_just_pressed("cruise"):
		cruise = 0.0 if cruise > 0.0 else (speed if speed > 8.0 else 0.0)
	if cruise > 0.0:
		if dn or Input.is_action_pressed("hand") or speed < 5.0:
			cruise = 0.0
		elif up:
			cruise = minf(maxe, cruise + 1.5 * dt)
		else:
			up = speed < cruise
			thr_k = clampf((cruise - speed) / 3.0, 0.0, 1.0)
	if int(cfg["gear"]) == 1:
		if Input.is_action_just_pressed("gup"):
			gear = mini(6, gear + 1)
		if Input.is_action_just_pressed("gdn"):
			gear = maxi(1, gear - 1)
	else:
		auto_shift(dt)
	var brake_only = false
	var rev_in = false
	if ets():
		brake_only = dn
		dn = false
		if sel_g == 2:
			rev_in = up
			up = false
		elif sel_g == 1:
			up = false
	var brake_requested = dn or brake_only
	air_pressure = move_toward(air_pressure, 1.0 if brake_requested else 0.0, dt / (0.32 if brake_requested else 0.85))
	var lm = load_t()
	var mf = 1.0 + lm / 30.0
	var bf = 1.0 + 0.6 * lm / 30.0
	var sf = 1.0 / (1.0 + 0.25 * lm / 30.0)
	var grip = 1.0 - 0.45 * wet
	var top = maxf(1.0, maxe * GT[gear])
	var rpr = clampf(speed / top, 0.0, 1.3)
	rpm01 = lerpf(rpm01, maxf(rpr, 0.12 + (0.1 if up else 0.0)), minf(1.0, dt * 8.0))
	var gs = grade / sqrt(1.0 + grade * grade)
	var a = 0.0
	var hold = false
	if brake_only:
		a = -signf(speed) * minf(absf(speed) / dt, 14.0 * brk * air_pressure * (1.0 - 0.35 * dmg / 100.0) * grip / bf)
		if absf(speed) < 0.4:
			hold = true
	elif rev_in:
		a = -14.0 * grip / bf if speed > 0.5 else -4.0
	elif up:
		if speed < -0.5:
			a = 14.0 * grip / bf
		else:
			var rq = clampf(speed / top, 0.0, 1.0)
			var lug = 1.0
			if gear > 1 and rq < 0.18:
				lug = 0.3 + rq * 3.9
			a = minf(5.5 * GM[gear] * acc * (1.0 - 0.4 * dmg / 100.0) / mf * (1.0 - rq * rq * rq) * lug, 8.3 * grip) * thr_k
	elif dn:
		a = (-14.0 * brk * air_pressure * (1.0 - 0.35 * dmg / 100.0) * grip / bf) if speed > 0.5 else -4.0
	elif absf(speed) < 0.4:
		hold = true
	else:
		var eng_brake_k = 1.0 + 0.5 * (1.0 - float(gear) / 6.0)
		a = -signf(speed) * minf(absf(speed) / dt, (0.8 + 2.0 * minf(rpr, 1.0)) * eng_brake_k)
	if speed > top:
		a -= minf((speed - top) * 1.6, 5.0)
	if fuel <= 0.0 and a > 0.0:
		a = 0.0
	a -= 9.0 * gs
	if hold:
		a = -speed / dt
	if Input.is_action_pressed("hand"):
		a = -signf(speed) * minf(absf(speed) / dt, 16.0 * grip / bf)
	speed = clampf(speed + a * dt, -6.0, maxe * 1.12)
	fuel = maxf(0.0, fuel - absf(speed) * dt * (1.0 + 0.6 * lm / 30.0 + 3.0 * maxf(0.0, grade)) * (1.0 - 0.08 * skills["eco"]) / 60000.0)
	var si = l - r
	if touch and cte() > 0:
		si = steer_in
	var pull = 0.03 * clampf((dmg - 30.0) / 70.0, 0.0, 1.0) + (drowsy_dir * 0.35 if drowsy_t > 0.0 else 0.0)
	steer += (si * 0.72 * strg * sf / (1.0 + absf(speed) * 0.07) + pull - steer) * minf(1.0, dt * 6.5 * sf)
	var yr = speed * tan(steer) / 4.6
	if absf(speed) > 1.0:
		var ym = 13.0 * grip / (1.0 + 0.45 * lm / 30.0) / absf(speed)
		if absf(yr) > ym:
			yr = ym * signf(yr)
			speed *= 1.0 - minf(0.5, 0.12 * dt)
	h += yr * dt
	pos += fwd(h) * speed * dt
	th = h - clampf(h - th, -1.3, 1.3)
	th += speed * sin(h - th) / 9.0 * dt
	if absf(speed) < 2.0:
		th += wrapf(h - th, -PI, PI) * minf(1.0, dt * 0.5) * (1.0 - absf(speed) / 2.0)
	var hit = false
	var hit_car = false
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
					if v["kind"] in [0, 5, 6, 7, 8]:
						hit_car = true
	if hit:
		var v0 = absf(speed)
		speed *= 0.6
		if hit_cd <= 0.0:
			hit_cd = 1.5
			on_crash(v0, hit_car)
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
	if hitched:
		var hp = pos - f * hz
		var ft = fwd(th)
		var ty = ter_y(hp.x, hp.z)
		var tb = ter_y(hp.x - ft.x * 11.0, hp.z - ft.z * 11.0)
		trailer.position = Vector3(hp.x, ty, hp.z)
		trailer.rotation = Vector3(-atan((ty - tb) / 11.0), th, 0.0)
		trailer_world_pos = trailer.position
		trailer_world_rot = trailer.rotation
	else:
		trailer.position = trailer_world_pos
		trailer.rotation = trailer_world_rot

func new_job():
	pk = Vector3([-110, -45, 45, 110][randi() % 4], 0, [2.5, 37.5, 72.5, 107.5][randi() % 4])
	dp = Vector3([-75, -25, 25, 75][randi() % 4], 0, -60)
	stage = 0
	prog = 0.0
	jt = 0.0
	job_size = "20" if randi() % 2 == 0 else "40"
	job_t = float(randi_range(8, 16)) if job_size == "20" else float(randi_range(18, 30))
	load_mesh.material_override = mat(CC[randi() % CC.size()])

func mission(dt):
	jt += dt
	var tgt = pk if stage == 0 else (dp if stage == 1 else gate)
	ring.position = tgt
	arrow_target = tgt
	var tc = pos - fwd(h) * hz - fwd(th) * 6.0
	var dc = Vector2(tc.x - tgt.x, tc.z - tgt.z).length()
	var rig_aligned = absf(wrapf(h - th, -PI, PI)) < deg_to_rad(20.0)
	var msg = ""
	if stage < 2:
		var inn = dc < 5.0 and absf(speed) < 1.2 and hitched and rig_aligned
		prog = (prog + dt / 3.5) if inn else maxf(0.0, prog - dt)
		lm_vis(stage == 1 or prog > 0.0)
		var off = 12.0 * (1.0 - minf(1.0, prog)) if stage == 0 else 12.0 * minf(1.0, prog)
		load_mesh.position = Vector3(0, 3.05 + off, -6.3)
		if prog >= 1.0:
			prog = 0.0
			if stage == 0:
				stage = 1
			else:
				stage = 2
				lm_vis(false)
		msg = ("Porto 1/3 Coleta: vá ao círculo amarelo no pátio e pare" if stage == 0 else "Porto 2/3 Entrega: leve ao guindaste de cais e pare embaixo") + "  [%d%%]" % int(prog * 100)
		if not hitched:
			msg += "\nEngate a carreta (G) para operar no porto."
		elif dc < 8.0 and not rig_aligned:
			msg += "\nAlinhe o conjunto (cavalo e carreta retos) antes de parar."
	else:
		msg = "Porto 3/3 Saída: volte à portaria"
		if Vector2(pos.x - tgt.x, pos.z - tgt.z).length() < 7.0:
			money += (8000.0 if job_size == "20" else 13000.0) + maxf(0.0, roundf(300.0 - jt)) * 20.0
			save_game()
			new_job()
	mission_msg = "Contêiner %s'\n%s\nDistância: %d m" % [job_size, msg, int(Vector2(pos.x - tgt.x, pos.z - tgt.z).length())]

func _process(dt):
	if not ready_done:
		return
	var t = Time.get_ticks_msec() / 1000.0
	for i in cranes.size():
		cranes[i].position.z = -73.0 + 27.0 * sin(t * 0.25 + i)
	clock_t += dt
	update_weather(dt)
	update_misc(dt)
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
	if Input.is_action_just_pressed("hitch") and started and not map_open and not set_open:
		if hitched:
			hitched = false
			trailer_world_pos = trailer.position
			trailer_world_rot = trailer.rotation
			hiss = 0.5
			note("Carreta desengatada. Dê ré para reengatar.")
		else:
			var hp_now = pos - fwd(h) * hz
			if Vector2(hp_now.x - trailer_world_pos.x, hp_now.z - trailer_world_pos.z).length() < 3.0 and absf(speed) < 2.0:
				th = h
				hitched = true
				hiss = 0.3
				note("Carreta engatada.")
			else:
				note("Aproxime-se de ré, alinhado, para engatar a carreta.")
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
		if not map_open and not set_open and not edit_mode:
			drive(dt)
			if contract == null:
				mission(dt)
			else:
				contract_logic(dt)
			update_driving(dt)
			if near_obj != null and near_obj["t"] == "posto" and absf(speed) < 1.5 and fuel < 1.0:
				var add = minf(1.0 - fuel, dt * 0.15)
				fuel += add
				money = maxf(0.0, money - add * 400.0 * fprice(near_obj))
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
			var cd = zoom + 12.0
			var cpos = pos - fwd(ay) * cd * cos(cp) + Vector3(0, cd * sin(cp) + 1.0, 0)
			cpos.y = maxf(cpos.y, ter_y(cpos.x, cpos.z) + 1.5)
			cam.global_position = cpos
			cam.look_at(pos - fwd(ay) * 4.0 + Vector3(0, 2.0, 0))
	else:
		near_shop = false
		rpm01 = lerpf(rpm01, 0.1, minf(1.0, dt * 4.0))
		sync_truck()
		update_interior()
		var a = t * 0.35
		cam.global_position = pos + Vector3(sin(a) * 11.0, 3.2, cos(a) * 11.0)
		cam.look_at(pos + Vector3(0, 1.8, -1))
	var cm = cte()
	if touch and cm == 1:
		if wheel_finger < 0:
			wang = move_toward(wang, 0.0, dt * 6.0)
		steer_in = clampf(-wang / 0.9, -1.0, 1.0)
		if wheel_ctl != null:
			wheel_ctl.queue_redraw()
	elif touch and cm == 2:
		var tv = (tilt_angle() - tilt0) / 0.5
		steer_in = clampf(-tv, -1.0, 1.0) * (-1.0 if int(cfg["tiltinv"]) == 1 else 1.0)
	else:
		steer_in = 0.0
	update_mirrors()
	cam.fov = lerpf(cam.fov, 75.0 + 9.0 * clampf(absf(speed) / 30.0, 0.0, 1.0) if started else 75.0, minf(1.0, dt * 3.0))
	rain_fx.global_position = cam.global_position + Vector3(0, 12, 0)
	var rn_on = rain > 0.12
	if rain_fx.emitting != rn_on:
		rain_fx.emitting = rn_on
	rain_mat.albedo_color = Color(0.75, 0.82, 0.9, 0.1 + 0.3 * rain)
	set_btn.visible = started and not map_open and not set_open and not edit_mode
	hud.visible = started
	var hud_on = started and not map_open and not set_open and not edit_mode
	dash.visible = hud_on and not ets()
	hud_r.visible = hud_on and ets()
	if dash.visible:
		dash.queue_redraw()
	if hud_r.visible:
		hud_r.queue_redraw()
	if edit_done != null:
		edit_done.visible = edit_mode
	if touch:
		touch_ui.visible = (started and not map_open and not set_open) or edit_mode
		if wheel_ctl != null:
			wheel_ctl.visible = cte() == 1
		for lb2 in lr_btns:
			if is_instance_valid(lb2):
				lb2.visible = int(cfg["ctl"]) == 0 or edit_mode
		for i in sel_btns.size():
			if is_instance_valid(sel_btns[i]):
				sel_btns[i].modulate = Color(1.0, 0.8, 0.2) if sel_g == [2, 1, 0][i] else Color(1, 1, 1, 0.85)
		for gb in gear_btns:
			if is_instance_valid(gb):
				gb.visible = int(cfg["gear"]) == 1 or edit_mode
		if is_instance_valid(te_btn):
			te_btn.visible = near_shop or edit_mode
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

func wheel_hit(p):
	if wheel_ctl == null or not wheel_ctl.is_inside_tree() or not touch_ui.visible:
		return false
	var c = wheel_ctl.global_position + wheel_ctl.size / 2.0
	return p.distance_to(c) < wheel_ctl.size.x * 0.6

func wheel_angle(p):
	var c = wheel_ctl.global_position + wheel_ctl.size / 2.0
	return (p - c).angle()

func _input(e):
	if not touch:
		return
	if edit_mode:
		if e is InputEventScreenTouch:
			edit_drag = null
			if e.pressed:
				for t in tb_list:
					if Rect2(t[0].global_position - t[3] / 2.0, t[3]).has_point(e.position):
						edit_drag = t
			else:
				save_game()
		elif e is InputEventScreenDrag and edit_drag != null:
			edit_drag[0].position += e.relative
			var o = edit_drag[0].position - edit_drag[2]
			cfg["bpos"][edit_drag[1]] = [o.x, o.y]
		return
	if cte() == 1 and started and not set_open:
		if e is InputEventScreenTouch:
			if e.pressed and wheel_finger < 0 and wheel_hit(e.position):
				wheel_finger = e.index
				wheel_a0 = wheel_angle(e.position) - wang
			elif not e.pressed and e.index == wheel_finger:
				wheel_finger = -1
		elif e is InputEventScreenDrag and e.index == wheel_finger:
			wang = clampf(wrapf(wheel_angle(e.position) - wheel_a0, -PI, PI), -1.9, 1.9)
			return
	if e is InputEventScreenTouch:
		pinch_d = 0.0
		if e.pressed:
			fingers[e.index] = e.position
		else:
			fingers.erase(e.index)
	elif e is InputEventScreenDrag:
		fingers[e.index] = e.position
		var fs = []
		for k in fingers:
			if k != wheel_finger and not over_btn(fingers[k]):
				fs.append(k)
		if fs.size() >= 2 and not over_btn(e.position):
			var d2 = fingers[fs[0]].distance_to(fingers[fs[1]])
			if pinch_d > 0.0:
				zoom = clampf(zoom - (d2 - pinch_d) * 0.03, 6.0, 30.0)
			pinch_d = d2
			return
		pinch_d = 0.0
		if started and not set_open and not over_tb(e.position):
			yaw -= e.relative.x * 0.005 * cfg["sens"]
			cp = clampf(cp + e.relative.y * 0.005 * cfg["sens"], 0.05, 1.3)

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
	var wear_track = (x >= 14 and x <= 19) or (x >= 44 and x <= 49)
	var v = 0.22 + randf() * 0.08
	if wear_track:
		v = maxf(0.08, v - (0.06 + randf() * 0.03))
	var c = Color(v, v, v * 1.05)
	if (x >= 2 and x <= 3) or (x >= 60 and x <= 61):
		c = Color(0.92, 0.92, 0.9)
	if x >= 31 and x <= 32 and y < 32:
		c = Color(0.95, 0.85, 0.3)
	return c

func tx_zebra(x, y):
	if (x % 16) < 8:
		return Color(0.92, 0.92, 0.9)
	var v = 0.2 + randf() * 0.05
	return Color(v, v, v * 1.05)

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
	tex["street"] = street_tex()
	tex["zebra"] = px_tex(64, 64, "tx_zebra")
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
	var wsh = Shader.new()
	wsh.code = WATER_SHADER
	water_mat = ShaderMaterial.new()
	water_mat.shader = wsh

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
	if city_mat == null:
		city_mat = StandardMaterial3D.new()
		city_mat.albedo_texture = tex["street"]
		city_mat.roughness = 0.9
		city_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	var dm = MeshInstance3D.new()
	dm.mesh = disc_mesh(c)
	dm.material_override = city_mat
	dm.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(dm)
	build_streets(c)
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
	var trr = 5 if int(cfg["lowp"]) == 1 else 8
	for i in range(-trr, trr + 1):
		for j in range(-trr, trr + 1):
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
	tail_mat = em
	for x in [-1.1, 1.1]:
		box(trailer, Vector3(0.3, 0.2, 0.05), 0xff2020, Vector3(x, 1.25, -12.62)).material_override = em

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
	env_ref.fog_density = 0.0012 + 0.003 * rain + 0.0055 * fogk
	update_night(e, day, oc)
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
		sp.visible = ((dark and int(cfg["lights"]) == 1) if lamp_mode == 0 else lamp_mode == 1)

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
	elif kind == 5:
		box(g, Vector3(2.0, 1.9, 4.8), 0xf2f2f2, Vector3(0, 1.5, 0))
		box(g, Vector3(2.02, 0.6, 1.2), 0x9fb6c4, Vector3(0, 1.9, 1.4))
		box(g, Vector3(2.02, 0.4, 4.0), col, Vector3(0, 1.1, -0.2))
		for p in [[0.95, 1.5], [-0.95, 1.5], [0.95, -1.5], [-0.95, -1.5]]:
			tyre(g, p[0], 0.38, p[1], 0.38, 0.25)
		return [g, [[0.0, 3.0]]]
	elif kind == 6:
		box(g, Vector3(0.5, 0.7, 1.9), col, Vector3(0, 0.8, 0))
		box(g, Vector3(0.45, 0.8, 0.5), 0x222222, Vector3(0, 1.45, 0))
		tyre(g, 0.0, 0.35, 0.8, 0.35, 0.15)
		tyre(g, 0.0, 0.35, -0.8, 0.35, 0.15)
		return [g, [[0.0, 1.2]]]
	elif kind == 7:
		box(g, Vector3(1.9, 0.9, 4.4), col, Vector3(0, 0.95, 0))
		box(g, Vector3(1.7, 0.8, 2.4), 0x9fb6c4, Vector3(0, 1.75, -0.2))
		for p in [[0.9, 1.4], [-0.9, 1.4], [0.9, -1.4], [-0.9, -1.4]]:
			tyre(g, p[0], 0.4, p[1], 0.4, 0.28)
		return [g, [[0.0, 2.6]]]
	elif kind == 8:
		box(g, Vector3(1.8, 0.7, 4.2), 0xf4f4f4, Vector3(0, 0.75, 0))
		box(g, Vector3(1.82, 0.25, 3.8), 0x1f4e9c, Vector3(0, 0.8, 0))
		box(g, Vector3(1.6, 0.6, 2.2), 0x23343f, Vector3(0, 1.4, -0.2))
		box(g, Vector3(0.5, 0.2, 0.3), 0xff2020, Vector3(-0.4, 1.85, -0.2))
		box(g, Vector3(0.5, 0.2, 0.3), 0x2050ff, Vector3(0.4, 1.85, -0.2))
		for p in [[0.85, 1.3], [-0.85, 1.3], [0.85, -1.3], [-0.85, -1.3]]:
			tyre(g, p[0], 0.35, p[1], 0.35, 0.25)
		return [g, [[0.0, 2.6]]]
	box(g, Vector3(3.2, 2.4, 7.0), 0xe8a500, Vector3(0, 2.0, 0))
	box(g, Vector3(1.0, 1.0, 9.0), 0x555555, Vector3(0, 4.6, 5.0))
	box(g, Vector3(2.6, 2.6, 12.2), col, Vector3(0, 6.4, 10.0))
	for p in [[1.5, 2.5], [-1.5, 2.5], [1.5, -2.2], [-1.5, -2.2]]:
		tyre(g, p[0], 0.9, p[1], 0.9, 0.6)
	return [g, [[4.0, 5.0], [10.0, 6.0]]]

func add_traffic(kind, a, b, spd, ph, lane):
	var v = mk_vehicle(kind)
	traffic.append({"g": v[0], "rad": v[1], "a": a, "b": b, "L": a.distance_to(b), "v": spd, "ph": ph, "lane": lane, "kind": kind})

func init_traffic():
	add_traffic(3, Vector3(-95, 0, -29), Vector3(95, 0, -29), 7.0, 0.0, 0.0)
	add_traffic(3, Vector3(-95, 0, -37), Vector3(95, 0, -37), 6.0, 140.0, 0.0)
	add_traffic(4, Vector3(-95, 0, -45), Vector3(95, 0, -45), 5.0, 60.0, 0.0)
	for r in roads:
		var a = Vector3(r[0], 0, r[1])
		var b = Vector3(r[2], 0, r[3])
		var L = a.distance_to(b)
		for i in clampi(int(L / 1800.0), 1, 4):
			add_traffic([0, 0, 1, 2, 5, 6, 7][randi() % 7], a, b, randf_range(10.0, 20.0), randf() * 2.0 * L, 3.6)
		if L > 2500.0:
			add_traffic(8, a, b, 17.0, randf() * 2.0 * L, 3.6)
	for c in cities:
		for i in 3:
			var sx = c["x"] + (randi() % 5 - 2) * 64.0
			add_traffic([0, 5, 6, 7][randi() % 4], Vector3(sx, 0, c["z"] - c["R"] * 0.8), Vector3(sx, 0, c["z"] + c["R"] * 0.8), randf_range(6.0, 10.0), randf() * 2.0 * c["R"], 6.0)

func update_traffic(t):
	var vr = 300.0 if int(cfg["lowp"]) == 1 else 600.0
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
		g.visible = absf(g.position.x - pos.x) < vr and absf(g.position.z - pos.z) < vr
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
		if tick_t > 0.0:
			ph5 = fposmod(ph5 + 1800.0 / MIX, 1.0)
			smp += sin(ph5 * TAU) * 0.3 * (tick_t / 0.03)
			tick_t -= 1.0 / MIX
		if hiss > 0.0:
			var wn = randf_range(-1.0, 1.0)
			lp1 += (wn - lp1) * 0.15
			smp += (wn - lp1) * 0.22 * minf(1.0, hiss / 0.3)
			hiss -= 1.0 / MIX
		if amb > 0.02:
			nz2 = nz2 * 0.99 + randf_range(-1.0, 1.0) * 0.02
			smp += nz2 * 0.9 * amb
		smp += radio_sample()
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
		var flag = 2 if HAZ.has(cg) else (1 if FRAG.has(cg) else 0)
		var tight = randf() < 0.35
		var pay = (5000.0 + dist * 8.0) * (1.5 if d["c"] != org["c"] else 1.0) * (0.8 + ton / 50.0)
		pay *= (1.0 + rep / 200.0) * (1.35 if tight else 1.0) * (1.0 if flag == 0 else (1.25 if flag == 1 else 1.6))
		if dist > 20000.0:
			pay *= 1.0 + 0.08 * skills["long"]
		if tight:
			pay *= 1.0 + 0.1 * skills["jit"]
		if flag == 1:
			pay *= 1.0 + 0.1 * skills["frag"]
		elif flag == 2:
			pay *= 1.0 + 0.1 * skills["adr"]
		var dl = dist / 16.0 * (0.85 if tight else 1.3) + 90.0
		offers.append({"dest": d, "cargo": cg, "pay": pay, "dist": dist, "ton": ton, "flag": flag, "tight": tight, "dl": dl, "need": NEEDT.get(cg, "")})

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
	var s = "R$ %s · %02d:%02d" % [fmt(money), hh, mm] + "\n"
	if fuel <= 0.0:
		s += "SEM COMBUSTÍVEL! Procure um posto.\n"
	elif fuel < 0.15:
		s += "Combustível baixo!\n"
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
			s += "\nAbastecendo e descansando… R$ %.2f/L (pare no círculo verde)" % fprice(near_obj)
		else:
			s += "\n" + ("Toque em ENTRAR" if touch else "Tecle E") + " · " + near_obj["n"]
	hud.text = s

func contract_logic(dt):
	var d = contract["dest"]
	ctime += dt
	arrow_target = d
	mission_msg = "Frete: %s (%d t) para %s (%s) · R$ %s\nChegue à Central de Cargas de %s e pare no círculo laranja." % [contract["cargo"], int(contract.get("ton", 0)), d["n"], d["c"], fmt(contract["pay"]), d["n"]]
	var tl = contract["dl"] - ctime
	mission_msg += "\nPrazo: %s%s" % ["ATRASADO " if tl < 0.0 else "", mmss(absf(tl))]
	if int(contract.get("flag", 0)) == 1:
		mission_msg += "\nCarga frágil: integridade %d%%" % int(cargo_hp)
	elif int(contract.get("flag", 0)) == 2:
		mission_msg += "\nCARGA PERIGOSA: máximo 70 km/h, evite batidas"
	if not hitched:
		mission_msg += "\nEngate a carreta (G) para entregar a carga."
	if near_obj != null and near_obj["t"] == "carga" and near_obj["city"] == d["n"] and absf(speed) < 1.5 and hitched:
		finish_contract()
		contract = null
		gps = null
		lm_vis(false)
		ring.visible = true
		save_game()
		new_job()

# ---------- salvar ----------
func slot_path(n):
	return "user://save_%d.cfg" % n

func save_meta():
	var mf = ConfigFile.new()
	mf.set_value("m", "slot", slot)
	mf.set_value("m", "cfg", cfg)
	mf.save("user://meta.cfg")

func save_game():
	if own.has(cur):
		own[cur]["dmg"] = dmg
	var cf = ConfigFile.new()
	cf.set_value("g", "money", money)
	cf.set_value("g", "own", own)
	cf.set_value("g", "cur", cur)
	cf.set_value("g", "rep", rep)
	cf.set_value("g", "stats", stats)
	cf.set_value("g", "ach", ach)
	cf.set_value("g", "drivers", drivers)
	cf.set_value("g", "own_tr", own_tr)
	cf.set_value("g", "tr_cur", tr_cur)
	cf.set_value("g", "fatigue", fatigue)
	cf.set_value("g", "xp", xp)
	cf.set_value("g", "skills", skills)
	cf.set_value("g", "unix", Time.get_unix_time_from_system())
	cf.save(slot_path(slot))
	save_meta()

func reset_state():
	money = 600000.0
	own = {"volvo750": {"paint": -1, "mo": 0, "fr": 0, "pn": 0}}
	cur = "volvo750"
	rep = 10.0
	stats = {"km": 0.0, "deliv": 0, "fines": 0, "crashes": 0, "earned": 0.0, "vmax": 0.0, "time": 0.0, "ontime": 0, "clean": 0}
	ach = {}
	drivers = {}
	own_tr = {"bau": true}
	tr_cur = "bau"
	dmg = 0.0
	fatigue = 0.0
	fuel = 1.0
	xp = 0.0
	cruise = 0.0
	skills = {"adr": 0, "frag": 0, "long": 0, "jit": 0, "eco": 0}
	contract = null
	gps = null

func load_game():
	var mf = ConfigFile.new()
	if mf.load("user://meta.cfg") == OK:
		slot = clampi(int(mf.get_value("m", "slot", 1)), 1, 3)
		var lc0 = mf.get_value("m", "cfg", cfg)
		for k in lc0:
			cfg[k] = lc0[k]
	reset_state()
	var cf = ConfigFile.new()
	var path = slot_path(slot)
	var old = false
	if not FileAccess.file_exists(path) and slot == 1 and FileAccess.file_exists("user://save.cfg"):
		path = "user://save.cfg"
		old = true
	if cf.load(path) != OK:
		return
	money = cf.get_value("g", "money", money)
	own = cf.get_value("g", "own", own)
	cur = cf.get_value("g", "cur", cur)
	rep = float(cf.get_value("g", "rep", rep))
	var st = cf.get_value("g", "stats", stats)
	for k in st:
		stats[k] = st[k]
	ach = cf.get_value("g", "ach", ach)
	drivers = cf.get_value("g", "drivers", drivers)
	own_tr = cf.get_value("g", "own_tr", own_tr)
	tr_cur = cf.get_value("g", "tr_cur", tr_cur)
	fatigue = float(cf.get_value("g", "fatigue", 0.0))
	xp = float(cf.get_value("g", "xp", 0.0))
	var sk0 = cf.get_value("g", "skills", skills)
	for k in sk0:
		skills[k] = sk0[k]
	if old:
		var lc = cf.get_value("g", "cfg", cfg)
		for k in lc:
			cfg[k] = lc[k]
	if not own.has("volvo750"):
		own["volvo750"] = {"paint": -1, "mo": 0, "fr": 0, "pn": 0}
	var okc = false
	for c in CAT:
		if c[0] == cur and own.has(cur):
			okc = true
	if not okc:
		cur = "volvo750"
	dmg = float(own[cur].get("dmg", 0.0))
	show_id = cur
	var ux = float(cf.get_value("g", "unix", 0.0))
	if ux > 0.0 and not drivers.is_empty():
		var mins = minf(120.0, (Time.get_unix_time_from_system() - ux) / 60.0)
		if mins >= 1.0:
			var inc = fleet_income() * mins * 0.5
			money += inc
			stats["earned"] += inc
			note("Seus motoristas renderam R$ %s enquanto você estava fora" % fmt(inc))

func slot_summary(n):
	var cf = ConfigFile.new()
	if cf.load(slot_path(n)) != OK:
		return "vazio"
	var stt = cf.get_value("g", "stats", {})
	return "R$ %s · rep. %d · %d entregas" % [fmt(cf.get_value("g", "money", 0.0)), int(cf.get_value("g", "rep", 10.0)), int(stt.get("deliv", 0))]

func switch_slot(n):
	save_game()
	slot = n
	save_meta()
	load_game()
	contract = null
	gps = null
	lm_vis(false)
	ring.visible = true
	new_job()
	pos = Vector3(4, 0, 182)
	h = PI
	th = PI
	speed = 0.0
	ch = h
	lobby_in = false
	set_truck(cur)
	apply_cfg()
	lobby("home")

func del_slot(n):
	var d = DirAccess.open("user://")
	if d:
		d.remove("save_%d.cfg" % n)
	lobby("profiles")

func _notification(what):
	if ready_done and (what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_APPLICATION_PAUSED):
		save_game()

# ---------- interface ----------
func build_touch():
	for c in touch_ui.get_children():
		c.queue_free()
	if ets():
		build_touch_ets()
		return
	var vs = get_viewport().get_visible_rect().size
	var b = vs.y * 0.145 * clampf(float(cfg["bscale"]), 0.6, 1.6)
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
		["MAR-", "gdn", b * 1.5 + g * 2.0, yb - b * 2.1, b, b * 0.7],
		["CC", "cruise", vs.x - b * 0.5 - g, yb - b * 2.1, b, b * 0.7],
		["RÁDIO", "radio", vs.x - b * 1.5 - g * 2.0, yb - b * 2.1, b, b * 0.7],
		["◀ SETA", "sigl", b * 0.5 + g, yb - b * 3.1, b, b * 0.7],
		["SETA ▶", "sigr", b * 1.5 + g * 2.0, yb - b * 3.1, b, b * 0.7]]
	te_btn = null
	gear_btns = []
	lr_btns = []
	tb_list = []
	var bp0 = cfg["bpos"]
	for d in defs:
		var tb = TouchScreenButton.new()
		tb.action = d[1]
		var off = bp0.get(d[1], [0.0, 0.0])
		tb.position = Vector2(d[2] + off[0], d[3] + off[1])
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
		lb.add_theme_font_size_override("font_size", int(b * (0.34 if d[0].length() <= 3 else 0.26)))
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
		tb_list.append([tb, d[1], Vector2(d[2], d[3]), Vector2(d[4], d[5])])
		if d[1] == "enter":
			te_btn = tb
		elif d[1] == "gup" or d[1] == "gdn":
			gear_btns.append(tb)
		elif d[1] == "left" or d[1] == "right":
			lr_btns.append(tb)
	wheel_ctl = Control.new()
	var wr = b * 1.15
	wheel_ctl.size = Vector2(wr * 2.0, wr * 2.0)
	wheel_ctl.position = Vector2(g + b * 0.1, vs.y - wr * 2.0 - g)
	wheel_ctl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wheel_ctl.draw.connect(draw_wheel)
	touch_ui.add_child(wheel_ctl)

func draw_wheel():
	var r = wheel_ctl.size.x / 2.0
	var c = Vector2(r, r)
	wheel_ctl.draw_circle(c, r, Color(0.05, 0.1, 0.15, 0.35))
	wheel_ctl.draw_arc(c, r - 6.0, 0.0, TAU, 48, Color(0.95, 0.7, 0.0, 0.85), 10.0)
	for k in 3:
		var a = wang + k * TAU / 3.0 - PI / 2.0
		wheel_ctl.draw_line(c, c + Vector2(cos(a), sin(a)) * (r - 10.0), Color(0.95, 0.7, 0.0, 0.85), 8.0)
	wheel_ctl.draw_circle(c, r * 0.18, Color(0.95, 0.7, 0.0, 0.9))

func tilt_angle():
	var ac = Input.get_accelerometer()
	if absf(ac.x) < 0.5:
		return 0.0
	return atan2(ac.y * signf(ac.x), absf(ac.x))

func build_ui():
	var layer = CanvasLayer.new()
	add_child(layer)
	var root = Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var thm = Theme.new()
	thm.default_font_size = 22
	var b_n = StyleBoxFlat.new()
	b_n.bg_color = Color(0.08, 0.13, 0.19, 0.95)
	b_n.set_corner_radius_all(10)
	b_n.set_border_width_all(1)
	b_n.border_color = Color(0.95, 0.7, 0.0, 0.7)
	b_n.set_content_margin_all(10.0)
	var b_h = b_n.duplicate()
	b_h.bg_color = Color(0.14, 0.22, 0.32, 0.98)
	var b_p = b_n.duplicate()
	b_p.bg_color = Color(0.95, 0.7, 0.0, 0.95)
	var b_d = b_n.duplicate()
	b_d.bg_color = Color(0.1, 0.1, 0.12, 0.7)
	b_d.border_color = Color(0.4, 0.4, 0.4, 0.5)
	thm.set_stylebox("normal", "Button", b_n)
	thm.set_stylebox("hover", "Button", b_h)
	thm.set_stylebox("pressed", "Button", b_p)
	thm.set_stylebox("disabled", "Button", b_d)
	thm.set_stylebox("focus", "Button", StyleBoxEmpty.new())
	thm.set_color("font_pressed_color", "Button", Color(0.05, 0.08, 0.1))
	thm.set_color("font_disabled_color", "Button", Color(0.55, 0.55, 0.58))
	root.theme = thm
	layer.add_child(root)
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hud = Label.new()
	var hsb = StyleBoxFlat.new()
	hsb.bg_color = Color(0.02, 0.05, 0.08, 0.5)
	hsb.set_corner_radius_all(10)
	hsb.set_content_margin_all(10.0)
	hud.add_theme_stylebox_override("normal", hsb)
	hud.position = Vector2(14, 10)
	hud.add_theme_color_override("font_outline_color", Color.BLACK)
	hud.add_theme_constant_override("outline_size", 6)
	root.add_child(hud)
	var sbx = StyleBoxFlat.new()
	sbx.bg_color = Color(0.04, 0.08, 0.12, 0.93)
	sbx.set_corner_radius_all(14)
	sbx.set_border_width_all(2)
	sbx.border_color = Color(0.95, 0.7, 0.0)
	sbx.set_content_margin_all(14.0)
	lp = PanelContainer.new()
	lp.add_theme_stylebox_override("panel", sbx)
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
	build_home(root)
	set_btn = Button.new()
	set_btn.text = "CONFIGURAÇÕES"
	set_btn.custom_minimum_size = Vector2(250, 54)
	set_btn.pressed.connect(open_set)
	set_btn.visible = false
	root.add_child(set_btn)
	set_pn = PanelContainer.new()
	set_pn.add_theme_stylebox_override("panel", sbx)
	set_pn.visible = false
	root.add_child(set_pn)
	var sc2 = ScrollContainer.new()
	sc2.custom_minimum_size = Vector2(520, 560)
	set_pn.add_child(sc2)
	set_box = VBoxContainer.new()
	set_box.custom_minimum_size = Vector2(490, 0)
	sc2.add_child(set_box)
	hud_r = Control.new()
	hud_r.size = Vector2(300, 112)
	hud_r.custom_minimum_size = Vector2(300, 112)
	hud_r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_r.draw.connect(draw_hud_r)
	hud_r.visible = false
	root.add_child(hud_r)
	hr_sb = StyleBoxFlat.new()
	hr_sb.bg_color = Color(0.03, 0.05, 0.07, 0.8)
	hr_sb.set_corner_radius_all(10)
	hr_sb.set_border_width_all(2)
	hr_sb.border_color = Color(0.5, 0.55, 0.6, 0.7)
	dash = Control.new()
	dash.custom_minimum_size = Vector2(340, 150)
	dash.size = Vector2(340, 150)
	dash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	dash.draw.connect(draw_dash)
	dash.visible = false
	root.add_child(dash)
	note_lbl = Label.new()
	note_lbl.custom_minimum_size = Vector2(900, 0)
	note_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note_lbl.add_theme_font_size_override("font_size", 30)
	note_lbl.add_theme_color_override("font_outline_color", Color.BLACK)
	note_lbl.add_theme_constant_override("outline_size", 8)
	note_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(note_lbl)
	fat_ov = ColorRect.new()
	fat_ov.color = Color(0, 0, 0, 0)
	fat_ov.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(fat_ov)
	fat_ov.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	edit_done = Button.new()
	edit_done.text = "CONCLUIR EDIÇÃO"
	edit_done.custom_minimum_size = Vector2(280, 56)
	edit_done.pressed.connect(end_edit)
	edit_done.visible = false
	root.add_child(edit_done)
	build_mirrors(root)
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
	b.custom_minimum_size = Vector2(0, 46)
	b.pressed.connect(cb)
	(par if par else lp_box).add_child(b)
	return b

func lobby(tab):
	cur_tab = tab
	lp.visible = tab != "home"
	home_ui.visible = tab == "home"
	if tab == "home":
		refresh_home()
	hud.text = ""
	for c in lp_box.get_children():
		c.queue_free()
	var cn = ""
	for c in CAT:
		if c[0] == cur:
			cn = c[1]
	var info = "R$ %s  ·  %s" % [fmt(money), cn]
	if tab == "home":
		pass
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
		garage_extra()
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
				var why = ""
				if o["flag"] == 1 and skills["frag"] < 1:
					why = " [requer habilidade Carga frágil]"
				elif o["flag"] == 2 and skills["adr"] < 1:
					why = " [requer habilidade ADR]"
				elif o["need"] != "" and o["need"] != tr_cur:
					why = " [requer carreta %s]" % o["need"]
				var tg = ["", " frágil", " PERIGOSA"][o["flag"]]
				bt("%s %d t%s → %s %.1f km · R$ %s · prazo %s%s%s" % [o["cargo"], int(o["ton"]), tg, o["dest"]["n"], o["dist"] / 1000.0, fmt(o["pay"]), mmss(o["dl"]), " (apertado)" if o["tight"] else "", why], func(): take(o), null, why != "")
		bt("Voltar", back)
	elif tab == "diag":
		lab("Diagnóstico do caminhão")
		lab("Dano: %d%% · Combustível: %d%% · Cansaço do motorista: %d%%" % [int(dmg), int(fuel * 100.0), int(fatigue * 100.0)])
		lab("Desempenho atual: velocidade máxima -%d%%, aceleração -%d%%, freios -%d%%" % [int(30.0 * dmg / 100.0), int(40.0 * dmg / 100.0), int(35.0 * dmg / 100.0)])
		repair_ui()
		bt("Voltar", back)
	elif tab == "drivers":
		lab("Motoristas contratados (renda: R$ %s/min)" % fmt(fleet_income()))
		drivers_ui()
		bt("Voltar", back)
	elif tab == "stats":
		lab("Estatísticas")
		tabs_row(lp_box, STABS, stats_tab, false)
		stats_page(lp_box)
		bt("Voltar", back)
	elif tab == "skills":
		lab("Nível %d · XP %d (próximo nível: %d) · pontos livres: %d" % [level(), int(xp), int(120.0 * level() * level()), skill_pts()])
		for k in SK:
			var lv = int(skills[k[0]])
			bt("%s – nível %d/3%s" % [k[1], lv, "  [+1 ponto]" if lv < 3 else " (máx.)"], func(): buy_skill(k[0]), null, skill_pts() < 1 or lv >= 3)
			lab(k[2])
		bt("Voltar", back)
	elif tab == "trailers":
		lab("Carretas (cargas líquidas exigem tanque; areia e grãos exigem caçamba)")
		for t in TRL:
			if own_tr.has(t[0]):
				bt(("» " if tr_cur == t[0] else "") + t[1], func(): set_trailer(t[0]))
			else:
				bt("Comprar %s – R$ %s" % [t[1], fmt(t[2])], func(): buy_trailer(t), null, money < t[2])
		bt("Voltar", back)
	elif tab == "profiles":
		lab("Perfis de jogo (cada um com seu dinheiro, caminhões e reputação)")
		for n in range(1, 4):
			bt(("» " if n == slot else "") + "Perfil %d – %s" % [n, slot_summary(n)], func(): switch_slot(n))
			if n != slot and FileAccess.file_exists(slot_path(n)):
				bt("Apagar perfil %d" % n, func(): del_slot(n))
		bt("Voltar", back)
	else:
		lab("Configurações")
		settings_page(lp_box)
		bt("Sair do jogo", func(): get_tree().quit())
		bt("Voltar", back)

func back():
	set_truck(cur)
	lobby("home")

func set_cfg(k, v):
	cfg[k] = v
	if k == "lowp":
		set_truck(cur)
		tree_cell = Vector2(1e9, 1e9)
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
	refresh_cfg()

func refresh_cfg():
	if set_open:
		set_panel()
	else:
		lobby("cfg")

func apply_cfg():
	var q = qlv()
	sun.shadow_enabled = q > 0
	sun.directional_shadow_max_distance = 120.0 if q == 1 else 220.0
	cam.far = 380.0 if int(cfg["lowp"]) == 1 else [500.0, 900.0, 1500.0][q]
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
	var ra = 150 if int(cfg["lowp"]) == 1 else (250 if q == 0 else 450)
	if rain_fx != null and rain_fx.amount != ra:
		rain_fx.amount = ra
	if touch and touch_ui != null:
		build_touch()
	layout_ui()
	tilt0 = tilt_angle()

func take(o):
	contract = o
	ctime = 0.0
	cargo_hp = 100.0
	gps = o["dest"]
	load_mesh.material_override = mat(CC[randi() % CC.size()])
	lm_vis(true)
	load_mesh.position = Vector3(0, 3.05, -6.3)
	ring.visible = false
	start_game()

func cancel_contract():
	contract = null
	gps = null
	money = maxf(0.0, money - 5000.0)
	rep = maxf(0.0, rep - 3.0)
	lm_vis(false)
	ring.visible = true
	new_job()
	lobby("cargo")

func start_game():
	set_truck(cur)
	lp.visible = false
	home_ui.visible = false
	started = true
	lobby_in = true
	ch = h
	yaw = 0.0
	save_game()

func buy(c):
	if money >= c[2] and not own.has(c[0]):
		money -= c[2]
		own[c[0]] = {"paint": -1, "mo": 0, "fr": 0, "pn": 0}
		if own.has(cur):
			own[cur]["dmg"] = dmg
		cur = c[0]
		dmg = 0.0
		save_game()
		set_truck(c[0])
	lobby("shop")

func use(id):
	if own.has(cur):
		own[cur]["dmg"] = dmg
	cur = id
	dmg = float(own[id].get("dmg", 0.0))
	drivers.erase(id)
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
	var rad = [2, 3, 4][qlv()]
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
	for c in cps:
		c["node"].position.y = ter_y(c["p"].x, c["p"].y)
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
		if city_mat != null:
			city_mat.albedo_color = Color(1, 1, 1).darkened(0.4 * wet)
			city_mat.roughness = lerpf(0.9, 0.3, wet)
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
	lab("Configurações", set_box)
	settings_page(set_box)
	bt("Fechar", close_set, set_box)

func opt_row(par, title, items, key):
	lab(title, par)
	var hb = HBoxContainer.new()
	par.add_child(hb)
	for i in items.size():
		bt(items[i] + (" ✓" if int(cfg[key]) == i else ""), func(): set_cfg(key, i), hb)

func tabs_row(par, names, cur_i, is_cfg):
	var g = GridContainer.new()
	g.columns = 3
	par.add_child(g)
	for i in names.size():
		bt(("» " if i == cur_i else "") + names[i], func(): set_tab(is_cfg, i), g)

func set_tab(is_cfg, i):
	if is_cfg:
		cfg_tab = i
		refresh_cfg()
	else:
		stats_tab = i
		lobby("stats")

func settings_page(par):
	tabs_row(par, CTABS, cfg_tab, true)
	if cfg_tab == 0:
		lab("DIREÇÃO E CARGA", par)
		opt_row(par, "Câmbio", ["Automático", "Manual"], "gear")
		if int(cfg["gear"]) == 1:
			lab("Subir marcha: X ou PgUp (botão MAR+). Descer: Z ou PgDn (botão MAR-).", par)
		opt_row(par, "Peso da carga (afeta frenagem, subidas e curvas)", ["Desligado", "Ligado"], "wload")
		lab("Carga atual: %d t" % int(load_t()) if int(cfg["wload"]) == 1 else "Peso da carga desligado.", par)
	elif cfg_tab == 1:
		lab("MUNDO", par)
		opt_row(par, "Relevo (ladeiras e serras)", ["Desligado", "Suave", "Forte"], "rel")
		opt_row(par, "Clima", ["Automático", "Limpo", "Chuva", "Neblina"], "wx")
	elif cfg_tab == 2:
		lab("GRÁFICOS E DESEMPENHO", par)
		opt_row(par, "Qualidade gráfica", ["Baixa", "Média", "Alta"], "q")
		opt_row(par, "Modo de baixo desempenho (celular fraco)", ["Desligado", "Ligado"], "lowp")
		opt_row(par, "Retrovisores (pesado em celular fraco)", ["Desligados", "Ligados"], "mirr")
		opt_row(par, "Minimapa", ["Desligado", "Ligado"], "mini")
		opt_row(par, "Faróis automáticos à noite", ["Não", "Sim"], "lights")
	elif cfg_tab == 3:
		lab("CONTROLES", par)
		if touch:
			opt_row(par, "Estilo da interface no celular", ["Clássico", "Euro Truck"], "ui")
			opt_row(par, "Direção no celular (no estilo Euro Truck o volante é o padrão)", ["Botões", "Volante virtual", "Inclinação"], "ctl")
			if int(cfg["ctl"]) == 2:
				opt_row(par, "Inverter direção da inclinação", ["Não", "Sim"], "tiltinv")
				bt("Calibrar inclinação (segure o celular reto e toque)", func(): tilt0 = tilt_angle(), par)
			lab("Tamanho dos botões: %d%%" % int(float(cfg["bscale"]) * 100.0), par)
			var hb = HBoxContainer.new()
			par.add_child(hb)
			bt("−", func(): bump_b(-0.1), hb)
			bt("+", func(): bump_b(0.1), hb)
			bt("Editar posição dos botões (arraste na tela)", start_edit, par)
			bt("Restaurar posição dos botões", func(): reset_bpos(), par)
		else:
			lab("Teclado: W/S acelerar e frear (ré), A/D direção, Espaço freio de mão, X/Z marchas, vírgula e ponto: setas esquerda e direita, V piloto automático (cruise), C câmera, H buzina, M mapa, E entrar, ESC configurações.", par)
	else:
		lab("SOM E TELA", par)
		lab("Volume: %d" % int(cfg["vol"]), par)
		var hv = HBoxContainer.new()
		par.add_child(hv)
		bt("−", func(): bump("vol", -10.0, 0.0, 100.0), hv)
		bt("+", func(): bump("vol", 10.0, 0.0, 100.0), hv)
		lab("Sensibilidade da câmera: %.1f" % cfg["sens"], par)
		var hs = HBoxContainer.new()
		par.add_child(hs)
		bt("−", func(): bump("sens", -0.1, 0.3, 3.0), hs)
		bt("+", func(): bump("sens", 0.1, 0.3, 3.0), hs)
		opt_row(par, "Velocímetro", ["km/h", "mph"], "mph")
		opt_row(par, "Rádio (tecla N)", ["Desligado", "Lo-fi Estrada", "Rock Pesado"], "radio")

func rep_name():
	return REPN[clampi(int(rep / 20.0), 0, 4)]

func stats_page(par):
	if stats_tab == 0:
		lab("Km rodados: %.1f" % stats["km"], par)
		lab("Tempo de jogo: %d min" % int(stats["time"] / 60.0), par)
		lab("Velocidade máxima: %d km/h" % int(stats["vmax"]), par)
		lab("Perfil %d · caminhão atual: %s" % [slot, cur], par)
	elif stats_tab == 1:
		lab("Dinheiro: R$ %s" % fmt(money), par)
		lab("Total ganho: R$ %s" % fmt(stats["earned"]), par)
		var dv = int(stats["deliv"])
		lab("Entregas: %d (no prazo: %d%%)" % [dv, int(100.0 * float(stats["ontime"]) / maxf(1.0, float(dv)))], par)
		lab("Nível %d (XP %d) · Reputação: %d – %s" % [level(), int(xp), int(rep), rep_name()], par)
		lab("Caminhões na garagem: %d · motoristas contratados: %d (R$ %s/min)" % [own.size(), drivers.size(), fmt(fleet_income())], par)
	elif stats_tab == 2:
		lab("Multas: %d" % int(stats["fines"]), par)
		lab("Batidas: %d" % int(stats["crashes"]), par)
		lab("Entregas seguidas sem multa: %d" % int(stats["clean"]), par)
		lab("Dano do caminhão: %d%% · cansaço: %d%%" % [int(dmg), int(fatigue * 100.0)], par)
	else:
		lab("Desbloqueadas: %d de %d" % [ach.size(), ACH.size()], par)
		for a in ACH:
			lab(("[x] " if ach.has(a[0]) else "[  ] ") + a[1] + " – " + a[2], par)

func place_set():
	var vs = get_viewport().get_visible_rect().size
	set_btn.position = Vector2((vs.x - 250.0) / 2.0, 8.0)
	set_pn.position = Vector2((vs.x - 540.0) / 2.0, maxf(8.0, (vs.y - 620.0) / 2.0))
	note_lbl.position = Vector2((vs.x - 900.0) / 2.0, 96.0)
	dash.position = Vector2((vs.x - 340.0) / 2.0, vs.y - 156.0)
	edit_done.position = Vector2((vs.x - 280.0) / 2.0, 20.0)
	mir_tr_l.position = Vector2(vs.x / 2.0 - 360.0, 150.0)
	mir_tr_r.position = Vector2(vs.x / 2.0 + 132.0, 150.0)
	place_home()
	layout_ui()

# ---------- dano, multas, cansaço ----------
func note(t):
	note_txt = t
	note_t = 6.0

func mmss(t):
	var sec = int(maxf(0.0, t))
	return "%d:%02d" % [int(sec / 60.0), sec % 60]

func fine(v, why):
	money = maxf(0.0, money - v)
	stats["fines"] += 1
	stats["clean"] = 0
	rep = maxf(0.0, rep - 1.0)
	note("MULTA R$ %s – %s" % [fmt(v), why])

func on_crash(v0, car):
	var d = clampf(v0 * 0.9, 0.5, 40.0)
	dmg = minf(100.0, dmg + d)
	money = maxf(0.0, money - 300.0)
	stats["crashes"] += 1
	if contract != null:
		var fl = int(contract.get("flag", 0))
		if fl == 1:
			cargo_hp = maxf(0.0, cargo_hp - d * 1.6 * (1.0 - 0.2 * skills["frag"]))
		elif fl == 2 and v0 > 9.0:
			fine(8000.0, "vazamento de carga perigosa")
			rep = maxf(0.0, rep - 3.0)
	if car:
		fine(3000.0, "batida em veículo de passeio")
		rep = maxf(0.0, rep - 2.0)
	else:
		note("Batida! Dano do caminhão: %d%%" % int(dmg))
	if dmg >= 100.0:
		tow()

func tow():
	note("Caminhão destruído! O guincho levou você ao porto (R$ 20.000).")
	money = maxf(0.0, money - 20000.0)
	dmg = 50.0
	cruise = 0.0
	sel_g = 0
	pos = Vector3(4, 0, 182)
	h = PI
	th = PI
	speed = 0.0
	ch = h

func limit_kmh(x, z):
	var lim = 90.0
	if absf(x) < 235.0 and z < 195.0:
		return 30.0
	for c in cities:
		if Vector2(x - c["x"], z - c["z"]).length() < c["R"]:
			lim = 50.0
			break
	if contract != null and int(contract.get("flag", 0)) == 2:
		lim = minf(lim, 70.0)
	return lim

func update_misc(dt):
	note_t = maxf(0.0, note_t - dt)
	if note_lbl != null:
		note_lbl.text = note_txt if note_t > 0.0 else ""
	if fat_ov != null:
		var a = 0.0
		if started:
			a = clampf((fatigue - 0.6) * 1.3, 0.0, 0.6) * (0.7 + 0.3 * sin(clock_t * 2.0))
		fat_ov.color = Color(0, 0, 0, a)
	if smoke_fx != null:
		var on = dmg > 50.0 and not (cab_view and started)
		if smoke_mat != null:
			smoke_mat.albedo_color = Color(0.2, 0.2, 0.2, 0.15 + 0.25 * clampf((dmg - 50.0) / 50.0, 0.0, 1.0))
		smoke_fx.visible = not (cab_view and started)
		if smoke_fx.emitting != on:
			smoke_fx.emitting = on
	amb = move_toward(amb, 1.0 if limit_kmh(pos.x, pos.z) < 60.0 else 0.0, dt * 0.5)
	if tail_mat != null:
		var br = (Input.is_action_pressed("brk") and speed > 0.5) or Input.is_action_pressed("hand")
		tail_mat.emission_energy_multiplier = 1.0 + (4.0 if br else 0.0)
	if Input.is_action_just_pressed("radio"):
		cfg["radio"] = (int(cfg["radio"]) + 1) % 3
		note(["Rádio desligado", "Rádio: Lo-fi Estrada", "Rádio: Rock Pesado"][int(cfg["radio"])])
		save_game()
	update_fleet(dt)
	ach_t -= dt
	if ach_t <= 0.0:
		ach_t = 2.0
		check_ach()

func update_driving(dt):
	stats["time"] += dt
	stats["km"] += absf(speed) * dt / 1000.0
	stats["vmax"] = maxf(stats["vmax"], absf(speed) * 3.6)
	police_cd = maxf(0.0, police_cd - dt)
	if absf(speed) > 3.0:
		fatigue = minf(1.0, fatigue + dt / 900.0)
	elif near_obj != null and near_obj["t"] == "posto" and absf(speed) < 1.5:
		fatigue = maxf(0.0, fatigue - dt * 0.05)
	if fatigue > 0.6 and fat_prev <= 0.6:
		note("Você está cansado. Pare em um posto para descansar.")
	if fatigue > 0.85 and fat_prev <= 0.85:
		note("PERIGO: sono ao volante! Pare agora.")
	fat_prev = fatigue
	drowsy_t = maxf(0.0, drowsy_t - dt)
	if fatigue > 0.75:
		drowsy_wait -= dt
		if drowsy_wait <= 0.0:
			drowsy_t = 0.7
			drowsy_dir = [-1.0, 1.0][randi() % 2]
			drowsy_wait = randf_range(4.0, 9.0) * (1.4 - fatigue)
	if Input.is_action_just_pressed("sigl"):
		sig_dir = 0.0 if sig_dir > 0.0 else 1.0
		sig_ph = 0.0
		tick_t = 0.03
	if Input.is_action_just_pressed("sigr"):
		sig_dir = 0.0 if sig_dir < 0.0 else -1.0
		sig_ph = 0.0
		tick_t = 0.03
	if Input.is_action_just_pressed("hazard"):
		hazard = not hazard
		sig_ph = 0.0
		tick_t = 0.03
	if Input.is_action_just_pressed("lamp"):
		lamp_mode = (lamp_mode + 1) % 3
		note(["Faróis: automático", "Faróis: ligados", "Faróis: desligados"][lamp_mode])
	sig_t = 1.0 if (sig_dir != 0.0 or hazard) else 0.0
	if sig_t > 0.3:
		sig_ph += dt
		if sig_ph >= 0.45:
			sig_ph = 0.0
			tick_t = 0.03
	if prev_spd > 3.0 and speed <= 0.6:
		hiss = 0.7
	if Input.is_action_just_pressed("hand"):
		hiss = 0.4
	prev_spd = speed
	check_police()
	update_cps(dt)
	update_lights(dt)
	autosave_t += dt
	if autosave_t >= 30.0:
		autosave_t = 0.0
		save_game()

func check_police():
	if police_cd > 0.0:
		return
	var kmh = absf(speed) * 3.6
	var lim = limit_kmh(pos.x, pos.z)
	if kmh < lim * 1.12 + 3.0:
		return
	for v in traffic:
		if v["kind"] != 8:
			continue
		var g = v["g"]
		if g.visible and absf(g.position.x - pos.x) < 40.0 and absf(g.position.z - pos.z) < 40.0:
			fine(600.0 + (kmh - lim) * 45.0, "excesso de velocidade (%d km/h, limite %d)" % [int(kmh), int(lim)])
			police_cd = 25.0
			return

func fprice(o):
	var base = 6.0
	if o["city"] != "":
		for c in cities:
			if c["n"] == o["city"]:
				var f = 1.0
				if CO.has(c["c"]):
					f = CO[c["c"]][0]
				base = 4.2 + hsh(c["x"], c["z"]) * 2.0 + f * 0.7
	else:
		base = 6.8 + hsh(o["x"], o["z"]) * 1.4
	return base

# ---------- entrega, reputação, conquistas ----------
func finish_contract():
	var c = contract
	var late = maxf(0.0, ctime - c["dl"])
	var pf = 1.0
	var msg = ""
	if late > 0.0:
		pf = 1.0 - minf(0.5, late / c["dl"])
		rep -= 3.0
		msg = "atraso: pagamento -%d%%" % int((1.0 - pf) * 100.0)
	else:
		var left = (c["dl"] - ctime) / c["dl"]
		pf = 1.15 + 0.1 * clampf(left, 0.0, 1.0)
		rep += 3.0
		stats["ontime"] += 1
		msg = "no prazo: bônus +%d%%" % int((pf - 1.0) * 100.0)
	var fl = int(c.get("flag", 0))
	if fl == 1:
		pf *= clampf(cargo_hp / 100.0, 0.3, 1.0)
		if cargo_hp >= 90.0:
			unlock("fragile")
		if cargo_hp < 60.0:
			rep -= 2.0
	elif fl == 2:
		unlock("hazard")
		rep += 2.0
	var got = c["pay"] * pf
	money += got
	stats["deliv"] += 1
	stats["earned"] += got
	stats["clean"] += 1
	rep = clampf(rep, 0.0, 100.0)
	cargo_hp = 100.0
	var l0 = level()
	var gx = int(c["dist"] / 1000.0 * 10.0) + (60 if late <= 0.0 else 0) + [0, 40, 80][fl]
	xp += gx
	note("Entrega concluída: R$ %s (%s) · +%d XP%s" % [fmt(got), msg, gx, " · NÍVEL %d! Ganhou 1 ponto de habilidade" % level() if level() > l0 else ""])

func unlock(id):
	if ach.has(id):
		return
	ach[id] = true
	for a in ACH:
		if a[0] == id:
			note("Conquista desbloqueada: " + a[1])

func check_ach():
	var ok = false
	for a in ACH:
		if ach.has(a[0]):
			continue
		ok = false
		match a[0]:
			"first":
				ok = stats["deliv"] >= 1
			"d10":
				ok = stats["deliv"] >= 10
			"d50":
				ok = stats["deliv"] >= 50
			"km100":
				ok = stats["km"] >= 100.0
			"km1000":
				ok = stats["km"] >= 1000.0
			"clean5":
				ok = stats["clean"] >= 5
			"rich":
				ok = money >= 1000000.0
			"fleet":
				ok = own.size() >= 3
			"rep50":
				ok = rep >= 50.0
			"driver":
				ok = drivers.size() >= 1
		if ok:
			unlock(a[0])
			save_game()

# ---------- garagem: conserto e motoristas ----------
func truck_val(id):
	for c in CAT:
		if c[0] == id:
			return maxf(float(c[2]), 300000.0)
	return 300000.0

func fleet_income():
	var t = 0.0
	for id in drivers:
		t += truck_val(id) * 0.01
	return t

func update_fleet(dt):
	if drivers.is_empty():
		return
	drv_t += dt
	if drv_t >= 30.0:
		var inc = fleet_income() * drv_t / 60.0
		drv_t = 0.0
		money += inc
		stats["earned"] += inc
		note("Motoristas contratados renderam R$ %s" % fmt(inc))

func garage_extra():
	repair_ui()
	drivers_ui()

func repair_ui():
	var cost = dmg * 1800.0
	if dmg > 0.5:
		bt("Consertar caminhão (dano %d%%) – R$ %s" % [int(dmg), fmt(cost)], repair, null, money < cost)
	else:
		lab("Caminhão em perfeito estado.")

func drivers_ui():
	lab("Motoristas contratados (renda automática)")
	for c in CAT:
		if own.has(c[0]) and c[0] != cur:
			var val = truck_val(c[0])
			if drivers.has(c[0]):
				bt("%s: ativo (R$ %s/min) – Demitir" % [c[1], fmt(val * 0.01)], func(): fire(c[0]))
			else:
				bt("Contratar motorista p/ %s – R$ %s" % [c[1], fmt(val * 0.25)], func(): hire(c[0]), null, money < val * 0.25)

func repair():
	var cost = dmg * 1800.0
	if money >= cost:
		money -= cost
		dmg = 0.0
		own[cur]["dmg"] = 0.0
		save_game()
	lobby(cur_tab)

func hire(id):
	var cost = truck_val(id) * 0.25
	if money >= cost and not drivers.has(id):
		money -= cost
		drivers[id] = true
		save_game()
	lobby(cur_tab)

func fire(id):
	drivers.erase(id)
	lobby(cur_tab)

func build_smoke():
	smoke_fx = CPUParticles3D.new()
	smoke_fx.amount = 16
	smoke_fx.lifetime = 1.3
	smoke_fx.local_coords = false
	smoke_fx.direction = Vector3(0, 1, 0)
	smoke_fx.spread = 18.0
	smoke_fx.gravity = Vector3(0, 1.5, 0)
	smoke_fx.initial_velocity_min = 0.6
	smoke_fx.initial_velocity_max = 1.4
	smoke_fx.scale_amount_min = 0.25
	smoke_fx.scale_amount_max = 0.6
	var sm = SphereMesh.new()
	sm.radius = 0.35
	sm.height = 0.7
	sm.radial_segments = 8
	sm.rings = 4
	smoke_fx.mesh = sm
	var mt = StandardMaterial3D.new()
	mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mt.albedo_color = Color(0.25, 0.25, 0.25, 0.25)
	smoke_mat = mt
	smoke_fx.material_override = mt
	smoke_fx.position = Vector3(0, 2.4, 3.3)
	smoke_fx.emitting = false
	truck.add_child(smoke_fx)

# ---------- pedágios, balanças e radares ----------
func city_r_at(x, z):
	for c in cities:
		if absf(c["x"] - x) < 1.0 and absf(c["z"] - z) < 1.0:
			return c["R"]
	return 0.0

func build_checkpoints():
	cps = []
	for r in roads:
		var a = Vector2(r[0], r[1])
		var b = Vector2(r[2], r[3])
		var L = a.distance_to(b)
		var dir = (b - a) / L
		var ra = city_r_at(a.x, a.y)
		var rb = city_r_at(b.x, b.y)
		if ra > 0.0 and L > ra * 0.8 + 400.0:
			add_cp("radar", a + dir * (ra * 0.8), dir)
			add_city_sign(city_name_at(a.x, a.y), a + dir * (ra + 90.0), dir, false)
		if rb > 0.0 and L > rb * 0.8 + 400.0:
			add_cp("radar", b - dir * (rb * 0.8), dir)
			add_city_sign(city_name_at(b.x, b.y), b - dir * (rb + 90.0), dir, true)
		if L > 9000.0:
			var k = 1
			while k * 9000.0 < L - 1500.0:
				var sp = k * 9000.0 - 1500.0 + hsh(float(k), L) * 1000.0
				if sp > ra + 700.0 and sp < L - rb - 700.0:
					add_cp("toll", a + dir * sp, dir)
				k += 1
		if L > 14000.0:
			var sw = L * 0.4 + 350.0
			if sw > ra + 900.0 and sw < L - rb - 900.0:
				add_cp("weigh", a + dir * sw, dir)

func add_cp(t, p, dir):
	var n = Node3D.new()
	add_child(n)
	n.position = Vector3(p.x, ter_y(p.x, p.y), p.y)
	n.rotation.y = atan2(dir.x, dir.y)
	var price = 0.0
	var arms = []
	if t == "radar":
		box(n, Vector3(0.3, 6.0, 0.3), 0x555555, Vector3(8.5, 3.0, 0))
		box(n, Vector3(1.2, 0.8, 0.8), 0x222222, Vector3(8.5, 6.2, 0))
		sign3(n, "RADAR 50 km/h", Vector3(8.5, 7.4, 0), 0.0, 1.0, true, Color(1, 0.9, 0.2))
	else:
		box(n, Vector3(0.9, 6.0, 0.9), 0xdddddd, Vector3(-8.5, 3.0, 0))
		box(n, Vector3(0.9, 6.0, 0.9), 0xdddddd, Vector3(8.5, 3.0, 0))
		box(n, Vector3(18.0, 0.9, 1.2), 0x1f5fa8 if t == "toll" else 0x2f7d4f, Vector3(0, 6.2, 0))
		box(n, Vector3(2.2, 3.0, 4.0), 0xcfd8dc, Vector3(11.0, 1.5, 3.0))
		var txt = "BALANÇA – PARE"
		if t == "toll":
			price = roundf(12.0 + hsh(p.x, p.y) * 38.0)
			txt = "PEDÁGIO R$ %d – PARE" % int(price)
		sign3(n, txt, Vector3(0, 7.6, 0), 0.0, 1.4, true, Color(1, 1, 1))
		for sd in [-1.0, 1.0]:
			var pv = Node3D.new()
			pv.position = Vector3(sd * 7.0, 1.1, 0)
			n.add_child(pv)
			box(pv, Vector3(7.0, 0.25, 0.25), 0xd62020, Vector3(-sd * 3.5, 0, 0))
			arms.append([pv, sd])
	cps.append({"t": t, "p": p, "dir": dir, "node": n, "price": price, "open": 0.0, "prev": 0.0, "arms": arms, "cd": 0.0})

func update_cps(dt):
	for c in cps:
		var dx = pos.x - c["p"].x
		var dz = pos.z - c["p"].y
		if absf(dx) > 80.0 or absf(dz) > 80.0:
			c["prev"] = 0.0
			continue
		c["cd"] = maxf(0.0, c["cd"] - dt)
		c["open"] = maxf(0.0, c["open"] - dt)
		var along = dx * c["dir"].x + dz * c["dir"].y
		var lat = absf(-dx * c["dir"].y + dz * c["dir"].x)
		for ar in c["arms"]:
			ar[0].rotation.z = -ar[1] * 1.3 * clampf(c["open"], 0.0, 1.0)
		var prev = c["prev"]
		c["prev"] = along
		if lat > 9.0 or c["cd"] > 0.0:
			continue
		var kmh = absf(speed) * 3.6
		if c["t"] == "radar":
			if prev * along < 0.0:
				c["cd"] = 6.0
				var lim = limit_kmh(pos.x, pos.z)
				if kmh > lim + 7.0:
					fine(500.0 + (kmh - lim) * 60.0, "radar: %d km/h, limite %d" % [int(kmh), int(lim)])
		elif absf(along) < 14.0 and absf(speed) < 2.0 and c["open"] <= 0.0:
			c["cd"] = 12.0
			c["open"] = 8.0
			if c["t"] == "toll":
				money = maxf(0.0, money - c["price"])
				note("Pedágio pago: R$ %d" % int(c["price"]))
			else:
				var tot = 16.0 + load_t()
				if tot > 40.0:
					fine(4000.0, "excesso de peso na balança (%d t)" % int(tot))
				else:
					note("Pesagem OK: %d t" % int(tot))
		elif prev * along < 0.0 and c["open"] <= 0.0:
			c["cd"] = 10.0
			fine(2000.0, "passou direto no " + ("pedágio" if c["t"] == "toll" else "posto de pesagem"))

# ---------- carretas ----------
func lm_vis(v):
	load_mesh.visible = v and tr_cur == "bau"

func set_trailer(t):
	tr_cur = t
	trl_tank.visible = t == "tanque"
	trl_dump.visible = t == "cacamba"
	if t != "bau":
		load_mesh.visible = false

func buy_trailer(t):
	if money >= t[2] and not own_tr.has(t[0]):
		money -= t[2]
		own_tr[t[0]] = true
		set_trailer(t[0])
		save_game()
	lobby("trailers")

# ---------- semáforos e pedestres ----------
func emat(col):
	var m = StandardMaterial3D.new()
	m.albedo_color = col
	m.emission_enabled = true
	m.emission = col
	m.emission_energy_multiplier = 1.6
	return m

func build_lights_pool():
	light_mats = [emat(Color(0.1, 0.9, 0.3)), emat(Color(1.0, 0.75, 0.1)), emat(Color(1.0, 0.15, 0.1))]
	for k in 12:
		var n = Node3D.new()
		add_child(n)
		box(n, Vector3(0.35, 6.4, 0.35), 0x333333, Vector3(0, 3.2, 0))
		box(n, Vector3(1.3, 0.9, 1.3), 0x111111, Vector3(0, 6.5, 0))
		var ls = []
		for sp in [[0.0, 0.7], [0.0, -0.7], [0.7, 0.0], [-0.7, 0.0]]:
			var lm = MeshInstance3D.new()
			var bm = BoxMesh.new()
			bm.size = Vector3(0.5, 0.5, 0.5)
			lm.mesh = bm
			lm.position = Vector3(sp[0], 6.5, sp[1])
			lm.material_override = light_mats[0]
			n.add_child(lm)
			ls.append(lm)
		n.visible = false
		lights.append({"n": n, "ls": ls, "cx": 0.0, "cz": 0.0, "st": [-1, -1], "act": false, "ins": false})
		for ax in [0, 1]:
			var pn = Node3D.new()
			add_child(pn)
			box(pn, Vector3(0.5, 1.0, 0.35), CC[randi() % CC.size()], Vector3(0, 1.1, 0))
			box(pn, Vector3(0.28, 0.28, 0.28), 0xf0c8a0, Vector3(0, 1.75, 0))
			pn.visible = false
			peds.append({"n": pn, "li": k, "ax": ax, "u": -16.0, "dir": 1.0})

func light_state(axis, t):
	var ph = fposmod(t, 20.0)
	if axis == 0:
		if ph < 8.0:
			return 0
		if ph < 10.0:
			return 1
		return 2
	if ph < 10.0:
		return 2
	if ph < 18.0:
		return 0
	return 1

func refresh_lights():
	var cx = roundi(pos.x / 64.0)
	var cz = roundi(pos.z / 64.0)
	if Vector2(cx, cz) == light_cell:
		return
	light_cell = Vector2(cx, cz)
	var city = null
	for c in cities:
		if Vector2(pos.x - c["x"], pos.z - c["z"]).length() < c["R"] - 20.0:
			city = c
	var maxl = 6 if int(cfg.get("lowp", 0)) == 1 else 12
	var cand = []
	if city != null:
		var i0 = roundi((pos.x - city["x"]) / 64.0)
		var j0 = roundi((pos.z - city["z"]) / 64.0)
		for i in range(i0 - 3, i0 + 4):
			for j in range(j0 - 3, j0 + 4):
				var ix = city["x"] + i * 64.0
				var iz = city["z"] + j * 64.0
				var dc = Vector2(ix - city["x"], iz - city["z"]).length()
				if dc > 40.0 and dc < city["R"] - 40.0:
					cand.append(Vector2(ix, iz))
		var me = Vector2(pos.x, pos.z)
		cand.sort_custom(func(a, b): return a.distance_to(me) < b.distance_to(me))
	for k in lights.size():
		var L = lights[k]
		if k < cand.size() and k < maxl:
			L["act"] = true
			L["cx"] = cand[k].x
			L["cz"] = cand[k].y
			L["n"].position = Vector3(cand[k].x + 11.0, 0, cand[k].y + 11.0)
			L["n"].visible = true
			L["st"] = [-1, -1]
			L["ins"] = false
		else:
			L["act"] = false
			L["n"].visible = false

func update_lights(dt):
	refresh_lights()
	viol_cd = maxf(0.0, viol_cd - dt)
	ped_cd = maxf(0.0, ped_cd - dt)
	var axis = 0 if absf(cos(h)) > absf(sin(h)) else 1
	var s0 = light_state(0, clock_t)
	var s1 = light_state(1, clock_t)
	for L in lights:
		if not L["act"]:
			continue
		if L["st"][0] != s0 or L["st"][1] != s1:
			L["st"] = [s0, s1]
			L["ls"][0].material_override = light_mats[s0]
			L["ls"][1].material_override = light_mats[s0]
			L["ls"][2].material_override = light_mats[s1]
			L["ls"][3].material_override = light_mats[s1]
		var inside = absf(pos.x - L["cx"]) < 7.0 and absf(pos.z - L["cz"]) < 7.0
		if inside and not L["ins"] and absf(speed) > 3.0 and viol_cd <= 0.0:
			if light_state(axis, clock_t) == 2:
				fine(1500.0, "avançou o sinal vermelho")
				viol_cd = 8.0
		L["ins"] = inside
	update_peds(dt)

func update_peds(dt):
	for p in peds:
		var L = lights[p["li"]]
		if not L["act"]:
			p["n"].visible = false
			continue
		p["n"].visible = true
		if light_state(p["ax"], clock_t) == 2:
			p["u"] += p["dir"] * 1.4 * dt
			if p["u"] > 16.0:
				p["u"] = 16.0
				p["dir"] = -1.0
			elif p["u"] < -16.0:
				p["u"] = -16.0
				p["dir"] = 1.0
		var pp = Vector3(L["cx"], 0.0, L["cz"])
		if p["ax"] == 0:
			pp += Vector3(p["u"], 0, 10.0)
		else:
			pp += Vector3(10.0, 0, p["u"])
		p["n"].position = pp
		if ped_cd <= 0.0 and absf(speed) > 1.0 and Vector2(pp.x - pos.x, pp.z - pos.z).length() < 2.4:
			ped_cd = 6.0
			p["u"] = -16.0
			p["dir"] = 1.0
			fine(20000.0, "pedestre atingido!")
			rep = maxf(0.0, rep - 8.0)
			speed *= 0.3

# ---------- controles, desempenho, retrovisores ----------
func qlv():
	return 0 if int(cfg["lowp"]) == 1 else int(cfg["q"])

func title_lab(t):
	var l = Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", 40)
	l.add_theme_color_override("font_color", Color(0.95, 0.7, 0.0))
	lp_box.add_child(l)

func bump_b(d):
	cfg["bscale"] = snappedf(clampf(float(cfg["bscale"]) + d, 0.6, 1.6), 0.1)
	apply_cfg()
	save_game()
	if set_open:
		set_panel()
	else:
		lobby("cfg")

func reset_bpos():
	cfg["bpos"] = {}
	apply_cfg()
	save_game()
	if set_open:
		set_panel()
	else:
		lobby("cfg")

func start_edit():
	if not touch:
		return
	if not started:
		note("Abra a edição durante o jogo (botão CONFIGURAÇÕES).")
		return
	close_set()
	edit_mode = true
	edit_drag = null

func end_edit():
	edit_mode = false
	save_game()

func build_mirrors(root):
	for side in [0, 1]:
		var vp = SubViewport.new()
		vp.size = Vector2i(256, 128)
		vp.msaa_3d = Viewport.MSAA_DISABLED
		vp.render_target_update_mode = SubViewport.UPDATE_DISABLED
		add_child(vp)
		var mc = Camera3D.new()
		mc.fov = 60.0
		mc.far = 400.0
		vp.add_child(mc)
		mc.current = true
		var fr = ColorRect.new()
		fr.color = Color(0.05, 0.08, 0.1, 0.9)
		fr.size = Vector2(228, 114)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fr.visible = false
		root.add_child(fr)
		var trc = TextureRect.new()
		trc.texture = vp.get_texture()
		trc.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		trc.stretch_mode = TextureRect.STRETCH_SCALE
		trc.flip_h = true
		trc.size = Vector2(220, 106)
		trc.position = Vector2(4, 4)
		trc.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fr.add_child(trc)
		if side == 0:
			mir_vp_l = vp
			mir_cam_l = mc
			mir_tr_l = fr
		else:
			mir_vp_r = vp
			mir_cam_r = mc
			mir_tr_r = fr

func update_mirrors():
	var on = int(cfg["mirr"]) == 1 and int(cfg["lowp"]) == 0 and started and not map_open and not set_open and not edit_mode
	if mir_tr_l.visible != on:
		mir_tr_l.visible = on
		mir_tr_r.visible = on
		var md = SubViewport.UPDATE_ALWAYS if on else SubViewport.UPDATE_DISABLED
		mir_vp_l.render_target_update_mode = md
		mir_vp_r.render_target_update_mode = md
	if not on:
		return
	mir_cam_l.global_position = truck.to_global(Vector3(1.5, 3.2, 2.4))
	mir_cam_l.look_at(truck.to_global(Vector3(7.0, 3.0, -20.0)))
	mir_cam_r.global_position = truck.to_global(Vector3(-1.5, 3.2, 2.4))
	mir_cam_r.look_at(truck.to_global(Vector3(-7.0, 3.0, -20.0)))

# ---------- nível e habilidades ----------
func level():
	return 1 + int(sqrt(xp / 120.0))

func skill_pts():
	var used = 0
	for k in skills:
		used += int(skills[k])
	return level() - 1 - used

func buy_skill(id):
	if skill_pts() > 0 and int(skills[id]) < 3:
		skills[id] = int(skills[id]) + 1
		save_game()
	lobby("skills")

# ---------- painel de instrumentos ----------
func dial(c, r, frac, ticks, col):
	dash.draw_circle(c, r, Color(0.02, 0.03, 0.05, 0.9))
	dash.draw_arc(c, r - 3.0, deg_to_rad(135.0), deg_to_rad(405.0), 48, Color(0.5, 0.55, 0.6), 2.0)
	for i in range(ticks + 1):
		var a = deg_to_rad(135.0 + 270.0 * float(i) / float(ticks))
		var d = Vector2(cos(a), sin(a))
		dash.draw_line(c + d * (r - 11.0), c + d * (r - 3.0), Color(0.9, 0.9, 0.9), 2.0)
	var an = deg_to_rad(135.0 + 270.0 * clampf(frac, 0.0, 1.0))
	dash.draw_line(c, c + Vector2(cos(an), sin(an)) * (r - 9.0), col, 3.0)
	dash.draw_circle(c, 4.0, col)

func dash_bar(y, label, frac, col):
	var f = ThemeDB.fallback_font
	dash.draw_string(f, Vector2(214, y + 7), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.8, 0.85, 0.9))
	dash.draw_rect(Rect2(246, y, 70, 7), Color(0.15, 0.17, 0.2), true)
	dash.draw_rect(Rect2(246, y, 70.0 * clampf(frac, 0.0, 1.0), 7), col, true)

func draw_dash():
	var f = ThemeDB.fallback_font
	var mph = int(cfg["mph"]) == 1
	var uk = 0.621371 if mph else 1.0
	var kmh = absf(speed) * 3.6
	dash.draw_rect(Rect2(0, 12, 340, 138), Color(0.03, 0.05, 0.08, 0.6), true)
	dial(Vector2(78, 78), 62.0, kmh / 140.0, 14, Color(1.0, 0.35, 0.1))
	dash.draw_string(f, Vector2(18, 112), "%d" % int(kmh * uk), HORIZONTAL_ALIGNMENT_CENTER, 120, 26, Color.WHITE)
	dash.draw_string(f, Vector2(18, 128), "mph" if mph else "km/h", HORIZONTAL_ALIGNMENT_CENTER, 120, 12, Color(0.7, 0.75, 0.8))
	var rc = Color(0.95, 0.7, 0.0) if rpm01 < 1.0 else Color(1.0, 0.15, 0.1)
	dial(Vector2(262, 96), 46.0, rpm01 / 1.15, 12, rc)
	dash.draw_string(f, Vector2(214, 130), "rpm x100", HORIZONTAL_ALIGNMENT_CENTER, 96, 10, Color(0.7, 0.75, 0.8))
	var gtxt = gear_txt()
	dash.draw_string(f, Vector2(140, 52), gtxt, HORIZONTAL_ALIGNMENT_CENTER, 74, 34, Color(0.95, 0.7, 0.0))
	dash.draw_string(f, Vector2(140, 66), "AUTO" if int(cfg["gear"]) == 0 else "MANUAL", HORIZONTAL_ALIGNMENT_CENTER, 74, 10, Color(0.7, 0.75, 0.8))
	dash.draw_circle(Vector2(177, 100), 24.0, Color(0.85, 0.1, 0.1))
	dash.draw_circle(Vector2(177, 100), 19.0, Color.WHITE)
	dash.draw_string(f, Vector2(147, 107), "%d" % int(limit_kmh(pos.x, pos.z) * uk), HORIZONTAL_ALIGNMENT_CENTER, 60, 20, Color.BLACK)
	if cruise > 0.0:
		dash.draw_string(f, Vector2(130, 144), "CRUISE %d" % int(cruise * 3.6 * uk), HORIZONTAL_ALIGNMENT_CENTER, 94, 12, Color(0.2, 1.0, 0.4))
	else:
		dash.draw_string(f, Vector2(130, 144), "CRUISE (V)", HORIZONTAL_ALIGNMENT_CENTER, 94, 11, Color(0.45, 0.5, 0.55))
	dash_bar(18, "COMB", fuel, Color(0.2, 0.8, 0.3) if fuel > 0.15 else Color(1.0, 0.2, 0.1))
	dash_bar(30, "DANO", dmg / 100.0, Color(1.0, 0.3, 0.2))
	dash_bar(42, "SONO", fatigue, Color(1.0, 0.8, 0.2))
	if sig_t > 0.3 and sig_ph < 0.25:
		for sd2 in sig_arrows():
			var sx = 150.0 if sd2 > 0.0 else 204.0
			var dr = -1.0 if sd2 > 0.0 else 1.0
			dash.draw_colored_polygon(PackedVector2Array([Vector2(sx + dr * 10.0, 26.0), Vector2(sx - dr * 6.0, 18.0), Vector2(sx - dr * 6.0, 34.0)]), Color(0.2, 1.0, 0.3))

# ---------- ruas das cidades ----------
func over_btn(p):
	for t in tb_list:
		if t[0].visible and Rect2(t[0].global_position - t[3] / 2.0, t[3]).has_point(p):
			return true
	return false

func street_tex():
	var im = Image.create(256, 256, false, Image.FORMAT_RGB8)
	for y in 256:
		for x in 256:
			im.set_pixel(x, y, tx_street(x, y))
	im.generate_mipmaps()
	return ImageTexture.create_from_image(im)

func tx_street(x, y):
	var wx = x * 0.25
	var wz = y * 0.25
	var dx = absf(wx - 32.0)
	var dz = absf(wz - 32.0)
	if dx > 17.0 and dz > 17.0:
		if dx < 20.0 or dz < 20.0:
			var sw = 0.5 + randf() * 0.06
			return Color(sw, sw, sw * 0.98)
		var bl = 0.27 + randf() * 0.03
		return Color(bl, bl, bl)
	var wht = Color(0.9, 0.9, 0.88)
	var yel = Color(0.95, 0.8, 0.2)
	if dz >= 18.0 and dz <= 21.0 and dx < 15.0 and int(wx * 1.5) % 2 == 0:
		return wht
	if dx >= 18.0 and dx <= 21.0 and dz < 15.0 and int(wz * 1.5) % 2 == 0:
		return wht
	if dz > 22.0:
		if dx > 0.3 and dx < 0.9:
			return yel
		if dx > 15.6 and dx < 16.2:
			return wht
		if dx > 8.2 and dx < 8.6 and int(wz * 0.25) % 2 == 0:
			return wht
	if dx > 22.0:
		if dz > 0.3 and dz < 0.9:
			return yel
		if dz > 15.6 and dz < 16.2:
			return wht
		if dz > 8.2 and dz < 8.6 and int(wx * 0.25) % 2 == 0:
			return wht
	var v = 0.2 + randf() * 0.05
	return Color(v, v, v * 1.05)

func disc_mesh(c):
	var R = c["R"]
	var seg = 48
	var verts = PackedVector3Array()
	var nrm = PackedVector3Array()
	var uvs = PackedVector2Array()
	var idx = PackedInt32Array()
	verts.append(Vector3(c["x"], 0.012, c["z"]))
	nrm.append(Vector3.UP)
	uvs.append(Vector2(R / 64.0, R / 64.0))
	for i in range(seg):
		var a = TAU * float(i) / float(seg)
		var px = cos(a) * R
		var pz = sin(a) * R
		verts.append(Vector3(c["x"] + px, 0.012, c["z"] + pz))
		nrm.append(Vector3.UP)
		uvs.append(Vector2((px + R) / 64.0, (pz + R) / 64.0))
	for i in range(seg):
		idx.append(0)
		idx.append(1 + i)
		idx.append(1 + (i + 1) % seg)
	var arr = []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts
	arr[Mesh.ARRAY_NORMAL] = nrm
	arr[Mesh.ARRAY_TEX_UV] = uvs
	arr[Mesh.ARRAY_INDEX] = idx
	var am = ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	return am

# ---------- ruas das cidades ----------
func st_quad(v, u, ix, x0, z0, x1, z1, y, a, b, c2, d):
	var k = v.size()
	v.append(Vector3(x0, y, z0))
	v.append(Vector3(x1, y, z0))
	v.append(Vector3(x0, y, z1))
	v.append(Vector3(x1, y, z1))
	u.append(a)
	u.append(b)
	u.append(c2)
	u.append(d)
	ix.append(k)
	ix.append(k + 1)
	ix.append(k + 2)
	ix.append(k + 1)
	ix.append(k + 3)
	ix.append(k + 2)

func st_surface(am, mats, v, u, ix, m):
	if v.size() == 0:
		return
	var nrm = PackedVector3Array()
	nrm.resize(v.size())
	nrm.fill(Vector3.UP)
	var arr = []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = v
	arr[Mesh.ARRAY_NORMAL] = nrm
	arr[Mesh.ARRAY_TEX_UV] = u
	arr[Mesh.ARRAY_INDEX] = ix
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	mats.append(m)

func build_streets(c):
	if zebra_mat == null:
		zebra_mat = StandardMaterial3D.new()
		zebra_mat.albedo_texture = tex["zebra"]
		zebra_mat.roughness = 0.9
		zebra_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	var rv = PackedVector3Array()
	var ru = PackedVector2Array()
	var ri = PackedInt32Array()
	var zv = PackedVector3Array()
	var zu = PackedVector2Array()
	var zi = PackedInt32Array()
	var sz = int(c["sz"])
	var lim = c["R"] - 24.0
	var pl = Vector2(0.3, 0.3)
	var sl = 46.0 / 16.0
	for k in range(-sz, sz + 1):
		for l in range(-sz, sz + 1):
			var cx = c["x"] + k * 64.0
			var cz = c["z"] + l * 64.0
			if Vector2(cx - c["x"], cz - c["z"]).length() > lim:
				continue
			st_quad(rv, ru, ri, cx - 9.0, cz - 9.0, cx + 9.0, cz + 9.0, 0.07, pl, pl, pl, pl)
			if Vector2(cx - c["x"], cz + 32.0 - c["z"]).length() < lim:
				st_quad(rv, ru, ri, cx - 9.0, cz + 9.0, cx + 9.0, cz + 55.0, 0.07, Vector2(0, 0), Vector2(1, 0), Vector2(0, sl), Vector2(1, sl))
			if Vector2(cx + 32.0 - c["x"], cz - c["z"]).length() < lim:
				st_quad(rv, ru, ri, cx + 9.0, cz - 9.0, cx + 55.0, cz + 9.0, 0.07, Vector2(0, 0), Vector2(0, sl), Vector2(1, 0), Vector2(1, sl))
			for sd in [-1.0, 1.0]:
				var za = cz + sd * 9.0
				var zb = cz + sd * 13.0
				st_quad(zv, zu, zi, cx - 9.0, minf(za, zb), cx + 9.0, maxf(za, zb), 0.09, Vector2(-1.125, 0), Vector2(1.125, 0), Vector2(-1.125, 1), Vector2(1.125, 1))
				var xa = cx + sd * 9.0
				var xb = cx + sd * 13.0
				st_quad(zv, zu, zi, minf(xa, xb), cz - 9.0, maxf(xa, xb), cz + 9.0, 0.09, Vector2(-1.125, 0), Vector2(-1.125, 1), Vector2(1.125, 0), Vector2(1.125, 1))
	var am = ArrayMesh.new()
	var mats = []
	st_surface(am, mats, rv, ru, ri, road_mat)
	st_surface(am, mats, zv, zu, zi, zebra_mat)
	var mi = MeshInstance3D.new()
	mi.mesh = am
	for i in mats.size():
		mi.set_surface_override_material(i, mats[i])
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)

# ---------- noite bonita: estrelas, lua e luar ----------
func build_night():
	star_mat = StandardMaterial3D.new()
	star_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	star_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	star_mat.albedo_color = Color(1, 1, 1, 0.0)
	star_mat.disable_fog = true
	var sm = SphereMesh.new()
	sm.radius = 0.9
	sm.height = 1.8
	sm.radial_segments = 4
	sm.rings = 2
	var mm = MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = sm
	mm.instance_count = 350
	for i in 350:
		var d = Vector3(randf_range(-1.0, 1.0), randf_range(0.04, 1.0), randf_range(-1.0, 1.0)).normalized() * 320.0
		var sc = randf_range(0.5, 1.4)
		mm.set_instance_transform(i, Transform3D(Basis().scaled(Vector3(sc, sc, sc)), d))
	stars = MultiMeshInstance3D.new()
	stars.multimesh = mm
	stars.material_override = star_mat
	stars.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	stars.visible = false
	add_child(stars)
	moon = MeshInstance3D.new()
	var ms = SphereMesh.new()
	ms.radius = 12.0
	ms.height = 24.0
	moon.mesh = ms
	var mm2 = StandardMaterial3D.new()
	mm2.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mm2.albedo_color = Color(0.93, 0.95, 1.0)
	mm2.disable_fog = true
	moon.material_override = mm2
	moon.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	moon.visible = false
	add_child(moon)
	moon_l = DirectionalLight3D.new()
	moon_l.light_color = Color(0.55, 0.65, 1.0)
	moon_l.shadow_enabled = false
	moon_l.light_energy = 0.0
	moon_l.visible = false
	add_child(moon_l)

func update_night(e, day, oc):
	var night = clampf(1.0 - day * 1.4, 0.0, 1.0) * (1.0 - oc)
	stars.visible = night > 0.05
	star_mat.albedo_color = Color(1, 1, 1, night)
	stars.global_position = cam.global_position
	var sx = deg_to_rad(-e * 70.0)
	var sy = deg_to_rad((tod - 12.0) * 12.0 - 30.0)
	var to_sun = Basis.from_euler(Vector3(sx, sy, 0.0)) * Vector3(0, 0, 1)
	var to_moon = -to_sun
	moon.visible = to_moon.y > 0.02 and night > 0.05
	moon.global_position = cam.global_position + to_moon * 280.0
	moon_l.light_energy = clampf(to_moon.y, 0.0, 1.0) * 0.3 * night
	moon_l.visible = moon_l.light_energy > 0.01
	moon_l.global_transform = Transform3D(Basis.looking_at(-to_moon, Vector3.UP), Vector3.ZERO)

# ---------- placas de cidade ----------
func city_name_at(x, z):
	for c in cities:
		if absf(c["x"] - x) < 1.0 and absf(c["z"] - z) < 1.0:
			return c["n"]
	return ""

func add_city_sign(nm, p, dir, rev):
	var n = Node3D.new()
	add_child(n)
	n.position = Vector3(p.x, ter_y(p.x, p.y), p.y)
	n.rotation.y = atan2(dir.x, dir.y) + (PI if rev else 0.0)
	for sx in [-4.0, 4.0]:
		box(n, Vector3(0.25, 5.0, 0.25), 0x666666, Vector3(sx + 11.0, 2.5, 0))
	box(n, Vector3(10.0, 2.6, 0.2), 0x0b6b3a, Vector3(11.0, 5.6, 0))
	sign3(n, "BEM-VINDO A\n" + nm, Vector3(11.0, 5.6, 0.15), 0.0, 0.7, false, Color(1, 1, 1))
	hwy_nodes.append(n)

# ---------- rádio ----------
func radio_sample():
	var st = int(cfg["radio"])
	if st == 0:
		return 0.0
	rad_n += 1.0 / MIX
	var bpm = 84.0 if st == 1 else 124.0
	var stp = rad_n * bpm / 30.0
	var si = int(stp)
	var tt = (stp - si) * 30.0 / bpm
	var out = 0.0
	if st == 1:
		var chords = [[57, 60, 64, 67], [53, 57, 60, 64], [48, 52, 55, 59], [55, 59, 62, 66]]
		var ch = chords[(si >> 3) % 4]
		for nt in ch:
			out += sin(TAU * 440.0 * pow(2.0, (nt - 69) / 12.0) * rad_n) * 0.035
		var an = ch[si % 4]
		out += sin(TAU * 880.0 * pow(2.0, (an - 69) / 12.0) * rad_n) * 0.07 * exp(-tt * 6.0)
		if si % 8 == 0 or si % 8 == 5:
			out += sin(TAU * 52.0 * tt) * exp(-tt * 14.0) * 0.22
		if si % 2 == 1:
			out += randf_range(-1.0, 1.0) * exp(-tt * 70.0) * 0.05
	else:
		var bass = [45, 45, 48, 43][(si >> 3) % 4]
		var bf = 440.0 * pow(2.0, (bass - 69) / 12.0)
		var sq = 1.0 if sin(TAU * bf * rad_n) > 0.0 else -1.0
		out += sq * 0.06 * (0.5 + 0.5 * exp(-tt * 5.0))
		if si % 4 == 0:
			out += sin(TAU * 60.0 * tt) * exp(-tt * 16.0) * 0.3
		if si % 8 == 4:
			out += randf_range(-1.0, 1.0) * exp(-tt * 22.0) * 0.14
		if si % 2 == 1:
			out += randf_range(-1.0, 1.0) * exp(-tt * 80.0) * 0.04
		var stab = [0, 3, 7, 10][(si >> 1) % 4]
		var sf = bf * 2.0 * pow(2.0, stab / 12.0)
		out += (1.0 if sin(TAU * sf * rad_n) > 0.0 else -1.0) * 0.025 * exp(-tt * 9.0)
	return out * 0.8

# ---------- estilo Euro Truck: ajudantes ----------
func ets():
	return touch and int(cfg["ui"]) == 1

func cte():
	var c = int(cfg["ctl"])
	return 1 if (ets() and c == 0) else c

func gear_txt():
	if ets() and sel_g == 1:
		return "N"
	if speed < -0.3 or (ets() and sel_g == 2):
		return "R"
	return str(gear)

func sig_arrows():
	var a = []
	if hazard:
		a = [1.0, -1.0]
	elif sig_dir != 0.0:
		a = [sig_dir]
	return a

func set_sel(v):
	sel_g = v

func layout_ui():
	var vs = get_viewport().get_visible_rect().size
	if ets():
		mini.anchor_left = 0.0
		mini.anchor_right = 0.0
		mini.offset_left = 14.0
		mini.offset_right = 194.0
		hud.position = Vector2(14, 206)
	else:
		mini.anchor_left = 1.0
		mini.anchor_right = 1.0
		mini.offset_left = -194.0
		mini.offset_right = -14.0
		hud.position = Vector2(14, 10)
	hud_r.position = Vector2(vs.x - 14.0 - 300.0, 10.0)

# ---------- HUD de viagem no celular (estilo Euro Truck) ----------
func build_touch_ets():
	var vs = get_viewport().get_visible_rect().size
	var sc = clampf(float(cfg["bscale"]), 0.6, 1.6)
	te_btn = null
	gear_btns = []
	lr_btns = []
	tb_list = []
	sel_btns = []
	var m = 14.0
	var pw = vs.y * 0.17 * sc
	var thh = vs.y * 0.30 * sc
	var bhh = vs.y * 0.21 * sc
	var r = vs.y * 0.042 * sc
	var d2 = r * 2.0
	var gp = 8.0
	var defs = []
	defs.append(["ACELERADOR", "acc", vs.x - m - pw / 2.0, vs.y - m - thh / 2.0, pw, thh, "pedal"])
	defs.append(["FREIO", "brk", vs.x - m - pw * 1.5 - 12.0, vs.y - m - bhh / 2.0, pw, bhh, "pedal"])
	var y1 = vs.y - m - thh - 12.0 - r
	var y2 = y1 - d2 - gp
	var x0 = vs.x - m - r
	defs.append(["▶", "sigr", x0, y1, d2, d2, "round"])
	defs.append(["!", "hazard", x0 - (d2 + gp), y1, d2, d2, "round"])
	defs.append(["◀", "sigl", x0 - (d2 + gp) * 2.0, y1, d2, d2, "round"])
	defs.append(["LUZ", "lamp", x0 - (d2 + gp) * 3.0, y1, d2, d2, "round"])
	defs.append(["P", "hand", x0, y2, d2, d2, "round"])
	defs.append(["CC", "cruise", x0 - (d2 + gp), y2, d2, d2, "round"])
	var cx = vs.x / 2.0
	var ty = 8.0 + r
	var lx = cx - 125.0 - 10.0 - r
	var rx = cx + 125.0 + 10.0 + r
	defs.append(["M-", "gdn", lx, ty, d2, d2, "round"])
	defs.append(["M+", "gup", lx - (d2 + gp), ty, d2, d2, "round"])
	defs.append(["CÂM", "cam", rx, ty, d2, d2, "round"])
	defs.append(["BUZ", "horn", rx + (d2 + gp), ty, d2, d2, "round"])
	defs.append(["MAPA", "map", rx + (d2 + gp) * 2.0, ty, d2, d2, "round"])
	defs.append(["RÁD", "radio", rx + (d2 + gp) * 3.0, ty, d2, d2, "round"])
	defs.append(["ENTRAR", "enter", cx, vs.y - 110.0, vs.y * 0.3 * sc, vs.y * 0.085 * sc, "pill"])
	var bp0 = cfg["bpos"]
	for d in defs:
		var tb = TouchScreenButton.new()
		tb.action = d[1]
		var off = bp0.get(d[1], [0.0, 0.0])
		tb.position = Vector2(d[2] + off[0], d[3] + off[1])
		var rs = RectangleShape2D.new()
		rs.size = Vector2(d[4], d[5])
		tb.shape = rs
		tb.passby_press = true
		var sbb = StyleBoxFlat.new()
		sbb.bg_color = Color(0.05, 0.1, 0.15, 0.55)
		var mn = minf(d[4], d[5])
		sbb.set_corner_radius_all(int(mn * 0.5) if d[6] == "round" else int(mn * 0.18))
		sbb.set_border_width_all(2)
		sbb.border_color = Color(0.9, 0.95, 1.0, 0.55)
		var pn = Panel.new()
		pn.add_theme_stylebox_override("panel", sbb)
		pn.size = Vector2(d[4], d[5])
		pn.position = -pn.size / 2.0
		pn.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var lb = Label.new()
		lb.text = d[0]
		var fs = int(d[4] * 0.13) if d[6] == "pedal" else (int(mn * 0.36) if d[0].length() <= 2 else int(mn * 0.26))
		if d[6] == "pill":
			fs = int(d[5] * 0.42)
		lb.add_theme_font_size_override("font_size", fs)
		lb.size = pn.size
		lb.position = pn.position
		lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lb.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tb.add_child(pn)
		tb.add_child(lb)
		tb.pressed.connect(func(): sbb.bg_color = Color(0.95, 0.7, 0.0, 0.7))
		tb.released.connect(func(): sbb.bg_color = Color(0.05, 0.1, 0.15, 0.55))
		touch_ui.add_child(tb)
		tb_list.append([tb, d[1], Vector2(d[2], d[3]), Vector2(d[4], d[5])])
		if d[1] == "enter":
			te_btn = tb
		elif d[1] == "gup" or d[1] == "gdn":
			gear_btns.append(tb)
	var sx = vs.x - m - pw * 2.0 - 12.0 - 10.0 - r
	for i in 3:
		var sb2 = Button.new()
		sb2.text = ["R", "N", "D"][i]
		sb2.custom_minimum_size = Vector2(d2, d2)
		sb2.size = Vector2(d2, d2)
		sb2.position = Vector2(sx - r, vs.y - m - r - (2 - i) * (d2 + gp) - r)
		sb2.add_theme_font_size_override("font_size", int(r * 0.9))
		var gv = [2, 1, 0][i]
		sb2.pressed.connect(func(): set_sel(gv))
		touch_ui.add_child(sb2)
		sel_btns.append(sb2)
	wheel_ctl = Control.new()
	var wr = vs.y * 0.17 * sc
	wheel_ctl.size = Vector2(wr * 2.0, wr * 2.0)
	wheel_ctl.position = Vector2(m, vs.y - wr * 2.0 - m)
	wheel_ctl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wheel_ctl.draw.connect(draw_wheel)
	touch_ui.add_child(wheel_ctl)

func draw_hud_r():
	var f = ThemeDB.fallback_font
	var mph = int(cfg["mph"]) == 1
	var uk = 0.621371 if mph else 1.0
	var kmh = absf(speed) * 3.6 * uk
	hud_r.draw_circle(Vector2(30, 40), 26.0, Color(0.85, 0.1, 0.1))
	hud_r.draw_circle(Vector2(30, 40), 20.0, Color.WHITE)
	hud_r.draw_string(f, Vector2(4, 48), "%d" % int(limit_kmh(pos.x, pos.z) * uk), HORIZONTAL_ALIGNMENT_CENTER, 52, 22, Color.BLACK)
	if cruise > 0.0:
		hud_r.draw_string(f, Vector2(0, 86), "CC %d" % int(cruise * 3.6 * uk), HORIZONTAL_ALIGNMENT_CENTER, 60, 15, Color(0.2, 1.0, 0.4))
	hud_r.draw_style_box(hr_sb, Rect2(64, 0, 236, 112))
	hud_r.draw_string(f, Vector2(74, 22), "mph" if mph else "km/h", HORIZONTAL_ALIGNMENT_LEFT, 80, 14, Color(0.7, 0.75, 0.8))
	hud_r.draw_string(f, Vector2(74, 66), "%03d" % int(kmh), HORIZONTAL_ALIGNMENT_LEFT, 150, 58, Color(0.88, 0.9, 0.92))
	hud_r.draw_string(f, Vector2(226, 66), gear_txt(), HORIZONTAL_ALIGNMENT_CENTER, 66, 62, Color.WHITE)
	hud_r.draw_rect(Rect2(74, 76, 30, 12), Color(0.8, 0.85, 0.9), true)
	hud_r.draw_rect(Rect2(104, 80, 11, 8), Color(0.8, 0.85, 0.9), true)
	hud_r.draw_circle(Vector2(82, 92), 3.5, Color(0.8, 0.85, 0.9))
	hud_r.draw_circle(Vector2(110, 92), 3.5, Color(0.8, 0.85, 0.9))
	var hh = int(tod)
	var mm = int((tod - hh) * 60.0)
	hud_r.draw_string(f, Vector2(132, 92), "%02d:%02d" % [hh, mm], HORIZONTAL_ALIGNMENT_LEFT, 100, 20, Color(1.0, 0.75, 0.2))
	var nseg = int(round(fuel * 10.0))
	for i in 10:
		hud_r.draw_rect(Rect2(74 + i * 15.0, 99, 12, 7), Color(0.2, 0.85, 0.3) if i < nseg else Color(0.15, 0.2, 0.18), true)
	if sig_t > 0.3 and sig_ph < 0.25:
		for sd2 in sig_arrows():
			var ax = 214.0 if sd2 > 0.0 else 304.0 - 12.0
			var dr = -1.0 if sd2 > 0.0 else 1.0
			hud_r.draw_colored_polygon(PackedVector2Array([Vector2(ax + dr * 10.0, 14.0), Vector2(ax - dr * 2.0, 6.0), Vector2(ax - dr * 2.0, 22.0)]), Color(0.2, 1.0, 0.3))

# ---------- ícones desenhados por código ----------
func rin(u, v, a, b, c, d):
	return u >= a and u <= c and v >= b and v <= d

func cin(u, v, cx, cy, r):
	return (u - cx) * (u - cx) + (v - cy) * (v - cy) <= r * r

func icon_tex(kind):
	if icon_cache.has(kind):
		return icon_cache[kind]
	var im = Image.create(48, 48, false, Image.FORMAT_RGBA8)
	for y in 48:
		for x in 48:
			im.set_pixel(x, y, ic_px(kind, (x + 0.5) / 24.0 - 1.0, (y + 0.5) / 24.0 - 1.0))
	var t = ImageTexture.create_from_image(im)
	icon_cache[kind] = t
	return t

func ic_px(kind, u, v):
	var rr = sqrt(u * u + v * v)
	var ang = atan2(v, u)
	match kind:
		"truck":
			if cin(u, v, -0.5, 0.5, 0.19) or cin(u, v, 0.45, 0.5, 0.19):
				return Color(0.6, 0.65, 0.72)
			if rin(u, v, 0.15, -0.25, 0.8, 0.45) or rin(u, v, -0.85, -0.45, 0.05, 0.45):
				return Color(0.4, 0.7, 1.0)
		"trailer":
			if cin(u, v, -0.5, 0.5, 0.17) or cin(u, v, -0.05, 0.5, 0.17):
				return Color(0.6, 0.65, 0.72)
			if rin(u, v, -0.9, -0.4, 0.6, 0.35) or rin(u, v, 0.6, 0.2, 0.92, 0.3):
				return Color(0.45, 0.75, 1.0)
		"star":
			var a2 = fposmod(ang + PI / 2.0, TAU / 5.0)
			var rb = 0.92 + (0.4 - 0.92) * (1.0 - absf(a2 - PI / 5.0) / (PI / 5.0))
			if rr <= rb:
				return Color(1.0, 0.8, 0.2)
		"gear":
			var edge = 0.62 + (0.16 if cos(8.0 * ang) > 0.0 else 0.0)
			if rr < edge and rr > 0.27:
				return Color(0.7, 0.78, 0.85)
		"arrow":
			if (v >= -0.85 and v <= -0.1 and absf(u) <= (v + 0.85) * 0.75) or rin(u, v, -0.22, -0.1, 0.22, 0.8):
				return Color(0.4, 0.9, 0.4)
		"plus":
			if (rr >= 0.72 and rr <= 0.88) or rin(u, v, -0.12, -0.5, 0.12, 0.5) or rin(u, v, -0.5, -0.12, 0.5, 0.12):
				return Color(0.4, 0.9, 0.5)
		"cross":
			if rin(u, v, -0.22, -0.8, 0.22, 0.8) or rin(u, v, -0.8, -0.22, 0.8, 0.22):
				return Color(1.0, 0.35, 0.3)
		"wheel":
			if (rr >= 0.62 and rr <= 0.86) or rr < 0.2 or rin(u, v, -0.62, -0.09, 0.62, 0.09) or rin(u, v, -0.09, 0.0, 0.09, 0.65):
				return Color(0.9, 0.9, 0.95)
		"pin":
			if (cin(u, v, 0.0, -0.3, 0.5) and not cin(u, v, 0.0, -0.3, 0.2)) or (v >= 0.1 and v <= 0.9 and absf(u) <= (0.9 - v) * 0.62):
				return Color(1.0, 0.4, 0.3)
		"list":
			if rin(u, v, -0.7, -0.7, 0.7, -0.45) or rin(u, v, -0.7, -0.2, 0.7, 0.05) or rin(u, v, -0.7, 0.3, 0.7, 0.55):
				return Color(0.95, 0.8, 0.4)
		"radio":
			if rin(u, v, 0.3, -0.85, 0.38, -0.2):
				return Color(0.8, 0.85, 0.9)
			if cin(u, v, 0.45, 0.25, 0.22):
				return Color(0, 0, 0, 0)
			if rin(u, v, -0.7, 0.0, 0.05, 0.6) and fposmod(u * 8.0, 1.0) < 0.5:
				return Color(0, 0, 0, 0)
			if rin(u, v, -0.85, -0.2, 0.85, 0.7):
				return Color(0.7, 0.8, 0.9)
		"save":
			if rin(u, v, -0.35, -0.75, 0.3, -0.3):
				return Color(0, 0, 0, 0)
			if rin(u, v, -0.45, 0.05, 0.45, 0.75):
				return Color(0.95, 0.95, 1.0)
			if rin(u, v, -0.75, -0.75, 0.75, 0.75):
				return Color(0.5, 0.7, 1.0)
		"exit":
			if absf(absf(u) - absf(v)) < 0.15 and absf(u) < 0.8 and absf(v) < 0.8:
				return Color(1.0, 0.4, 0.35)
		"person":
			if cin(u, v, 0.0, -0.4, 0.3) or (cin(u, v, 0.0, 0.8, 0.72) and v < 0.85 and v > 0.05):
				return Color(0.8, 0.85, 0.95)
	return Color(0, 0, 0, 0)

# ---------- lobby estilo Euro Truck ----------
func panel_sb():
	var sb = StyleBoxFlat.new()
	sb.bg_color = Color(0.04, 0.07, 0.1, 0.9)
	sb.set_corner_radius_all(8)
	sb.set_border_width_all(1)
	sb.border_color = Color(0.3, 0.4, 0.5, 0.8)
	sb.set_content_margin_all(10.0)
	return sb

func icon_tile(par, kind, label, cb):
	var w = 92.0
	var h = 98.0
	var b = Button.new()
	b.custom_minimum_size = Vector2(w, h)
	b.pressed.connect(cb)
	par.add_child(b)
	var ir = TextureRect.new()
	ir.texture = icon_tex(kind)
	ir.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ir.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ir.size = Vector2(52, 52)
	ir.position = Vector2((w - 52.0) / 2.0, 8.0)
	ir.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(ir)
	var lb = Label.new()
	lb.text = label
	lb.add_theme_font_size_override("font_size", 14)
	lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lb.size = Vector2(w - 6.0, h - 64.0)
	lb.position = Vector2(3.0, 62.0)
	lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(lb)
	return b

func icon_chip(par, kind, text, cb):
	var b = Button.new()
	b.custom_minimum_size = Vector2(380, 46)
	b.pressed.connect(cb)
	par.add_child(b)
	var ir = TextureRect.new()
	ir.texture = icon_tex(kind)
	ir.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ir.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ir.size = Vector2(32, 32)
	ir.position = Vector2(8, 7)
	ir.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(ir)
	var lb = Label.new()
	lb.text = text
	lb.add_theme_font_size_override("font_size", 16)
	lb.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lb.clip_text = true
	lb.size = Vector2(326, 46)
	lb.position = Vector2(48, 0)
	lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(lb)
	return b

func hm_label(par, size):
	var l = Label.new()
	l.add_theme_font_size_override("font_size", size)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(380, 0)
	par.add_child(l)
	return l

func build_home(root):
	home_ui = Control.new()
	home_ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(home_ui)
	home_ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hm_left = VBoxContainer.new()
	hm_left.custom_minimum_size = Vector2(390, 0)
	home_ui.add_child(hm_left)
	var cp = PanelContainer.new()
	cp.add_theme_stylebox_override("panel", panel_sb())
	hm_left.add_child(cp)
	hm_clock = Label.new()
	hm_clock.add_theme_font_size_override("font_size", 18)
	cp.add_child(hm_clock)
	hm_chips = VBoxContainer.new()
	hm_left.add_child(hm_chips)
	hm_right = VBoxContainer.new()
	hm_right.custom_minimum_size = Vector2(410, 0)
	home_ui.add_child(hm_right)
	var p1 = PanelContainer.new()
	p1.add_theme_stylebox_override("panel", panel_sb())
	hm_right.add_child(p1)
	var v1 = VBoxContainer.new()
	p1.add_child(v1)
	hm_name = hm_label(v1, 24)
	hm_lvl = hm_label(v1, 16)
	var g1 = GridContainer.new()
	g1.columns = 4
	v1.add_child(g1)
	icon_tile(g1, "list", "Carreira", func(): lobby("stats"))
	icon_tile(g1, "star", "Habilidades", func(): lobby("skills"))
	icon_tile(g1, "plus", "Concessionária", func(): lobby("shop"))
	icon_tile(g1, "trailer", "Carretas", func(): lobby("trailers"))
	icon_tile(g1, "arrow", "Melhorias", func(): lobby("garage"))
	icon_tile(g1, "cross", "Diagnóstico", func(): lobby("diag"))
	icon_tile(g1, "gear", "Ajustes", func(): lobby("cfg"))
	icon_tile(g1, "person", "Perfis", func(): lobby("profiles"))
	var p2 = PanelContainer.new()
	p2.add_theme_stylebox_override("panel", panel_sb())
	hm_right.add_child(p2)
	var v2 = VBoxContainer.new()
	p2.add_child(v2)
	hm_money = hm_label(v2, 22)
	hm_fleet = hm_label(v2, 16)
	hm_stats = hm_label(v2, 16)
	var g2 = GridContainer.new()
	g2.columns = 4
	v2.add_child(g2)
	icon_tile(g2, "truck", "Garagem", func(): lobby("garage"))
	icon_tile(g2, "person", "Motoristas", func(): lobby("drivers"))
	icon_tile(g2, "star", "Conquistas", func(): open_ach())
	var bp = PanelContainer.new()
	bp.add_theme_stylebox_override("panel", panel_sb())
	bp.custom_minimum_size = Vector2(640, 0)
	home_ui.add_child(bp)
	hm_bar = bp
	var hb = HBoxContainer.new()
	hb.alignment = BoxContainer.ALIGNMENT_CENTER
	bp.add_child(hb)
	icon_tile(hb, "list", "Fretes", open_jobs)
	icon_tile(hb, "pin", "Mapa", open_map_home)
	icon_tile(hb, "radio", "Rádio", cycle_radio)
	icon_tile(hb, "save", "Salvar", save_note)
	icon_tile(hb, "gear", "Opções", func(): lobby("cfg"))
	icon_tile(hb, "exit", "Sair", func(): get_tree().quit())
	hm_drive = Button.new()
	hm_drive.custom_minimum_size = Vector2(132, 132)
	hm_drive.size = Vector2(132, 132)
	for stn in ["normal", "hover", "pressed"]:
		var sbd = StyleBoxFlat.new()
		sbd.bg_color = Color(0.05, 0.12, 0.08, 0.95) if stn != "pressed" else Color(0.95, 0.7, 0.0)
		sbd.set_corner_radius_all(66)
		sbd.set_border_width_all(5)
		sbd.border_color = Color(0.3, 0.9, 0.4)
		hm_drive.add_theme_stylebox_override(stn, sbd)
	hm_drive.pressed.connect(start_game)
	home_ui.add_child(hm_drive)
	var dr = TextureRect.new()
	dr.texture = icon_tex("wheel")
	dr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	dr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	dr.size = Vector2(60, 60)
	dr.position = Vector2(36, 18)
	dr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hm_drive.add_child(dr)
	hm_drive_lbl = Label.new()
	hm_drive_lbl.add_theme_font_size_override("font_size", 20)
	hm_drive_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hm_drive_lbl.size = Vector2(132, 30)
	hm_drive_lbl.position = Vector2(0, 86)
	hm_drive_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hm_drive.add_child(hm_drive_lbl)
	home_ui.visible = false

func place_home():
	var vs = get_viewport().get_visible_rect().size
	hm_left.position = Vector2(14, 14)
	hm_right.position = Vector2(vs.x - 424.0, 14)
	hm_bar.position = Vector2((vs.x - 640.0) / 2.0, vs.y - 130.0)
	hm_drive.position = Vector2(20, vs.y - 152.0)

func truck_name():
	for c in CAT:
		if c[0] == cur:
			return c[1]
	return cur

func refresh_home():
	var hh = int(tod)
	var mm = int((tod - hh) * 60.0)
	hm_clock.text = "Hora do jogo: %02d:%02d  ·  Perfil %d" % [hh, mm, slot]
	for c in hm_chips.get_children():
		c.queue_free()
	var n = 0
	if skill_pts() > 0:
		icon_chip(hm_chips, "star", "Pontos de habilidade disponíveis!", func(): lobby("skills"))
		n += 1
	if dmg > 0.5:
		icon_chip(hm_chips, "cross", "Caminhão com %d%% de dano: faça o conserto" % int(dmg), func(): lobby("diag"))
		n += 1
	if contract != null:
		icon_chip(hm_chips, "list", "Frete ativo: %s → %s" % [contract["cargo"], contract["dest"]["n"]], start_game)
		n += 1
	if fatigue > 0.5:
		icon_chip(hm_chips, "person", "Motorista cansado: descanse em um posto", start_game)
		n += 1
	if fuel < 0.3:
		icon_chip(hm_chips, "gear", "Combustível em %d%%" % int(fuel * 100.0), start_game)
		n += 1
	if n == 0:
		icon_chip(hm_chips, "wheel", "Tudo certo! Pronto para a estrada.", start_game)
	hm_name.text = "%s" % truck_name()
	hm_lvl.text = "Nível %d (%d XP) · Reputação: %s (%d)" % [level(), int(xp), rep_name(), int(rep)]
	hm_money.text = "Seu dinheiro: R$ %s" % fmt(money)
	hm_fleet.text = "Caminhões: %d · Carretas: %d · Motoristas: %d" % [own.size(), own_tr.size(), drivers.size()]
	hm_stats.text = "Entregas: %d · %.0f km rodados · Total ganho: R$ %s" % [int(stats["deliv"]), stats["km"], fmt(stats["earned"])]
	hm_drive_lbl.text = "CONTINUAR" if lobby_in else "DIRIGIR"

func open_ach():
	stats_tab = 3
	lobby("stats")

func open_jobs():
	if near_obj != null and near_obj["t"] == "carga":
		open_obj(near_obj)
		return
	gen_offers({"n": "Suape", "c": "Brasil", "x": 0.0, "z": 140.0})
	lobby("cargo")

func open_map_home():
	start_game()
	toggle_map()

func cycle_radio():
	cfg["radio"] = (int(cfg["radio"]) + 1) % 3
	note(["Rádio desligado", "Rádio: Lo-fi Estrada", "Rádio: Rock Pesado"][int(cfg["radio"])])
	save_game()

func save_note():
	save_game()
	note("Jogo salvo.")
