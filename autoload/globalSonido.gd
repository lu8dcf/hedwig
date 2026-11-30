extends Node

# Global de sonidos

var musica_actual: AudioStreamPlayer = null

var _fade_tween: Tween = null

# Lista con los temas musicales (rotan de forma aleatoria con fade out)
var playlist_musica = [
	"res://assets/sonidos/musica_1.mp3",
	]
var indices_reproducidos = []

func _ready() -> void:
	crear_buses_audio()
	reproducir_musica_aleatoria()

func crear_buses_audio():
	var music_idx = AudioServer.get_bus_index("Music")
	var sfx_idx = AudioServer.get_bus_index("SFX")
	
	if music_idx == -1:
		AudioServer.add_bus()
		music_idx = AudioServer.bus_count - 1
		AudioServer.set_bus_name(music_idx, "Music")
		AudioServer.set_bus_send(music_idx, "Master")
	
	if sfx_idx == -1:
		AudioServer.add_bus()
		sfx_idx = AudioServer.bus_count - 1
		AudioServer.set_bus_name(sfx_idx, "SFX")
		AudioServer.set_bus_send(sfx_idx, "Master")

func crear_audio_player(tipo: String = "SFX", reduccion_db: float = 0.0) -> AudioStreamPlayer:
	var player = AudioStreamPlayer.new()
	player.bus = tipo
	player.volume_db = -abs(reduccion_db) if reduccion_db != 0.0 else 0.0
	return player

func crear_audio_player_2d(tipo: String = "SFX", posicion: Vector2 = Vector2.ZERO, reduccion_db: float = 0.0) -> AudioStreamPlayer2D:
	var player = AudioStreamPlayer2D.new()
	player.bus = tipo
	player.global_position = posicion
	player.volume_db = -abs(reduccion_db) if reduccion_db != 0.0 else 0.0
	return player


# ==========================================
# MÚSICA
# ==========================================

func reproducir_musica_aleatoria(reduccion_db: float = 11.0):
	if playlist_musica.is_empty():
		return
	
	if indices_reproducidos.size() >= playlist_musica.size():
		indices_reproducidos.clear()
	
	var indice_aleatorio = randi() % playlist_musica.size()
	while indice_aleatorio in indices_reproducidos:
		indice_aleatorio = randi() % playlist_musica.size()
	
	indices_reproducidos.append(indice_aleatorio)
	
	var nuevo_player = crear_audio_player("Music", reduccion_db)
	nuevo_player.stream = load(playlist_musica[indice_aleatorio])
	add_child(nuevo_player)
	nuevo_player.play()
	
	musica_actual = nuevo_player
	nuevo_player.finished.connect(_on_musica_terminada.bind(nuevo_player))

func _on_musica_terminada(player_terminado: AudioStreamPlayer):
	var tween = create_tween()
	tween.tween_property(player_terminado, "volume_db", -80.0, 1.5)
	await tween.finished
	player_terminado.queue_free()
	reproducir_musica_aleatoria()


# ==========================================
# CONTROL DE VOLUMEN / MUTE GENERAL
# ==========================================

func toggle_silenciar_audio(debe_silenciar: bool, nombre_bus: String = "Master"):
	var bus_idx = AudioServer.get_bus_index(nombre_bus)
	if bus_idx != -1:
		AudioServer.set_bus_mute(bus_idx, debe_silenciar)


# ==========================================
# EFECTOS DE SONIDO (SFX - 2D)
# ==========================================

# Búho (Elige aleatoriamente entre 2 archivos con pitch variable)
func sonidoBuho(posicion: Vector2 = Vector2.ZERO, reduccion_db: float = 0.0):
	var opcion = (randi() % 2) + 1
	var player = crear_audio_player_2d("SFX", posicion, reduccion_db)
	player.stream = load("res://assets/sonidos/sfx_buho_" + str(opcion) + ".wav")
	player.pitch_scale = randf_range(0.9, 1.1)
	add_child(player)
	player.play()
	await player.finished
	player.queue_free()

# Caída de ítem
func sonidoCaidaItem(posicion: Vector2 = Vector2.ZERO, reduccion_db: float = 0.0):
	var player = crear_audio_player_2d("SFX", posicion, reduccion_db)
	player.stream = load("res://assets/sonidos/sfx_caida_item.wav")
	player.pitch_scale = randf_range(0.9, 1.1)
	add_child(player)
	player.play()
	await player.finished
	player.queue_free()

# Hover de interfaz (variación notable de pitch para repeticiones)
func sonidoHover(posicion: Vector2 = Vector2.ZERO, reduccion_db: float = 0.0):
	var player = crear_audio_player_2d("SFX", posicion, reduccion_db)
	player.stream = load("res://assets/sonidos/sfx_hover.wav")
	player.pitch_scale = randf_range(0.85, 1.2)
	add_child(player)
	player.play()
	await player.finished
	player.queue_free()

# Llenado (botellas / recipiente)
func sonidoLlenado(posicion: Vector2 = Vector2.ZERO, reduccion_db: float = 0.0):
	var player = crear_audio_player_2d("SFX", posicion, reduccion_db)
	player.stream = load("res://assets/sonidos/sfx_llenado.wav")
	player.pitch_scale = randf_range(0.95, 1.05)
	add_child(player)
	player.play()
	await player.finished
	player.queue_free()

# Botón presionado / interfaz (variación notable de pitch para repeticiones)
func sonidoPressed(posicion: Vector2 = Vector2.ZERO, reduccion_db: float = 0.0):
	var player = crear_audio_player_2d("SFX", posicion, reduccion_db)
	player.stream = load("res://assets/sonidos/sfx_pressed.wav")
	player.pitch_scale = randf_range(0.85, 1.2)
	add_child(player)
	player.play()
	await player.finished
	player.queue_free()

func detener_musica_con_fade() -> void:
	if _fade_tween != null and _fade_tween.is_valid():
		_fade_tween.kill()

	for hijo in get_children():
		if hijo is AudioStreamPlayer and hijo.bus == "Music":
			hijo.stop()
			hijo.queue_free()

	musica_actual = null
