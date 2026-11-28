extends RigidBody2D



@export var duracion: float = GlobalJuego.pocion_duracion_trayectoria
var llenado = Vector4i(0,0,0,0)


func _ready():
	freeze = true
	GlobalSignal.connect("requerir_llenado",requerir_llenado)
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
		
		var tipo = body.tipo
		match tipo:
			0: 
				llenado.x +=1
			1: 
				llenado.y +=1
			2:
				llenado.z +=1
			3:
				llenado.w +=1
		body.queue_free()
		print (llenado)

func requerir_llenado(): # solicitar cuanto se lleno
	GlobalSignal.devuelve_llenado.emit(llenado)
	
	queue_free()
