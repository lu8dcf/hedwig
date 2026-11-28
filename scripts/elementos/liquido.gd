extends RigidBody2D
@export var tipo: int = 0 # tipo de boquilla

func _ready():
	gravity_scale = 1.0
	linear_damp = 0.5
	physics_material_override = PhysicsMaterial.new()

	physics_material_override.bounce = 0.0
	physics_material_override.friction = 0.1

func _physics_process(delta):
	# Eliminar si cae muy abajo
	if global_position.y > 2000:
		queue_free()


func _on_body_entered(body: Node) -> void:
	if body.collision_layer & 1:
		queue_free()
	if body.collision_layer & 4: # Layer 3
		queue_free()


func _on_desaparece_timeout() -> void:
	queue_free() # Replace with function body.


func _on_body_shape_entered(body_rid: RID, body: Node, body_shape_index: int, local_shape_index: int) -> void:
	pass # Replace with function body.
