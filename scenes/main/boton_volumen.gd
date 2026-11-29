extends TextureButton

var silenciado: bool = false

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	pressed.connect(volumen)

func _on_mouse_entered() -> void:
	GlobalSonido.sonidoHover(global_position)


func volumen() -> void:
	print("Botón de volumen presionado")
	silenciado = not silenciado
	GlobalSonido.toggle_silenciar_audio(silenciado, "Master")
	print("Mute Master:", AudioServer.is_bus_mute(0))
