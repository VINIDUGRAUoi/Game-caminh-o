extends Node

var lb

func join_lines(arr):
	var s = ""
	for x in arr:
		s += x + "\n"
	return s

func try_src(t):
	var gs = GDScript.new()
	gs.source_code = t
	return gs.reload() == OK

func _ready():
	RenderingServer.set_default_clear_color(Color(0.04, 0.07, 0.1))
	var cl = CanvasLayer.new()
	add_child(cl)
	lb = Label.new()
	lb.position = Vector2(30, 30)
	lb.custom_minimum_size = Vector2(get_viewport().get_visible_rect().size.x - 60.0, 0)
	lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lb.add_theme_font_size_override("font_size", 24)
	cl.add_child(lb)
	lb.text = "Iniciando o jogo…"
	await get_tree().process_frame
	var sc = load("res://main.gd")
	if sc != null and sc.can_instantiate():
		add_child(sc.new())
		lb.text = "Jogo iniciado, carregando…"
		return
	lb.text = "ERRO no main.gd. Procurando a linha com problema…"
	await get_tree().process_frame
	var src = FileAccess.get_file_as_string("res://main.gd")
	if src == "" and sc != null:
		src = sc.source_code
	if src == "":
		lb.text = "ERRO no main.gd e não foi possível ler o texto do script. Envie uma captura desta tela."
		return
	diagnose(src)

func diagnose(src):
	var lines = src.split("\n")
	var header = []
	var funcs = []
	var cur = null
	for ln0 in lines:
		if ln0.begins_with("func "):
			cur = [ln0.get_slice("(", 0).substr(5), ln0, []]
			funcs.append(cur)
		elif cur == null:
			header.append(ln0)
		else:
			cur[2].append(ln0)
	var stubs = ""
	for ff in funcs:
		stubs += ff[1] + "\n\tpass\n"
	var hdr = join_lines(header)
	if not try_src(hdr + stubs):
		var acc = ""
		for k in header.size():
			acc += header[k] + "\n"
			if not try_src(acc):
				lb.text = "ERRO no começo do main.gd, nesta linha:\n" + header[k]
				return
		lb.text = "ERRO no começo do main.gd (variáveis, constantes ou nomes de funções)."
		return
	var bad = []
	for i in funcs.size():
		var t = hdr
		for j in funcs.size():
			if j == i:
				t += funcs[j][1] + "\n" + join_lines(funcs[j][2])
			else:
				t += funcs[j][1] + "\n\tpass\n"
		if not try_src(t):
			bad.append(i)
	if bad.is_empty():
		lb.text = "O erro não está em nenhuma função isolada. Envie uma captura desta tela."
		return
	var fe = funcs[bad[0]]
	var body = fe[2]
	var cuts = []
	for k in body.size():
		var ln = body[k]
		var sp = ln.strip_edges()
		if ln.begins_with("\t") and not ln.begins_with("\t\t") and sp != "" and not sp.begins_with("#") and not sp.begins_with("elif") and not sp.begins_with("else"):
			cuts.append(k)
	cuts.append(body.size())
	var found = -1
	for ci in range(1, cuts.size()):
		var pre = body.slice(0, cuts[ci])
		var t2 = hdr
		for j in funcs.size():
			if j == bad[0]:
				t2 += fe[1] + "\n" + join_lines(pre) + "\tpass\n"
			else:
				t2 += funcs[j][1] + "\n\tpass\n"
		if not try_src(t2):
			found = ci
			break
	var msg = "ERRO na função: " + fe[0] + "\n"
	if bad.size() > 1:
		msg += "Outras funções com erro: "
		for q in range(1, mini(bad.size(), 8)):
			msg += funcs[bad[q]][0] + "  "
		msg += "\n"
	if found > 0:
		msg += "\nTrecho:\n"
		var a = cuts[found - 1]
		var b = mini(cuts[found], a + 14)
		for k in range(a, b):
			msg += body[k] + "\n"
	lb.text = msg
