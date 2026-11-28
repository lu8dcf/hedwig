extends RigidBody2D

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
