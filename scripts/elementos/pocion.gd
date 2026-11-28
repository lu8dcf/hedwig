extends RigidBody2D

var llenado = 0



@export var duracion: float = GlobalJuego.pocion_duracion_trayectoria

func _ready():
	freeze = true
	mover()


func mover():
	global_position = GlobalJuego.pocion_inicial

	var tween = create_tween()

	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)

	tween.tween_property(
		self,
		"global_position:x",
		GlobalJuego.pocion_final.x,
		duracion
	)

func _on_llenado_body_entered(body: Node2D) -> void:
	if body.collision_layer & 2:
		llenado +=1
		body.queue_free()
		print (llenado)
