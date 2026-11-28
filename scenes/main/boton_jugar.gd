extends TextureButton

func _ready() -> void:
	pressed.connect(jugar)


func jugar() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/main/inicio.tscn")
