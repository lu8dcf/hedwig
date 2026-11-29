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

	#GlobalSignal.emit_signal("iniciar_pocion")
	crear_pocion()
	for i in range(4):
		var boquilla = dispenser_scene.instantiate()
		boquilla.position = GlobalJuego.pos_dispenser[i]
		boquilla.tipo=i
		add_child(boquilla)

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

func _on_ingrediente_released(tipo: int) -> void:
	var pos_mouse = get_global_mouse_position()
	var ingrediente = INGREDIENTE.instantiate()
	ingrediente.tipo = tipo
	ingrediente.global_position = pos_mouse
	
	add_child(ingrediente)
	
	GlobalJuego.ingrediente_en_mano = -1
	GlobalSignal.agarraTopping.emit(tipo, false)

func crear_pocion()->void:
	var pocion = pocion_scene.instantiate()
	add_child(pocion)


func eliminarIngredientes()->void:
	get_tree().call_group("ingrediente", "queue_free")


func _on_boton_empieza_pocion_pressed() -> void:
	GlobalSignal.emit_signal("empezarPocion")
	boton_empieza_pocion.visible = false
	
	
