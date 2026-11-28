extends Node2D

var dispenser_scene = preload("res://scenes/elementos/boquilla.tscn")
var pocion_scene = preload("res://scenes/elementos/pocion.tscn")

func _ready() -> void:
	colocar_dispenser()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func colocar_dispenser():
	for i in range(4):
		var boquilla = dispenser_scene.instantiate()
		boquilla.position = GlobalJuego.pos_dispenser[i]
		add_child(boquilla)
