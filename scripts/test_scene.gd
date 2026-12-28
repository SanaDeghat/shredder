extends Node2D

var score = 0
var combo = 0

var max_combo = 0
var great: int = 0
var good: int = 0
var ok: int = 0
var missed: int = 0

var song_position_in_beats := 0

#how many notes to spawn on each beat of the measure
var spawn_1_beat = 0
var spawn_2_beat = 0
var spawn_3_beat = 1
var spawn_4_beat = 0

var lane = 0
var rand = 0
var note = load("res://scenes/note.tscn")
var instance

@onready var conductor = $conductor
@onready var score_label: Label = $ScoreLabel
@onready var combo_label: Label = $ComboLabel

func _ready() -> void:
	conductor.play_with_beat_offset(8)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("escape"):
		if get_tree().change_scene_to_file("res://scenes/menu.tscn") != OK:
			print("Error changing scene to menu")

func _on_conductor_measurer(measure_position):
	if measure_position == 1:
		_spawn_notes(spawn_1_beat)
	elif measure_position == 2:
		_spawn_notes(spawn_2_beat)
	elif measure_position == 3:
		_spawn_notes(spawn_3_beat)
	elif measure_position == 4:
		_spawn_notes(spawn_4_beat)

func _on_conductor_beat(beat_position):
	song_position_in_beats = beat_position
	if song_position_in_beats > 36:
		spawn_1_beat = 1
		spawn_2_beat = 1
		spawn_3_beat = 1
		spawn_4_beat = 1
	if song_position_in_beats > 98:
		spawn_1_beat = 2
		spawn_2_beat = 0
		spawn_3_beat = 1
		spawn_4_beat = 0
	if song_position_in_beats > 132:
		spawn_1_beat = 0
		spawn_2_beat = 2
		spawn_3_beat = 0
		spawn_4_beat = 2
	if song_position_in_beats > 162:
		spawn_1_beat = 2
		spawn_2_beat = 2
		spawn_3_beat = 1
		spawn_4_beat = 1
	if song_position_in_beats > 194:
		spawn_1_beat = 2
		spawn_2_beat = 2
		spawn_3_beat = 1
		spawn_4_beat = 2
	if song_position_in_beats > 228:
		spawn_1_beat = 0
		spawn_2_beat = 2
		spawn_3_beat = 1
		spawn_4_beat = 2
	if song_position_in_beats > 258:
		spawn_1_beat = 1
		spawn_2_beat = 2
		spawn_3_beat = 1
		spawn_4_beat = 2
	if song_position_in_beats > 288:
		spawn_1_beat = 0
		spawn_2_beat = 2
		spawn_3_beat = 0
		spawn_4_beat = 2
	if song_position_in_beats > 322:
		spawn_1_beat = 3
		spawn_2_beat = 2
		spawn_3_beat = 2
		spawn_4_beat = 1
	if song_position_in_beats > 388:
		spawn_1_beat = 1
		spawn_2_beat = 0
		spawn_3_beat = 0
		spawn_4_beat = 0
	if song_position_in_beats > 396:
		spawn_1_beat = 0
		spawn_2_beat = 0
		spawn_3_beat = 0
		spawn_4_beat = 0
	if song_position_in_beats > 404:
		Global.set_score(score)
		Global.combo = max_combo
		Global.great = great
		Global.good = good
		Global.ok = ok
		Global.missed = missed
		if get_tree().change_scene_to_file("res://scenes/end.tscn") != OK:
			print("Error changing scene to end")

func _spawn_notes(to_spawn: int):
	if to_spawn > 0:
		lane = randi() % 3
		_spawn_note(lane)
	if to_spawn > 1:
		#pick a different lane for the second note
		rand = lane
		while rand == lane:
			rand = randi() % 3
		lane = rand
		_spawn_note(lane)

func _spawn_note(in_lane: int):
	instance = note.instantiate()
	add_child(instance)
	instance.initialize(in_lane)

func increment_score(by: int):
	if by > 0:
		combo += 1
	else:
		combo = 0

	if by == 3:
		great += 1
	elif by == 2:
		good += 1
	elif by == 1:
		ok += 1
	else:
		missed += 1

	score += by * combo
	score_label.text = str(score)
	if combo > 0:
		combo_label.text = str(combo) + " combo!"
		if combo > max_combo:
			max_combo = combo
	else:
		combo_label.text = ""

func reset_combo():
	combo = 0
	combo_label.text = ""
