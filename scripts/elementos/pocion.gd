extends RigidBody2D
class_name Pocion


@export var duracion: float = GlobalJuego.pocion_duracion_trayectoria
var llenado = Vector4i(0,0,0,0)
const ALTURA_MAX = 120.0
const MAX_UNIDADES = 20

@onready var rojo = $rojo
@onready var amarillo = $amarillo
@onready var azul = $azul
@onready var violeta = $violeta

func _ready():
	freeze = true
	GlobalSignal.connect("requerir_llenado",requerir_llenado)
	rojo.region_enabled = true
	amarillo.region_enabled = true
	azul.region_enabled = true
	violeta.region_enabled = true

	actualizar_visual()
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
		#actualizar_visual()
		print (llenado)

func requerir_llenado(): # solicitar cuanto se lleno
	GlobalSignal.devuelve_llenado.emit(llenado)
	
	queue_free()

func actualizar_visual():
	var h_rojo = ALTURA_MAX * float(llenado.x) / MAX_UNIDADES
	var h_amarillo = ALTURA_MAX * float(llenado.y) / MAX_UNIDADES
	var h_azul = ALTURA_MAX * float(llenado.z) / MAX_UNIDADES
	var h_violeta = ALTURA_MAX * float(llenado.w) / MAX_UNIDADES

	_actualizar_capa(violeta, h_violeta, 0)

	_actualizar_capa(
		azul,
		h_azul,
		h_violeta
	)

	_actualizar_capa(
		amarillo,
		h_amarillo,
		h_violeta + h_azul
	)

	_actualizar_capa(
		rojo,
		h_rojo,
		h_violeta + h_azul + h_amarillo
	)
	
func _actualizar_capa(sprite: Sprite2D, altura_visible: float, offset_desde_abajo: float):

	var rect = sprite.region_rect

	rect.position.y = ALTURA_MAX - altura_visible
	rect.size.y = altura_visible

	sprite.region_rect = rect

	sprite.position.y = -offset_desde_abajo
