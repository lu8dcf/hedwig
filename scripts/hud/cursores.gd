extends Node

@export var cursor_normal: AtlasTexture
@export var cursor_presionado: AtlasTexture
@export var cursor_hover: AtlasTexture
@export var cursor_agarrando_nada: AtlasTexture
@export var cursor_agarrando_topping0: AtlasTexture
@export var cursor_agarrando_topping1: AtlasTexture
@export var cursor_agarrando_topping2: AtlasTexture
@export var cursor_agarrando_topping3: AtlasTexture

func _ready() -> void:
	conectar_senales()
	Input.set_custom_mouse_cursor(cursor_normal, Input.CURSOR_ARROW, Vector2(0, 0))


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and GlobalJuego.ingrediente_en_mano == -1:
		if event.pressed:
			Input.set_custom_mouse_cursor(cursor_presionado, Input.CURSOR_ARROW, Vector2(8, 0))
		else:
			Input.set_custom_mouse_cursor(cursor_normal, Input.CURSOR_ARROW, Vector2(8, 0))

func conectar_senales() -> void:
	GlobalSignal.agarraTopping.connect(mouse_agarrar)
	GlobalSignal.dispenser.connect(mouse_palanca)

func mouse_palanca(_tipo:int,agarra:bool = true) -> void:
	if !agarra:
		Input.set_custom_mouse_cursor(cursor_normal, Input.CURSOR_ARROW, Vector2(0, 0))
		return
	else:
		Input.set_custom_mouse_cursor(cursor_agarrando_nada, Input.CURSOR_ARROW, Vector2(0, 0))

func mouse_agarrar(tipo:int,agarra:bool = true) -> void:
	if !agarra:
		Input.set_custom_mouse_cursor(cursor_normal, Input.CURSOR_ARROW, Vector2(0, 0))
		return
	match tipo:
		
		0:
			Input.set_custom_mouse_cursor(cursor_agarrando_topping0, Input.CURSOR_ARROW, Vector2(8, 0))
		1:
			Input.set_custom_mouse_cursor(cursor_agarrando_topping1, Input.CURSOR_ARROW, Vector2(8, 0))
		2:
			Input.set_custom_mouse_cursor(cursor_agarrando_topping2, Input.CURSOR_ARROW, Vector2(8, 0))
		3:
			Input.set_custom_mouse_cursor(cursor_agarrando_topping3, Input.CURSOR_ARROW, Vector2(8, 0))
		_:
			pass
