extends Node2D

var receta_a_cumplir: Dictionary = {}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignal.connect("recetaCreada", _on_receta_creada)
	print("buho listo")

func _on_receta_creada(receta: Dictionary) -> void:
	receta_a_cumplir = receta
	print("El buho memorizo la receta actual: ", receta_a_cumplir)
	#


func _on_area_2d_area_entered(area: Area2D) -> void:
	if (area.is_in_group("pocion")):
		#pido contenido a la pocion directamnete
		var llenado_recibido: Vector4i = area.get_parent().obtener_contenido()
		print("El jarro tiene estos valores: ", llenado_recibido)
		
		#comparo
		if llenado_recibido == receta_a_cumplir["tintes"]:
			print("pocion correcta!")
		else:
			print("Incorrecto! No coincide con la receta.")
			
		#destruyo la pocion para terminar el ciclo
		area.queue_free()
	pass # Replace with function body.
