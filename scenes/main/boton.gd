extends TextureButton


func _ready() -> void:
	pressed.connect(salir)

func salir() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().quit()
