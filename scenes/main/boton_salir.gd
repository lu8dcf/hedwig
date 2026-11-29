extends TextureButton

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	pressed.connect(salir)

func _on_mouse_entered() -> void:
	GlobalSonido.sonidoHover(global_position)
	

func salir() -> void:
	GlobalSonido.sonidoPressed(global_position)
	await get_tree().create_timer(0.5).timeout
	get_tree().quit()
