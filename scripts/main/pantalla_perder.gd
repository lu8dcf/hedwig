extends Control

@onready var racha = $listaPuntajes/mejor_racha
#puntaje actual
@onready var puntajeAct = $listaPuntajes/puntajeActual
@onready var contenedor = $listaPuntajes

@onready var textoCentral = $TextoInfo
const FRASES_RECORD: Array[String] = [
	"Perdiste... pero con un nuevo record tallado en madera.",
	"Sin fuerzas para seguir, pero con el mejor puntaje que has alcanzado hasta hoy.",
	"Aun en la derrota, alzaste tu mejor marca."
]
func _ready() -> void:
	if(GlobalJuego.oleadasInfinitas):
		contenedor.visible = true
		await get_tree().process_frame
		puntajeAct.text = "Puntaje: %d" % GlobalJuego.puntaje
		racha.text = "Mejor puntaje: %d" % GlobalJuego.mejorPuntaje

		if GlobalJuego.nuevoRecord:
			textoCentral.text = FRASES_RECORD.pick_random()
			puntajeAct.text = "¡Nuevo record!"
			GlobalJuego.nuevoRecord = false
			$confetti.visible = true



func _on_boton_regresar_pressed() -> void:
	GlobalJuego.resetear_variables()
	GlobalSonido.detener_musica_con_fade()
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
	
