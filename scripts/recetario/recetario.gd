extends Node2D

@export var usar_ingredientes: bool = false#booleano sobre si usar ingredientes o no

var recetaFuncionando: bool = false
var recetaActual: Dictionary = {}
var recetaAnterior: Dictionary = {}

func _ready() -> void:
	GlobalSignal.connect("recetaCompleta", seTerminoReceta)
	await get_tree().process_frame
	pedir_nueva_receta() #creo una receta desde el inciio
	
	
func pedir_nueva_receta() -> void:#Dictionary:
	if recetaFuncionando:
		#return recetaActual
		GlobalSignal.emit_signal("recetaCreada", recetaActual)
		return
		
	var nueva_receta: Dictionary
	
	while true: #repito hasta que encuentr una opcion valida
		#Genero los tintes
		var tintes_aleatorios = Vector4i(
			randi_range(0, 1),
			randi_range(0, 1),
			randi_range(0, 1),
			randi_range(0, 1)
		)
		
		#Evito que los tintes queden en 0
		if tintes_aleatorios == Vector4i(0, 0, 0, 0) or tintes_aleatorios == Vector4i(1, 1, 1, 1):
			continue
			
		var ingrediente_aleatorio := Vector4i.ZERO
		if usar_ingredientes:
			ingrediente_aleatorio = Vector4i( #ingredientes random
				randi_range(0, 1),
				randi_range(0, 1),
				randi_range(0, 1),
				randi_range(0, 1)
			)

			var total_ingredientes := ( #sumo los ingredientes
				ingrediente_aleatorio.x
				+ ingrediente_aleatorio.y
				+ ingrediente_aleatorio.z
				+ ingrediente_aleatorio.w
			)

			#maximo 2 ingredientes activos 
			if total_ingredientes > 2:
				continue
		
		nueva_receta = {
			"tintes": tintes_aleatorios,
			"ingrediente": ingrediente_aleatorio
		}
		
		#Valido que no sea igual al anterior
		if nueva_receta != recetaAnterior:
			break
			
	recetaActual = nueva_receta
	recetaFuncionando = true
	
	#print("Nueva receta -> Tintes: ", recetaActual["tintes"], " | Ingrediente: ", recetaActual["ingrediente"])
	#return recetaActual
	GlobalSignal.emit_signal("recetaCreada", recetaActual)
	
func seTerminoReceta() -> void:
	recetaAnterior = recetaActual
	recetaFuncionando = false
	pedir_nueva_receta()
