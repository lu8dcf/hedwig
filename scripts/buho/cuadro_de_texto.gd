extends Sprite2D
#mivimiento vertical
@export var amplitud_flotacion := 3.0   # pixeles arriba y abajo
@export var velocidad_flotacion := 4.0  #velocidad que oscila
@export var desfase_por_icono := 0.7    #diferencia entre iconos
var _pos_y_base: Dictionary = {} #guarda un diccionario de posiciones y
var _tiempo := 0.0

#aparcicion


#declaro los hijos
@onready var _runas: Array[Sprite2D] = [
	$rojo,
	$amarillo,
	$azul,
	$violeta,
]

@onready var _ingredientes: Array[Sprite2D] = [
	$ingrediente0,
	$ingrediente1,
	$ingrediente2,
	$ingrediente3,
]#1_raiz
#2_chispa
#3_ojo
#4_tentaculo


func _ready() -> void:
	#GlobalSignal.connect("recetaCompleta", ocultarTodo)
	for nodo in _runas + _ingredientes: #para movimiento vertical
		_pos_y_base[nodo] = nodo.position.y

func _process(delta: float) -> void:
	_tiempo += delta
	_animar_grupo(_runas, 0)
	_animar_grupo(_ingredientes, 4)
	
func ocultarTodo():
	self.visible=false
	
	
func _animar_grupo(nodos: Array[Sprite2D], offset_indice: int) -> void:
	for i in range(nodos.size()): #recorro toda la lista de runas/ingredientes
		var nodo := nodos[i]
		if not nodo.visible: #si esta oculo lo ignora
			continue
		var base_y: float = _pos_y_base[nodo] #guardo el valor de la posicion base
		var fase := _tiempo * velocidad_flotacion + (i + offset_indice) * desfase_por_icono # calcula con el tiempo y la velocidad, mas un desfase para que no vayan a la par
		nodo.position.y = base_y + sin(fase) * amplitud_flotacion #desplaza el elemento

func actualizar_iconos(runas_mask: Vector4i, ingredientes_mask: Vector4i) -> void:
	_aplicar_mascara(_runas, runas_mask)
	_aplicar_mascara(_ingredientes, ingredientes_mask)

func _aplicar_mascara(nodos: Array[Sprite2D], mask: Vector4i) -> void:
	var valores: Array[int] = [mask.x, mask.y, mask.z, mask.w]
	for i in range(4):
		nodos[i].visible = (valores[i] == 1)
		
func mostrar_globo(runas_mask: Vector4i, ingredientes_mask: Vector4i) -> void:
	#oculta mientras hace el tween
	actualizar_iconos(Vector4i.ZERO, Vector4i.ZERO)
	
	await get_tree().create_timer(0.5).timeout
	
	visible = true
	scale = Vector2(0.05, 0.05)

	# animacion de apraricion de globo
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2.ONE, 0.25)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)

	# cuando termina, muestra los sigilos/runas
	await tween.finished
	if visible:
		actualizar_iconos(runas_mask, ingredientes_mask)
		
func _animar_resultado(color: Color) -> void:
	var tween := create_tween()
	tween.tween_property(self, "self_modulate", color, 0.3)
	tween.tween_property(self, "self_modulate", Color.WHITE, 0.15)
	await tween.finished
	ocultarTodo()

func globo_correcto() -> void:
	await _animar_resultado(Color.GREEN)

func globo_incorrecto() -> void:
	await _animar_resultado(Color.RED)

func globo_casi() -> void:
	await _animar_resultado(Color.YELLOW)
