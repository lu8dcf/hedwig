extends Control


func _on_texture_button_3_pressed() -> void:
	get_tree().paused = false
	GlobalJuego.resetear_variables()
	GlobalSonido.detener_musica_con_fade()
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
	queue_free()



func _on_texture_button_2_pressed() -> void:
	var bus = AudioServer.get_bus_index("Master")
	var nuevo_estado_mute = not AudioServer.is_bus_mute(bus)
	GlobalSonido.toggle_silenciar_audio(nuevo_estado_mute, "Master")


func _on_texture_button_pressed() -> void:
	get_tree().paused = not get_tree().paused
	hide()
	
