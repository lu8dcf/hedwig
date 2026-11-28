extends Node2D


@onready var salida = $salida
@export var tipo: int = 0 # tipo de boquilla

var molecula = preload("res://scenes/elementos/liquido.tscn")
var activo = false

func _ready():
	GlobalSignal.connect("dispenser",activar)
	

func _on_timer_timeout():
	for i in range(5):
		var m = molecula.instantiate()

		m.global_position = salida.global_position

		# Pequeña dispersión
		m.global_position.x += randf_range(-5, 5)
		m.tipo=tipo
		add_child(m)


func activar (tipo_sel,estado):
	if tipo_sel!=tipo:
		return
	if estado:
		activo=true
		$Timer.start()
	else:
		$Timer.stop()
		activo=false
