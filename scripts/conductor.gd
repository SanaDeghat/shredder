extends AudioStreamPlayer

@export var bpm := 120.0
@export var measures := 4   # beats per measure
@onready var start_timer: Timer = $StartTimer

#tracking the beat and song position
var song_position := 0.0    # seconds into the song
var song_position_in_beats := 1        # beats into the song
var sec_per_beat := 60.0 / bpm
var last_reported_beat := 0
var beats_before_start := 0
var measure := 1

#how close to the beat an event is
var closest := 0
var time_off_beat := 0.0

signal beat(position)
signal measurer(position)

func _ready():
	sec_per_beat = 60.0 / bpm


func _physics_process(_delta: float) -> void:
	if playing:
		song_position = get_playback_position() + AudioServer.get_time_since_last_mix()
		song_position -= AudioServer.get_output_latency()
		song_position_in_beats = int(floor(song_position / sec_per_beat)) + beats_before_start
		_report_beat()

func _report_beat():
	if last_reported_beat < song_position_in_beats:
		if measure > measures:
			measure = 1
		beat.emit(song_position_in_beats)
		measurer.emit(measure)
		last_reported_beat = song_position_in_beats
		measure += 1

#counts in for num beats, then starts the song
func play_with_beat_offset(num: int):
	beats_before_start = num
	start_timer.wait_time = sec_per_beat
	start_timer.start()

func closest_beat(nth: int):
	closest = int(round((song_position / sec_per_beat) / nth) * nth)
	time_off_beat = abs(closest * sec_per_beat - song_position)
	return Vector2(closest, time_off_beat)


func play_from_beat(start_beat: int, offset: int):
	play()
	seek(start_beat * sec_per_beat)
	beats_before_start = offset
	measure = start_beat % measures

func _on_start_timer_timeout():
	song_position_in_beats += 1
	if song_position_in_beats < beats_before_start - 1:
		start_timer.start()
	elif song_position_in_beats == beats_before_start - 1:
		#last beat before the song: start a bit early to make up for audio delay
		start_timer.wait_time = start_timer.wait_time - (AudioServer.get_time_to_next_mix() + AudioServer.get_output_latency())
		start_timer.start()
	else:
		play()
		start_timer.stop()
	_report_beat()
