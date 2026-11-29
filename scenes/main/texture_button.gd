extends TextureButton

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	pressed.connect(volumen)

func _on_mouse_entered() -> void:
	GlobalSonido.sonidoHover(global_position)

func volumen() -> void:
	GlobalSonido.sonidoPressed(global_position)
	await get_tree().create_timer(0.5).timeout
	var bus = AudioServer.get_bus_index("Master")
	var nuevo_estado_mute = not AudioServer.is_bus_mute(bus)
	GlobalSonido.toggle_silenciar_audio(nuevo_estado_mute, "Master")
