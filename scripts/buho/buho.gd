extends Node2D

@onready var globo = $CuadroDeTexto
var receta_a_cumplir: Dictionary = {}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignal.connect("recetaCreada", _on_receta_creada)
	GlobalSignal.connect("empezarPocion", revelarReceta)
	#print("buho listo")

func _on_receta_creada(receta: Dictionary) -> void:
	receta_a_cumplir = receta
	#print("El buho memorizo la receta actual: ", receta_a_cumplir)
	globo.actualizar_iconos(receta_a_cumplir["tintes"],receta_a_cumplir["ingrediente"])

func revelarReceta():
	#globo.mostrar
	globo.mostrar_globo(receta_a_cumplir["tintes"],receta_a_cumplir["ingrediente"])
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	if (area.is_in_group("pocion")):
		# obtener valores de la pocion
		var tintes_recibidos: Vector4i = area.get_parent().obtener_contenido()
		var ingrediente_recibidos: Vector4i = area.get_parent().obtener_ingredientes() # Devuelve un int
		
		#print("Tintes leídos del jarro: ", tintes_recibidos)
		#print("Ingrediente leído del jarro: ", ingrediente_recibidos)
		
		# Compraro tintes
		if tintes_recibidos == receta_a_cumplir["tintes"]:
			#print("¡Poción correcta!")	
			GlobalSignal.emit_signal("tintesCorrectos")
			#obtengo ingredientes
			var ingrediente_esperado: Vector4i = receta_a_cumplir.get("ingrediente", 0)
			
			#comparo los ingredientes
			if ingrediente_recibidos == ingrediente_esperado:
				#print("Y con ingrediente bonus perfecto!")
				GlobalSignal.emit_signal("ingredientePerfectos")
			else:
				GlobalSignal.emit_signal("tintesCorrectosIngredientesNo")
				#print("La pocion es correcta, pero le erraste al ingrediente extra.")
		else:
			#print("¡ncorrecto! Los tintes no coinciden con la receta.")
			GlobalSignal.emit_signal("mezclaIncorrecta")
		#destruir la pocion para terminar el ciclo
		GlobalSignal.emit_signal("eliminarIngredientes")
		GlobalSignal.emit_signal("recetaCompleta")
		
		#para que la pocion se mueva
		comenzarDeNuevo()
		
		area.get_parent().queue_free()
		
func comenzarDeNuevo():
	await get_tree().create_timer(2).timeout
	GlobalSignal.emit_signal("empezarPocion")
