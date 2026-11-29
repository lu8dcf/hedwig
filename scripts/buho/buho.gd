extends Node2D

@onready var buo_3: Sprite2D = $Buo3
@onready var buo_2: Sprite2D = $Buo2
@onready var globo = $CuadroDeTexto
@onready var animacion = $AnimationPlayer

var receta_a_cumplir: Dictionary = {}
var usar_buo_3: bool = false

func _ready() -> void:
	GlobalSignal.connect("empezarPocion", revelarReceta)
	GlobalSignal.connect("recetaCreada", _on_receta_creada)
	
	# Estado inicial: muestra buo_2 y oculta buo_3
	buo_2.visible = true
	buo_3.visible = false

func _on_receta_creada(receta: Dictionary) -> void:
	receta_a_cumplir = receta
	
	#animacion.play("entrada")
	#globo.actualizar_iconos(receta_a_cumplir["tintes"], receta_a_cumplir["ingrediente"])

func revelarReceta() -> void:
	globo.mostrar_globo(receta_a_cumplir["tintes"], receta_a_cumplir["ingrediente"])
	#animacion.play("entrada")

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("pocion"):
		var tintes_recibidos: Vector4i = area.get_parent().obtener_contenido()
		var ingrediente_recibidos: Vector4i = area.get_parent().obtener_ingredientes()
		#print(ingrediente_recibidos)
		#print("receta", receta_a_cumplir["ingrediente"])
		
		if tintes_recibidos == receta_a_cumplir["tintes"]:
			#GlobalSignal.emit_signal("tintesCorrectos")
			var ingrediente_esperado: Vector4i = receta_a_cumplir["ingrediente"]
			if ingrediente_recibidos == ingrediente_esperado:
				globo.globo_correcto()
				GlobalSignal.emit_signal("ingredientePerfectos")
			else:
				globo.globo_casi()
				GlobalSignal.emit_signal("tintesCorrectosIngredientesNo")
		else:
			globo.globo_incorrecto()
			GlobalSignal.emit_signal("mezclaIncorrecta")
		
		GlobalSignal.emit_signal("eliminarIngredientes")
		GlobalSignal.emit_signal("recetaCompleta")
		animacion.play("salida")
		
		comenzarDeNuevo()
		area.get_parent().queue_free()

func comenzarDeNuevo() -> void:
	await get_tree().create_timer(2.0).timeout
	GlobalSonido.sonidoBuho(global_position)
	usar_buo_3 = not usar_buo_3
	buo_3.visible = usar_buo_3
	buo_2.visible = not usar_buo_3
	animacion.play("entrada")
	
	GlobalSignal.emit_signal("empezarPocion")
