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
signal devuelve_llenado(llenado:Vector4i,ingredientes:Vector4i)  # se envia tanto el liquido como los toppings

@warning_ignore("unused_signal")
signal iniciar_pocion()  # inicia un frasco de pocion

@warning_ignore("unused_signal")
signal recetaCompleta

@warning_ignore("unused_signal")
signal recetaCreada(receta: Dictionary) #que contiene la receta, receta[tintes][ingredientes]

@warning_ignore("unused_signal")
signal empezarPocion() # arranca la pocion a moverse

# PUNTEROS
@warning_ignore("unused_signal")
signal agarraTopping(tipo:int,en_mano:bool) # el tipo es del 0 al 3 si es true lo tiene en la mano, si es falso es que lo dejó
@warning_ignore("unused_signal")
signal eliminarIngredientes() # se eliminan los ingredientes al terminar la bebida

#respuesta de comprar pocion con la receta
@warning_ignore("unused_signal")
signal tintesCorrectos() #los tintes estan bien
@warning_ignore("unused_signal")
signal ingredientePerfectos() #extra
@warning_ignore("unused_signal")
signal tintesCorrectosIngredientesNo() 
@warning_ignore("unused_signal")
signal mezclaIncorrecta()
#no hay señal para cuando pones solamente los ingredientes bien.
