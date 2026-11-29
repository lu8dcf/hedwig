extends Node

var pausa = false
# Ubicacion de los dispenser
var pos_dispenser = [Vector2(210,200),Vector2(385,200),Vector2(575,200),Vector2(770,200)]


# Movimiento de la Pocion ---------------------------
# Posicion inicial de la Pocion
var pocion_inicial = Vector2(170,830)

# Posicion final de la Pocion
var pocion_final = Vector2(1700,600)
var pocion_duracion_trayectoria = 15

# dificultad
var mas_dificultad:int=-20
var menos_dificultad:int=20

# toppings
var ingrediente_en_mano = -1

var vidas :int = 3
var puntaje:int =0


func resetear_variables()->void:
	vidas = 3
	ingrediente_en_mano = -1
	puntaje = 0

func aumentar_disminuir_dificultad(valor:int):
	pocion_duracion_trayectoria +=valor
	
	
