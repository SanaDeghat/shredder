extends AudioStreamPlayer2D

@export var bpm := 120.0
@export var measures := 4   # seconds; you'll calibrate this later
@onready var start_timer: Timer = $StartTimer

#tracking the bear and song position
var song_position := 0.0    # seconds into the song
var song_position_in_beats := 0.0        # beats into the song (can be fractional)
var sec_per_beat := 60.0 / bpm
var last_reported_beat=0
var beats_before_start = 0
var measure = 1

#how close to the beat an event is
var closest = 0
var time_off_beat= 0.0

signal beat(position)
signal measurer(position)

func _ready():
	sec_per_beat = 60.0 / bpm


func _physics_process(delta: float) -> void:
	if playing:
		song_position = get_playback_position() + AudioServer.get_time_since_last_mix()
		song_position -= AudioServer.get_output_latency()
		song_position_in_beats = int(floor(song_position/sec_per_beat)) + beats_before_start
		_report_beat()
		
func _report_beat():
	if last_reported_beat< song_position_in_beats:
		measure=1
	emit_signal("beat",song_position_in_beats)
	emit_signal("measurer", measure)
	last_reported_beat = song_position_in_beats
	measure += 1

func play_with_beat_offset(num):
	beats_before_start = num
	start_timer.wait_time=sec_per_beat
	start_timer.start()

func closest_beat(nth):
	closest=int(round((song_position/sec_per_beat)/nth)*nth)
	time_off_beat = abs(closest*sec_per_beat-song_position)
	return Vector2(closest,time_off_beat)
	
	
func play_from_beat(beat,offset):
	play()
	seek(beat*sec_per_beat)
	beats_before_start = offset
	measure = beat % measure
	
func _on_start_timer_timeout():
	song_position_in_beats+=1
	if song_position_in_beats<beats_before_start:
		start_timer.start()
	elif song_position_in_beats==beats_before_start-1:
		start_timer.wait_time=start_timer.wait_time - (AudioServer.get_time_to_next_mix()+AudioServer.get_output_latency())
		start_timer.start()
	else:
		play()
		start_timer.stop()
	_report_beat()
	
	
func _input(event: InputEvent) -> void:
	if event.is_action("escape"):
		if get_tree().change_scene_to_file("res://scenes/menu.tscn") != OK:
			print("Error changing scenere to menu")
		
func _on_Conductor_measure(position):
	if position==1:
		_spawn_notes(spawn_1_beat)
	elif position==2:
		_spawn_notes(spawn_2_beat)
	elif position==3:
		_spawn_notes(spawn_3_beat)
	elif position==4:
		_spawn_notes(spawn_4_beat)

func _pn_Conductor_beat(position):
	song_position_in_beats=position
	if song_position_in_beats>36:
		spawn_1_beat = 1
		spawn_2_beat = 1
		spawn_3_beat = 1
		spawn_4_beat = 1
		
