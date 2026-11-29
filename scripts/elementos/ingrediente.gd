extends RigidBody2D
var tipo_ingre: int = 0

func _ready() -> void:
	GlobalSignal.connect("agarraTopping", actualizar_tipo)
	

func actualizar_tipo(tipo:int,_agarrar:bool):
	tipo_ingre = tipo

func obtener_tipo():
	return tipo_ingre
