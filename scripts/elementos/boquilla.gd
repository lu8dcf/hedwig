extends Node2D


@onready var salida = $salida
@export var tipo: int = 0 # tipo de boquilla

var molecula = preload("res://scenes/elementos/liquido.tscn")
var activo = false

func _ready():
	add_to_group("boquilla")
	GlobalSignal.connect("dispenser",activar)
	

func _on_timer_timeout():
	var origen = salida.global_position

	for i in range(5):
		var m := molecula.instantiate()
		m.tipo = tipo
		add_child(m)
		m.global_position = origen + Vector2(randf_range(-5, 5), 0)
		

		
func activar(tipo_sel,estado):
	if tipo_sel!=tipo:
		return
	if estado:
		activo=true
		$Timer.start()
	else:
		$Timer.stop()
		activo=false
