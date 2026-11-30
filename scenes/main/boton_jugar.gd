extends TextureButton

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	pressed.connect(jugar)

func _on_mouse_entered() -> void:
	GlobalSonido.sonidoHover(global_position)

func jugar() -> void:
	GlobalSonido.sonidoPressed(global_position)
	#GlobalSonido.reproducir_musica_aleatoria()
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/hud/hud.tscn")
