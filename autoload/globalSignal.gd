extends Node2D
#dipenser
@warning_ignore("unused_signal")
signal dispenser(tipo:int,activa:bool)  # tipo 0, 1 2 y 3 -  Activa true sale

#   0 - rojo
#   1 - amarillo
#   2 - azul
#   3 - violeta

# Solicitud del estado de como se lleno el frasco
@warning_ignore("unused_signal")
signal requerir_llenado()  # tipo 0,

@warning_ignore("unused_signal")
signal devuelve_llenado(Vector4i)  # tipo 0,

@warning_ignore("unused_signal")
signal iniciar_pocion()  # inicia un frasco de pocion

@warning_ignore("unused_signal")
signal recetaCompleta

@warning_ignore("unused_signal")
signal recetaCreada(receta: Dictionary) #que contiene la receta
