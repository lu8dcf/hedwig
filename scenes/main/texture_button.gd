extends TextureButton


func _ready() -> void:
	pressed.connect(volumen)

func volumen() -> void:
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus, not AudioServer.is_bus_mute(bus))
