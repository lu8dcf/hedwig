
extends TextureButton

const SUB_MENU = preload("uid://dsa01xt301abx")


func _on_pressed() -> void:
	if SUB_MENU == null:
		return
	var instancia := SUB_MENU.instantiate()
	get_tree().root.add_child(instancia)
	get_tree().paused = not get_tree().paused
