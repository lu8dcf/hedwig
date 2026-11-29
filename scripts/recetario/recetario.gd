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
			
		var ingrediente_aleatorio = 0
		if usar_ingredientes:
			#Si los ingredientes estan habilitados, eligo random
			ingrediente_aleatorio = randi_range(0,3)#Vector3i(
			#randi_range(0, 1),
			#randi_range(0, 1),
			#randi_range(0, 1))
		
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
