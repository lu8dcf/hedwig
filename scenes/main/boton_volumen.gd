extends TextureButton


func _ready() -> void:
	pressed.connect(volumen)

func volumen() -> void:
	await get_tree().create_timer(0.5).timeout
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus, not AudioServer.is_bus_mute(bus))
