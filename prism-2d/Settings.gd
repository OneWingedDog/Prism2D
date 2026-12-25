extends Control
@onready var resolution: OptionButton = $VBoxContainer/Resolution
var Monitor = DisplayServer.screen_get_size()
@onready var globalVolume: HSlider = $VBoxContainer/GlobalVolume



func _process(delta: float) -> void:
	var GlobalVolumeValue: float = globalVolume.value
	AudioServer.set_bus_volume_db(0, (GlobalVolumeValue - 75))
