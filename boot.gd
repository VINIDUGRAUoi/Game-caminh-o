extends Node

func _ready():
	RenderingServer.set_default_clear_color(Color(0.04, 0.07, 0.1))
	var cl = CanvasLayer.new()
	add_child(cl)
	var lb = Label.new()
	lb.position = Vector2(30, 30)
	lb.add_theme_font_size_override("font_size", 30)
	lb.text = "Iniciando o jogo…"
	cl.add_child(lb)
	await get_tree().process_frame
	var sc = load("res://main.gd")
	if sc == null or not sc.can_instantiate():
		lb.text = "ERRO: o arquivo main.gd do jogo tem um erro e não pôde ser carregado.\nTire uma captura desta tela e envie para o Claude."
		return
	var g = sc.new()
	add_child(g)
	lb.text = "Jogo iniciado, carregando…"
