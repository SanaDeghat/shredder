extends Node2D

@onready var conductor = $conductor
@onready var square = $ColorRect

func _ready():
	conductor.beat.connect(_on_beat)
	conductor.play()

func _on_beat(beat_number: int):
	print("beat ", beat_number)
	square.modulate = Color.WHITE
	var tween = create_tween()
	tween.tween_property(square, "modulate", Color(1, 1, 1, 0.2), 0.15)

func _unhandled_input(event):
	if event.is_action_pressed("ui_accept"):
		var nearest: float = roundf(conductor.song_beat) * conductor.sec_per_beat
		var error_ms: float = (conductor.song_position - nearest) * 1000.0
		print("%.0f ms" % error_ms)
