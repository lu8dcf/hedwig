extends Control

func jugar() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/main/inicio.tscn")

func volumen() -> void:
	await get_tree().create_timer(0.5).timeout
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus, not AudioServer.is_bus_mute(bus))

func salir() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().quit()
