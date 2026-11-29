extends Node


# Ubicacion de los dispenser
var pos_dispenser = [Vector2(210,200),Vector2(385,200),Vector2(575,200),Vector2(770,200)]


# Movimiento de la Pocion ---------------------------
# Posicion inicial de la Pocion
var pocion_inicial = Vector2(170,830)

# Posicion final de la Pocion
var pocion_final = Vector2(1700,600)
var pocion_duracion_trayectoria = 60

# hud
var ingrediente_en_mano :int = -1 # -1 nada, 0,1,2,3 ingredientes
