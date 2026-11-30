extends Control


func _on_boton_regresar_pressed() -> void:
	GlobalJuego.resetear_variables()
	GlobalSonido.detener_musica_con_fade()
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
	
