extends Node2D

var dispenser_scene = preload("res://scenes/elementos/boquilla.tscn")
var pocion_scene = preload("res://scenes/elementos/pocion.tscn")

func _ready() -> void:
	colocar_dispenser()
	probar_dispenser()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func colocar_dispenser():
	for i in range(4):
		var boquilla = dispenser_scene.instantiate()
		boquilla.position = GlobalJuego.pos_dispenser[i]
		boquilla.tipo=i
		add_child(boquilla)
		

func probar_dispenser():
	await get_tree().create_timer(2.0).timeout
	GlobalSignal.dispenser.emit(0,true)
	await get_tree().create_timer(2.0).timeout
	GlobalSignal.dispenser.emit(1,true)
	#GlobalSignal.dispenser.emit(0,false)
	await get_tree().create_timer(2.0).timeout
	GlobalSignal.dispenser.emit(2,true)
	#GlobalSignal.dispenser.emit(1,false)
	await get_tree().create_timer(2.0).timeout
	GlobalSignal.dispenser.emit(3,true)
	#GlobalSignal.dispenser.emit(2,false)
	await get_tree().create_timer(2.0).timeout
	#GlobalSignal.dispenser.emit(3,false)
