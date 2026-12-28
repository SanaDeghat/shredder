extends Node2D

var score = 0
var combo = 0

var max_combo=0 
var great: int = 0
var good: int = 0
var ok: int = 0
var missed: int = 0

var bpm = 115

var song_position := 0.0    # seconds into the song
var song_position_in_beats := 0.0        # beats into the song (can be fractional)
var sec_per_beat = 60.0 / bpm
var last_spawned_beat=0

var spawn_1_beat = 0
var spawn_2_beat = 0
var spawn_3_beat = 1
var spawn_4_beat = 0

var lane = 0
var rand = 0
var note = load("res://scenes/note.tscn")
var intence

func increment_score(by:int):
	if by > 0: 
		combo +=1
	else: 
		combo = 0
		
	if by == 3: 
		great += 1 
	elif by == 2: 
		good +=1 
	elif by == 1: 
		ok +=1 
	elif by == 0: 
		missed +=1 
