extends TextureButton


func _ready() -> void:
	pressed.connect(salir)

func salir() -> void:
	get_tree().quit()
