extends Control

@onready var palanca_0: TouchScreenButton = %Palanca0
@onready var palanca_1: TouchScreenButton = %Palanca1
@onready var palanca_2: TouchScreenButton = %Palanca2
@onready var palanca_3: TouchScreenButton = %Palanca3
@onready var ingrediente_0: TouchScreenButton = %Ingrediente0
@onready var ingrediente_1: TouchScreenButton = %Ingrediente1
@onready var ingrediente_2: TouchScreenButton = %Ingrediente2
@onready var ingrediente_3: TouchScreenButton = %Ingrediente3
@onready var basura: TouchScreenButton = %Basura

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
	
	#GlobalSignal.emit_signal("iniciar_pocion")
	crear_pocion()
	for i in range(4):
		var boquilla = dispenser_scene.instantiate()
		boquilla.position = GlobalJuego.pos_dispenser[i]
		boquilla.tipo=i
		add_child(boquilla)

func _on_palanca_pressed(tipo: int) -> void:
	GlobalSignal.dispenser.emit(tipo, true)

func _on_palanca_released(tipo: int) -> void:
	GlobalSignal.dispenser.emit(tipo, false)

func _on_ingrediente_pressed(tipo: int) -> void:
	GlobalJuego.ingrediente_en_mano = tipo
	GlobalSignal.agarraTopping.emit(tipo, true)

func _on_ingrediente_released(tipo: int) -> void:
	GlobalJuego.ingrediente_en_mano = -1
	GlobalSignal.agarraTopping.emit(tipo, false)

func crear_pocion()->void:
	var pocion = pocion_scene.instantiate()
	add_child(pocion)
