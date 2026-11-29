extends RigidBody2D
var tipo: int = 0
var es_topping: bool = false
@onready var imagen: TextureRect = %imagen

func _ready() -> void:
	add_to_group("ingrediente")

	if imagen.texture is AtlasTexture:
		imagen.texture = imagen.texture.duplicate()
	actualizar_tipo()
func actualizar_tipo():
	
	var atlas: AtlasTexture = imagen.texture as AtlasTexture
	if atlas == null:
		return 
	match tipo:
		0:
			atlas.region = Rect2(93, 105, 86, 91)  
		1:
			atlas.region = Rect2(217, 116, 41, 73)  
		2:
			atlas.region = Rect2(286, 121, 62, 62)  
		3:
			atlas.region = Rect2(14, 108, 58, 77)  
		_:
			pass

func obtener_tipo():
	return tipo

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
