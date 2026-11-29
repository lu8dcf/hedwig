extends Control


	

func _on_boton_regresar_pressed() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
	
