extends Control



func _on_boton_regresar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
	
