extends TextureButton


@export var escala_pulso: float = 1.12
@export var duracion_ciclo: float = 1.2
@export var intensidad_blanco: float = 0.65

var _tween: Tween
var _escala_base: Vector2
var _modulate_base: Color

func _ready() -> void:
	pivot_offset = size * 0.5
	_escala_base = scale
	_modulate_base = modulate
	resized.connect(_actualizar_pivote)
	_iniciar_animacion()

func _actualizar_pivote() -> void:
	pivot_offset = size * 0.5

func _iniciar_animacion() -> void:
	if _tween:
		_tween.kill()

	scale = _escala_base
	modulate = _modulate_base

	var mitad := duracion_ciclo * 0.5
	var color_blanco := Color(1.0 + intensidad_blanco, 1.0 + intensidad_blanco, 1.0 + intensidad_blanco, modulate.a)

	_tween = create_tween()
	_tween.set_loops()
	_tween.set_trans(Tween.TRANS_SINE)
	_tween.set_ease(Tween.EASE_IN_OUT)

	_tween.parallel().tween_property(self, "scale", _escala_base * escala_pulso, mitad)
	_tween.parallel().tween_property(self, "modulate", color_blanco, mitad)

	_tween.chain().tween_property(self, "scale", _escala_base, mitad)
	_tween.chain().tween_property(self, "modulate", _modulate_base, mitad)

func detener_animacion() -> void:
	if _tween:
		_tween.kill()
	scale = _escala_base
	modulate = _modulate_base
	

func _on_pressed() -> void:
	visible = false
	pass
