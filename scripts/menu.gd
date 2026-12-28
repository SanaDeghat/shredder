extends Node2D

@onready var volume_slider: HSlider = $VolumeSlider
@onready var test_sound: AudioStreamPlayer = $TestButton/TestSound

var master_bus = AudioServer.get_bus_index("Master")

func _ready() -> void:
	#keep the volume you picked when you come back to the menu
	volume_slider.value = db_to_linear(AudioServer.get_bus_volume_db(master_bus))

func _on_start_button_pressed() -> void:
	if get_tree().change_scene_to_file("res://scenes/test_scene.tscn") != OK:
		print("Error changing scene to game")

func _on_volume_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(master_bus, linear_to_db(value))

func _on_test_button_pressed() -> void:
	test_sound.play()
