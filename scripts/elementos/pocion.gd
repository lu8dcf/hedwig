extends RigidBody2D

var llenado = 0


	

func _on_llenado_body_entered(body: Node2D) -> void:
	if body.collision_layer & 2:
		llenado +=1
		print (llenado)
