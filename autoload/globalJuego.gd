extends Node

var pausa = false
# Ubicacion de los dispenser
var pos_dispenser = [Vector2(210,200),Vector2(385,200),Vector2(575,200),Vector2(770,200)]

#oleadas infinitas
var oleadasInfinitas:bool = false

var jugando = false

# Movimiento de la Pocion ---------------------------
# Posicion inicial de la Pocion
var pocion_inicial = Vector2(170,830)

# Posicion final de la Pocion
var pocion_final = Vector2(1700,600)
var pocion_duracion_trayectoria = 22

# dificultad
var mas_dificultad:int=-1
var menos_dificultad:int=1

# toppings
var ingrediente_en_mano = -1

var vidas :int = 3
var puntaje:int =0

#---------------------------------------------MEJOR PUNTAJE LOCAL
const SAVE_PATH := "user://high_score.cfg"
var nuevoRecord : bool = false
var mejorPuntaje: int = 0
var achieved_at: String = ""

func _ready() -> void:
	cargar_puntaje_local()

func submit_puntaje(nuevo_puntaje: int) -> bool:
	if nuevo_puntaje <= mejorPuntaje:
		return false

	mejorPuntaje = nuevo_puntaje
	# Formato ISO local, por ejemplo: "2026-11-30T13:06:00"
	achieved_at = Time.get_datetime_string_from_system(false, true)
	nuevoRecord = true
	guardar_puntaje_masAlto()
	return true

func guardar_puntaje_masAlto() -> void:
	var config := ConfigFile.new()
	config.set_value("record", "mejorPuntaje", mejorPuntaje)
	config.set_value("record", "achieved_at", achieved_at)

	var err := config.save(SAVE_PATH)
	if err != OK:
		push_error("Error al guardar el record: %s" % err)

func cargar_puntaje_local() -> void:
	var config := ConfigFile.new()
	var err := config.load(SAVE_PATH)

	# Si el archivo aun no existe (primera partida), no es un error grave
	if err != OK:
		mejorPuntaje = 0
		achieved_at = ""
		return

	mejorPuntaje = int(config.get_value("record", "mejorPuntaje", 0))
	achieved_at = str(config.get_value("record", "achieved_at", ""))
	
func reset_high_score() -> void:
	mejorPuntaje = 0
	achieved_at = ""

	if FileAccess.file_exists(SAVE_PATH):
		var err := DirAccess.remove_absolute(SAVE_PATH)
		if err != OK:
			push_error("No se pudo eliminar el archivo de guardado: %s" % err)
#-------------------------------------------------------------------------------

func resetear_variables()->void:
	vidas = 3
	ingrediente_en_mano = -1
	puntaje = 0

func aumentar_disminuir_dificultad(valor:int):
	pocion_duracion_trayectoria +=valor
	
func actualizarRacha(nuevoPuntaje):
	mejorPuntaje = nuevoPuntaje
