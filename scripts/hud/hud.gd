extends Control

const PALANCA = preload("uid://cqtlcelqkopnr")
const INGREDIENTE = preload("uid://dq6w7djbu20mg")


@onready var palanca_0: TouchScreenButton = %Palanca0
@onready var palanca_1: TouchScreenButton = %Palanca1
@onready var palanca_2: TouchScreenButton = %Palanca2
@onready var palanca_3: TouchScreenButton = %Palanca3
@onready var ingrediente_0: TouchScreenButton = %Ingrediente0
@onready var ingrediente_1: TouchScreenButton = %Ingrediente1
@onready var ingrediente_2: TouchScreenButton = %Ingrediente2
@onready var ingrediente_3: TouchScreenButton = %Ingrediente3

@onready var boton_empieza_pocion: TextureButton = %botonEmpiezaPocion

# PUNTAJE Y VIDAS
@onready var vida_1: TextureRect = %vida1
@onready var vida_2: TextureRect = %vida2
@onready var vida_3: TextureRect = %vida3
@onready var puntaje: Label = %Puntaje

@onready var contenedor_dispenser = $ContenedorDispenser
var dispenser_scene = preload("res://scenes/elementos/boquilla.tscn")
var pocion_scene = preload("res://scenes/elementos/pocion.tscn")

func _ready() -> void:
	
	# Señales palancas: dispenser(tipo, activa)
	palanca_0.pressed.connect(_on_palanca_pressed.bind(0))
	palanca_0.released.connect(_on_palanca_released.bind(0))
	palanca_1.pressed.connect(_on_palanca_pressed.bind(1))
	palanca_1.released.connect(_on_palanca_released.bind(1))
	palanca_2.pressed.connect(_on_palanca_pressed.bind(2))
	palanca_2.released.connect(_on_palanca_released.bind(2))
	palanca_3.pressed.connect(_on_palanca_pressed.bind(3))
	palanca_3.released.connect(_on_palanca_released.bind(3))

	# Señales ingredientes: agarraTopping(tipo, en_mano)
	ingrediente_0.pressed.connect(_on_ingrediente_pressed.bind(0))
	ingrediente_0.released.connect(_on_ingrediente_released.bind(0))
	ingrediente_1.pressed.connect(_on_ingrediente_pressed.bind(1))
	ingrediente_1.released.connect(_on_ingrediente_released.bind(1))
	ingrediente_2.pressed.connect(_on_ingrediente_pressed.bind(2))
	ingrediente_2.released.connect(_on_ingrediente_released.bind(2))
	ingrediente_3.pressed.connect(_on_ingrediente_pressed.bind(3))
	ingrediente_3.released.connect(_on_ingrediente_released.bind(3))
	
	areas_palancas()
	GlobalSignal.connect("eliminarIngredientes",eliminarIngredientes)
	# sistema e vida y puntaje
	GlobalSignal.connect("tintesCorrectos",sumar_puntos)
	GlobalSignal.connect("ingredientePerfectos",sumar_extra_puntos)
	GlobalSignal.connect("tintesCorrectosIngredientesNo",sumar_puntos)
	GlobalSignal.connect("mezclaIncorrecta",restar_vida)
	
	actualizar_vida_puntaje()
	
	#GlobalSignal.emit_signal("iniciar_pocion")
	crear_pocion()
	registrar_boquillas_desde_barriles()
	
func registrar_boquillas_desde_barriles() -> void:
	await get_tree().process_frame

	if not contenedor_dispenser:
		return

	var posiciones: Array[Vector2] = []
	var barriles := contenedor_dispenser.get_children()

	for i in range(barriles.size()):
		var boquilla := _buscar_boquilla(barriles[i])
		if boquilla == null:
			continue

		if "tipo" in boquilla:
			boquilla.tipo = i
		if boquilla is Node2D:
			posiciones.append(boquilla.global_position)

	GlobalJuego.pos_dispenser = posiciones

func _buscar_boquilla(nodo: Node) -> Node:
	if nodo.is_in_group("boquilla"):
		return nodo
	for hijo in nodo.get_children():
		var encontrada := _buscar_boquilla(hijo)
		if encontrada:
			return encontrada
	return null
	
func areas_palancas()->void:
	$ContenedorDispenser/Dispenser0/Palanca0/Control.mouse_entered.connect(_on_palanca_hover.bind(0, true))
	$ContenedorDispenser/Dispenser1/Palanca1/Control.mouse_entered.connect(_on_palanca_hover.bind(1, true))
	$ContenedorDispenser/Dispenser2/Palanca2/Control.mouse_entered.connect(_on_palanca_hover.bind(2, true))
	$ContenedorDispenser/Dispenser3/Palanca3/Control.mouse_entered.connect(_on_palanca_hover.bind(3, true))
	$ContenedorDispenser/Dispenser0/Palanca0/Control.mouse_exited.connect(_on_palanca_hover.bind(0, false))
	$ContenedorDispenser/Dispenser1/Palanca1/Control.mouse_exited.connect(_on_palanca_hover.bind(1, false))
	$ContenedorDispenser/Dispenser2/Palanca2/Control.mouse_exited.connect(_on_palanca_hover.bind(2, false))
	$ContenedorDispenser/Dispenser3/Palanca3/Control.mouse_exited.connect(_on_palanca_hover.bind(3, false))


func _on_palanca_hover(tipo: int, entrando: bool) -> void:
	var palanca: TouchScreenButton = [palanca_0, palanca_1, palanca_2, palanca_3][tipo]
	var atlas: AtlasTexture = palanca.texture_normal as AtlasTexture
	if atlas == null:
		return
	if entrando:
		# Cambiar a la región hover (suponiendo que la región hover está en la parte inferior del atlas)
		atlas.region = Rect2(19, 24, 64, 160)  # Reemplaza con las coordenadas de tu región hover real
	else:
		# Restaurar la región normal
		atlas.region = Rect2(105, 24, 65, 160)   # Reemplaza con las coordenadas de tu región normal real

func _on_palanca_pressed(tipo: int) -> void:
	GlobalSignal.dispenser.emit(tipo, true)

func _on_palanca_released(tipo: int) -> void:
	GlobalSignal.dispenser.emit(tipo, false)

func _on_ingrediente_pressed(tipo: int) -> void:
	GlobalJuego.ingrediente_en_mano = tipo
	GlobalSignal.agarraTopping.emit(tipo, true)

# AL SOLTAR EL INGREDIENTE SE GENERA
func _on_ingrediente_released(tipo: int) -> void:
	var pos_mouse = get_global_mouse_position()
	var ingrediente = INGREDIENTE.instantiate()
	ingrediente.tipo = tipo
	ingrediente.global_position = pos_mouse
	
	add_child(ingrediente)
	
	GlobalJuego.ingrediente_en_mano = -1
	GlobalSignal.agarraTopping.emit(tipo, false)

func eliminarIngredientes()->void:
	get_tree().call_group("ingrediente", "queue_free")
	await get_tree().create_timer(1).timeout
	crear_pocion()
	boton_empieza_pocion.visible = true

# CREAR POCION
func crear_pocion()->void:
	var pocion = pocion_scene.instantiate()
	add_child(pocion)

# BOTON PARA EMPEZAR EL CAMINO DE LA POCION
func _on_boton_empieza_pocion_pressed() -> void:
	GlobalJuego.jugando = true
	GlobalSignal.emit_signal("empezarPocion")
	boton_empieza_pocion.visible = false
	
	

# SISTEMA DE PUNTOS DE VIDA
func restar_vida() ->void:
	GlobalJuego.vidas -=1
	if GlobalJuego.vidas <=0:
		GlobalJuego.jugando = false
		await get_tree().process_frame
		await get_tree().process_frame
		GlobalJuego.submit_puntaje(GlobalJuego.puntaje)
		get_tree().change_scene_to_file("res://scenes/main/pantallaPerder.tscn")
		return
	actualizar_vida_puntaje()
	GlobalJuego.aumentar_disminuir_dificultad(GlobalJuego.menos_dificultad)
func perder_partida() -> void:
	if not GlobalJuego.jugando:
		return

	GlobalJuego.jugando = false
	GlobalJuego.finalizar_partida()

	# Detiene todo lo que pertenece a esta escena
	get_tree().current_scene.process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().change_scene_to_file("res://scenes/main/pantalla_perder.tscn")

# SISTEMA DE PUNTAJE
func sumar_puntos()-> void:
	GlobalJuego.puntaje +=1
	if GlobalJuego.puntaje >=5 and GlobalJuego.oleadasInfinitas == false:
		GlobalJuego.jugando = false
		await get_tree().create_timer(1).timeout
		get_tree().change_scene_to_file("res://scenes/main/pantallaGanar.tscn")
	actualizar_vida_puntaje()
	GlobalJuego.aumentar_disminuir_dificultad(GlobalJuego.mas_dificultad)
	
func sumar_extra_puntos()-> void:
	GlobalJuego.puntaje +=2
	if GlobalJuego.puntaje >=5  and GlobalJuego.oleadasInfinitas == false:
		await get_tree().create_timer(1).timeout
		get_tree().change_scene_to_file("res://scenes/main/pantallaGanar.tscn")
	actualizar_vida_puntaje()
	GlobalJuego.aumentar_disminuir_dificultad(GlobalJuego.mas_dificultad)

func actualizar_vida_puntaje()->void:
	puntaje.text = str(GlobalJuego.puntaje)
	var vida_actual = GlobalJuego.vidas
	match vida_actual:
		1:
			vida_1.visible = true
			vida_2.visible = false
			vida_3.visible = false
		2:
			vida_1.visible = true
			vida_2.visible = true
			vida_3.visible = false
		3:
			vida_1.visible = true
			vida_2.visible = true
			vida_3.visible = true
		_:
			vida_1.visible = false
			vida_2.visible = false
			vida_3.visible = false
	
