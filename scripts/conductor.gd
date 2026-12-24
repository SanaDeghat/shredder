extends AudioStreamPlayer2D

signal beat(beat_number: int)

@export var bpm := 120.0
@export var offset := 0.0   # seconds; you'll calibrate this later

var sec_per_beat := 0.0
var song_position := 0.0    # seconds into the song
var song_beat := 0.0        # beats into the song (can be fractional)
var _last_beat := -1

func _ready():
	sec_per_beat = 60.0 / bpm

func _process(_delta):
	if not playing:
		return
	song_position = get_playback_position() \
		+ AudioServer.get_time_since_last_mix() \
		- AudioServer.get_output_latency() \
		- offset
	song_beat = song_position / sec_per_beat
	var b := int(floor(song_beat))
	if b > _last_beat:
		_last_beat = b
		beat.emit(b)
