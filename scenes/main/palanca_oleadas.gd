extends TextureButton

var oleadaInfinitaActivada = GlobalJuego.oleadasInfinitas

func _ready() -> void:
	if GlobalJuego.oleadasInfinitas:
		button_pressed = true
	mouse_entered.connect(_on_mouse_entered)
	pressed.connect(oleadasInfinitas)

func _on_mouse_entered() -> void:
	GlobalSonido.sonidoHover(global_position)

func oleadasInfinitas() -> void:
	oleadaInfinitaActivada = !oleadaInfinitaActivada
	GlobalSonido.sonidoPressed(global_position)
	#GlobalSonido.reproducir_musica_aleatoria()
	await get_tree().create_timer(0.5).timeout
	GlobalJuego.oleadasInfinitas=oleadaInfinitaActivada
	#get_tree().change_scene_to_file("res://scenes/hud/hud.tscn")
