extends Node
## Graba el video de la beta siguiendo el guion del portafolio (sección 8), con el juego real.
## Uso (con ventana, no headless). Godot escribe cada cuadro con su modo Movie Maker:
##   Godot_v4.7.2-stable_win64_console.exe --path . --resolution 1280x720 --fixed-fps 30
##       --write-movie build/video/hora_dorada_beta.avi -- --video
## Después: python herramientas/armar_video.py  (convierte el AVI a MP4 y guarda los minutos de cada parte).
## Usa una partida aparte (no toca la del jugador).

const DURACION_CARTEL := 5.5

var capa: CanvasLayer
var barra: PanelContainer
var subtitulo: Label
var cartel: ColorRect
var cartel_titulo: Label
var cartel_texto: Label
var nivel_pilotado: Node = null
var piloto: Piloto = null
var marcas: Array = []           # [segundo del video, parte del guion]
var subtitulos: Array = []       # [segundo del video, texto] (para el narrador y el archivo .srt)
var _cuadros := 0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	process_physics_priority = -100
	_crear_capa()
	await _esperar(0.5)

	# 0:00 · Presentación
	_marca("Presentación del equipo y del caso práctico")
	await _cartel("HORA DORADA", "Videojuego en versión final 1.0.0 · Godot 4.7\n\nCaso práctico del portafolio de evidencias\n\n"
		+ "Joel Armando Ibarra Rubalcava\nJorge Humberto Martínez Delgado", 6.5)

	# Menú principal
	_marca("Menú principal")
	_decir("Menú principal. Si nadie toca nada en 25 segundos, empieza la DEMO.")
	await _esperar(4.5)

	# Modo DEMO (animatronic)
	_marca("Modo DEMO (animatronic)")
	Juego.iniciar_demo()
	await _esperar(0.4)
	_decir("Modo DEMO: el piloto automático calcula dónde pararse para que su sombra abra cada flor, y llega con A*.")
	await _esperar(7.0)
	Engine.time_scale = 2.0
	await _hasta(func(): return _nivel().estado == "ganado", 70.0)
	Engine.time_scale = 1.0
	_decir("La DEMO termina sola y regresa al menú. En el video se aceleró al doble.")
	await _esperar(3.5)

	# Nivel 1 jugado: acciones, eventos y puntaje
	_marca("Nivel 1: acciones, eventos y puntaje")
	Juego.demo = false
	Juego.nueva_partida()
	Juego.jugar_nivel(0)
	await _esperar(0.4)
	_decir("Nivel 1. Al empezar, el narrador da la pista del nivel.")
	await _hasta(func(): return _nivel().estado == "jugando", 8.0)
	_decir("Acción: Q y E mueven el sol y gastan arena al triple. La sombra de Gno cambia de rumbo y de largo.")
	Input.action_press("sol_adelante")
	await _esperar(2.5)
	Input.action_release("sol_adelante")
	Input.action_press("sol_atras")
	await _esperar(2.5)
	Input.action_release("sol_atras")
	_decir("Evento y puntaje: cada flor que toca la sombra se abre y suma puntos. Con todas abiertas, se activa el reloj de sol.")
	_pilotar(_nivel())
	await _esperar(6.0)
	Engine.time_scale = 2.0
	await _hasta(func(): return _nivel().estado != "jugando", 80.0)
	Engine.time_scale = 1.0
	_pilotar(null)
	_marca("Victoria: puntaje y estrellas")
	_decir("Victoria: desglose del puntaje por flores, corazones, arena, tiempo y reto, con estrellas y monedas de sol.")
	await _esperar(7.0)

	# Nivel 6: comportamientos y colisiones
	_marca("Nivel 6: comportamientos y colisiones")
	Juego.jugar_nivel(5)
	await _esperar(0.4)
	var n := _nivel()
	n._empezar()
	_decir("Nivel 6. La serpiente deambula, te persigue con A* y huye de la sombra. La lagartija vigila y embiste.")
	n.efectos["escudo"] = 7.5     # que no lo golpeen antes de tiempo (el escudo se ve en el HUD)
	_pilotar(n)
	await _esperar(7.5)
	_pilotar(null)
	n.efectos["escudo"] = 0.0
	_decir("Colisión: si un enemigo choca con Gno, pierde un corazón y parpadea un momento.")
	await _forzar_golpe(n)
	await _esperar(3.5)
	n.efectos["escudo"] = 30.0
	_decir("Acción: Z y X giran la cámara noventa grados. El sol sigue a la cámara y la sombra cambia de rumbo.")
	n.girar(1)
	await _esperar(3.0)
	n.girar(1)
	await _esperar(3.0)
	_decir("En pausa, el juego se detiene y se puede volver al menú.")
	n.pausar(true)
	await _esperar(3.0)
	n.pausar(false)

	# Oportunidades (vidas)
	_marca("Oportunidades (vidas)")
	Juego.jugar_nivel(2)
	await _esperar(0.4)
	n = _nivel()
	n._empezar()
	n.arena = 4.0
	_decir("La arena del reloj es el tiempo. Si llega a cero se pierde el nivel y cuesta una oportunidad.")
	await _hasta(func(): return _nivel().estado == "perdido", 10.0)
	await _esperar(4.5)
	Juego.partida["intentos"] = 1
	Juego.jugar_nivel(2)
	await _esperar(0.4)
	n = _nivel()
	n._empezar()
	n.arena = 1.5
	_decir("Al perder la última oportunidad termina la partida y se muestra el puntaje final.")
	await _hasta(func(): return _nivel().estado == "perdido", 8.0)
	await _esperar(5.0)

	# Mercado del reloj: transacciones
	_marca("Mercado del reloj: transacciones")
	Juego.nueva_partida()
	Juego.depositar(150, "Monedas de sol del nivel 1")
	Juego.volver_a = "menu"
	Juego.ir_a("res://escenas/mercado.tscn")
	await _esperar(0.6)
	var m := get_tree().current_scene
	_decir("Transacciones: el Mercado del reloj valida el saldo, descuenta, entrega y registra cada compra con folio.")
	await _esperar(5.0)
	m._comprar("escudo_inicial")
	await _esperar(2.5)
	m._comprar("traje_sombrero")
	await _esperar(2.5)
	_decir("Si no alcanza el saldo, la compra se rechaza y no se toca nada. El historial guarda cada movimiento.")
	m._comprar("traje_espiritu")
	await _esperar(5.5)

	# Pruebas y cierre
	_marca("Pruebas automáticas y cierre")
	await _cartel("PRUEBAS", "88 pruebas automáticas (unitarias e integración): las 88 pasan\n"
		+ "Godot --headless --path . -- --pruebas\n\nEjecutable: HoraDorada.exe (Windows) · versión Web en el navegador\n"
		+ "Manual de usuario y reporte de pruebas en docs/", DURACION_CARTEL)
	await _cartel("CRÉDITOS", "Equipo (UTH · IDGS 8-2):\nJoel Armando Ibarra Rubalcava · Jorge Humberto Martínez Delgado\n\n"
		+ "Motor: Godot Engine 4.7.2 (MIT)\nArte, música y efectos: Ninja Adventure, de Pixel-boy y AAA (CC0)\n"
		+ "Sol y fondos: OpenGameArt (CC0) · Voces del juego: Piper\n\ngithub.com/joeljorex/hora-dorada-godot", DURACION_CARTEL)

	_guardar_marcas()
	Juego.demo = false
	Juego.borrar_datos()
	print("Video listo: ", _cuadros, " cuadros de física")
	get_tree().quit()


# ---------------- Piloto con teclas simuladas (el nivel se juega como jugador, no como DEMO) ----------------

func _physics_process(delta: float) -> void:
	_cuadros += 1
	var v := Vector2.ZERO
	if piloto != null and is_instance_valid(nivel_pilotado) and nivel_pilotado.estado == "jugando":
		v = nivel_pilotado.mapa_a_pantalla(piloto.decidir(delta))
	_teclas(v)


func _pilotar(n: Node) -> void:
	nivel_pilotado = n
	piloto = Piloto.new(n) if n != null else null
	if n == null:
		_teclas(Vector2.ZERO)


func _teclas(v: Vector2) -> void:
	for par in [["derecha", v.x], ["izquierda", -v.x], ["abajo", v.y], ["arriba", -v.y]]:
		if par[1] > 0.05:
			Input.action_press(par[0], clampf(par[1], 0.0, 1.0))
		else:
			Input.action_release(par[0])


## Acerca a Gno al enemigo más cercano hasta que choquen (el choque lo detecta la zona del enemigo).
func _forzar_golpe(n: Node) -> void:
	var antes: int = n.golpes
	for intento in 6:
		var cerca: Node3D = null
		for e in n.enemigos:
			if cerca == null or e.global_position.distance_to(n.gno.global_position) < cerca.global_position.distance_to(n.gno.global_position):
				cerca = e
		if cerca == null:
			return
		n.gno.global_position = cerca.global_position + Vector3(0.6, 0, 0)
		await _hasta(func(): return n.golpes > antes, 1.5)
		if n.golpes > antes:
			return


# ---------------- Textos en pantalla ----------------

func _crear_capa() -> void:
	capa = CanvasLayer.new()
	capa.layer = 100
	add_child(capa)
	barra = PanelContainer.new()
	var caja := StyleBoxFlat.new()
	caja.bg_color = Color(0.09, 0.05, 0.03, 0.97)
	caja.border_color = Tema.DORADO
	caja.border_width_top = 3
	caja.content_margin_left = 22
	caja.content_margin_right = 22
	caja.content_margin_top = 10
	caja.content_margin_bottom = 12
	barra.add_theme_stylebox_override("panel", caja)
	barra.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	barra.grow_vertical = Control.GROW_DIRECTION_BEGIN
	barra.visible = false
	capa.add_child(barra)
	subtitulo = Tema.etiqueta("", 24)
	subtitulo.add_theme_font_override("font", Tema.fuente())
	subtitulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subtitulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	barra.add_child(subtitulo)

	cartel = ColorRect.new()
	cartel.color = Color(0.09, 0.05, 0.03, 0.94)
	cartel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	cartel.visible = false
	capa.add_child(cartel)
	var v := VBoxContainer.new()
	v.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 28)
	cartel.add_child(v)
	cartel_titulo = Tema.etiqueta("", 64, Tema.DORADO)
	cartel_texto = Tema.etiqueta("", 28)
	for l in [cartel_titulo, cartel_texto]:
		l.add_theme_font_override("font", Tema.fuente())
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		v.add_child(l)


func _decir(texto: String) -> void:
	subtitulo.text = texto
	barra.visible = texto != ""
	subtitulos.append([_segundo(), texto])


func _cartel(titulo: String, texto: String, seg: float) -> void:
	barra.visible = false
	subtitulos.append([_segundo(), ""])
	cartel_titulo.text = titulo
	cartel_texto.text = texto
	cartel.visible = true
	cartel.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(cartel, "modulate:a", 1.0, 0.4)
	await _esperar(seg)
	tw = create_tween()
	tw.tween_property(cartel, "modulate:a", 0.0, 0.4)
	await _esperar(0.45)
	cartel.visible = false


## Segundo del video: con --fixed-fps cada cuadro dibujado es 1/30 s del video.
func _segundo() -> float:
	return Engine.get_frames_drawn() / 30.0


func _marca(texto: String) -> void:
	marcas.append([_segundo(), texto])


## Guarda los tiempos de cada parte y de cada subtítulo (build/video/marcas.json).
func _guardar_marcas() -> void:
	var carpeta := ProjectSettings.globalize_path("res://build/video/")
	DirAccess.make_dir_recursive_absolute(carpeta)
	var f := FileAccess.open(carpeta + "marcas.json", FileAccess.WRITE)
	f.store_string(JSON.stringify({"fin": _segundo(), "marcas": marcas, "subtitulos": subtitulos}, "	"))
	f.close()


# ---------------- Utilidades ----------------

func _nivel() -> Node:
	return get_tree().current_scene


func _esperar(seg: float) -> void:
	await get_tree().create_timer(seg, true, false, true).timeout


## Espera hasta que se cumpla la condición o pase el tiempo máximo (segundos del juego).
func _hasta(condicion: Callable, maximo: float) -> void:
	var t := 0.0
	while t < maximo:
		var escena := _nivel()
		if escena != null and escena.has_method("perder") and condicion.call():
			return
		await get_tree().process_frame
		t += get_process_delta_time()
