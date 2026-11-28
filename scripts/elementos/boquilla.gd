extends Node2D


@onready var salida = $salida

var molecula = preload("res://scenes/elementos/liquido.tscn")

func _ready():
	$Timer.start()

func _on_timer_timeout():
	for i in range(5):
		var m = molecula.instantiate()

		m.global_position = salida.global_position

		# Pequeña dispersión
		m.global_position.x += randf_range(-5, 5)

		add_child(m)
