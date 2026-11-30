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
	if not GlobalJuego.jugando or not is_inside_tree():
		return
	await get_tree().create_timer(0.5).timeout
	if not GlobalJuego.jugando or not is_inside_tree():
		return
	globo.mostrar_globo(receta_a_cumplir["tintes"], receta_a_cumplir["ingrediente"])
	#animacion.play("entrada")

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("pocion") and GlobalJuego.jugando:
		var tintes_recibidos: Vector4i = area.get_parent().obtener_contenido()
		var ingrediente_recibidos: Vector4i = area.get_parent().obtener_ingredientes()

		if tintes_recibidos == receta_a_cumplir["tintes"]:
			#GlobalSignal.emit_signal("tintesCorrectos")
			if ingrediente_recibidos == receta_a_cumplir["ingrediente"]:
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
		
		if(GlobalJuego.jugando):
			comenzarDeNuevo()
		area.get_parent().queue_free()

func comenzarDeNuevo() -> void:
	if not GlobalJuego.jugando or not is_inside_tree():
		return
	await get_tree().create_timer(1.0).timeout
	GlobalSonido.sonidoBuho(global_position)
	usar_buo_3 = not usar_buo_3
	buo_3.visible = usar_buo_3
	buo_2.visible = not usar_buo_3
	animacion.play("entrada")
	
	GlobalSignal.emit_signal("empezarPocion")
