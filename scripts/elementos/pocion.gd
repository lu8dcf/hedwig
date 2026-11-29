extends RigidBody2D
class_name Pocion

@export var duracion: float = GlobalJuego.pocion_duracion_trayectoria #sta según tu GlobalJuego
var llenado = Vector4i(0, 0, 0, 0)
var ingredientes = Vector4i(0, 0, 0, 0)     # ingredientes

# Referencias a los sprites (asegúrate de que los nombres coincidan en tu escena)
@onready var sprite_rojo = $rojo
@onready var sprite_amarillo = $amarillo
@onready var sprite_azul = $azul
@onready var sprite_violeta = $violeta

# Altura máxima de cada "unidad" de líquido en píxeles
@export var altura_por_unidad: float = 0.8
# Altura máxima real que puede llenar el frasco (ej. 100 px)
@export var altura_maxima_frasco: float = 150
var altura_actual=0.0
var altura_rojo = 0.0
var altura_amarillo = 0.0
var altura_azul = 0.0
var altura_violeta = 0.0

func _ready():
	

	var h = sprite_rojo.texture.get_height()

	sprite_rojo.offset.y = -h
	sprite_amarillo.offset.y = -h
	sprite_azul.offset.y = -h
	sprite_violeta.offset.y = -h
	
	freeze = true
	#GlobalSignal.connect("requerir_llenado", requerir_llenado)
	
	# Inicializar los sprites ocultos o vacíos
	_inicializar_sprite(sprite_rojo)
	_inicializar_sprite(sprite_amarillo)
	_inicializar_sprite(sprite_azul)
	_inicializar_sprite(sprite_violeta)
	global_position = GlobalJuego.pocion_inicial
	GlobalSignal.connect("empezarPocion",mover)

func obtener_contenido() -> Vector4i:
	var vector_normalizado = Vector4i(
		1 if llenado.x > 0 else 0,
		1 if llenado.y > 0 else 0,
		1 if llenado.z > 0 else 0,
		1 if llenado.w > 0 else 0
	)
	return vector_normalizado
func obtener_ingredientes() -> Vector4i:
	return Vector4i(
		1 if ingredientes.x > 0 else 0,
		1 if ingredientes.y > 0 else 0,
		1 if ingredientes.z > 0 else 0,
		1 if ingredientes.w > 0 else 0
	)
	
func _inicializar_sprite(sprite: Sprite2D):
	# Hacemos que el sprite se dibuje desde su base (offset inferior)
	# Nota: Asegúrate de configurar el Offset en el inspector o aquí:
	# sprite.offset = Vector2(0, -sprite.texture.get_height() / 2)
	sprite.scale.y = 0
	sprite.visible = false

func mover():
	
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position:x", GlobalJuego.pocion_final.x, duracion)
	tween.tween_callback(func():
		GlobalSignal.emit_signal("pocion_llego_a_destino", self)
	)
	

func _on_llenado_body_entered(body: Node2D) -> void:
	if body.collision_layer & 2:
		var tipo = body.tipo
		match tipo:
			0: llenado.x += 1
			1: llenado.y += 1
			2: llenado.z += 1
			3: llenado.w += 1
		
		body.queue_free()
		#rint(llenado)
		GlobalSonido.sonidoLlenado(global_position)
		_actualizar_visuales()

func _actualizar_visuales():
	if altura_actual > altura_maxima_frasco:
		return
	
	
	# 1. Actualizar el Rojo (Base)
	altura_rojo = llenado.x * altura_por_unidad
	sprite_rojo.visible = llenado.x > 0
	if sprite_rojo.visible:
		# Escalamos (como el pivote está abajo, crece hacia arriba)
		sprite_rojo.scale.y = altura_rojo / sprite_rojo.texture.get_height()
		# Lo anclamos en la base del frasco (posición 0)
		sprite_rojo.position.y = 0 

	# 2. Actualizar el Amarillo (Encima del rojo)
	altura_amarillo = llenado.y * altura_por_unidad
	sprite_amarillo.visible = llenado.y > 0
	if sprite_amarillo.visible:
		sprite_amarillo.scale.y = altura_amarillo / sprite_amarillo.texture.get_height()
		# Se posiciona justo arriba del rojo (Y negativa porque en Godot arriba es -Y)
		sprite_amarillo.position.y = -altura_rojo 

	# 3. Actualizar el Azul (Encima del amarillo)
	altura_azul = llenado.z * altura_por_unidad
	sprite_azul.visible = llenado.z > 0
	if sprite_azul.visible:
		sprite_azul.scale.y = altura_azul / sprite_azul.texture.get_height()
		# Se posiciona arriba de la suma del rojo y el amarillo
		sprite_azul.position.y = -(altura_rojo + altura_amarillo)

	# 4. Actualizar el Violeta (Tope)
	altura_violeta = llenado.w * altura_por_unidad
	sprite_violeta.visible = llenado.w > 0
	if sprite_violeta.visible:
		sprite_violeta.scale.y = altura_violeta / sprite_violeta.texture.get_height()
		# Se posiciona arriba de todo
		sprite_violeta.position.y = -(altura_rojo + altura_amarillo + altura_azul)

	# Actualizamos la altura total para el límite
	altura_actual = altura_rojo + altura_amarillo + altura_azul + altura_violeta
func requerir_llenado():
	
	GlobalSignal.devuelve_llenado.emit(llenado,ingredientes)
	print(llenado,ingredientes)
	queue_free()

# deteccion de ingredientes
func _on_zona_deteccion_body_entered(body: Node) -> void:
	if body is RigidBody2D and body.has_method("obtener_tipo"):#body.is_in_group("ingrediente"):
		# 1. Congelar el cuerpo para que deje de moverse por física
		#body.freeze = true
		#body.freeze_mode = RigidBody2D.FREEZE_MODE_STATIC
		#body.set_deferred("collision_layer", 0)
		#body.set_deferred("collision_mask", 0)
		body.call_deferred("reparent", self)
		#body.position = Vector2(0, 20)   # ajusta según tu frasco
		#body.rotation = 0
		body.z_index = 10 
		
		
		# 5. Acumular en el vector de llenado
		var tipo = body.obtener_tipo()
		match tipo:
			0: ingredientes.x += 1
			1: ingredientes.y += 1
			2: ingredientes.z += 1
			3: ingredientes.w += 1
		
	
		_actualizar_visuales()
