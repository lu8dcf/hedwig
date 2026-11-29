extends TextureButton

const SUB_MENU = preload("uid://dsa01xt301abx")

func _on_pressed() -> void:
	print("salio")
	var instancia := SUB_MENU.instantiate()
	get_tree().root.add_child(instancia)
	
