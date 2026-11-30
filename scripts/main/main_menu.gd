extends Control

func _ready() -> void:
	GlobalSonido.reproducir_musica_aleatoria()
	
	
func jugar() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/hud/hud.tscn")

func volumen() -> void:
	await get_tree().create_timer(0.5).timeout
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus, not AudioServer.is_bus_mute(bus))

func salir() -> void:
	GlobalSonido.detener_musica_con_fade()
	await get_tree().create_timer(0.2).timeout
	get_tree().quit()
