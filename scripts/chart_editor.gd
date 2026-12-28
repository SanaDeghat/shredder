extends Control
@onready var file_dialog: FileDialog = $FileDialog
var song
@onready var music: AudioStreamPlayer = $Music
var bpm 

func _ready() -> void:
	pass 

@onready var beat_label: Label = $toolbar/beatLabel


@onready var bpm_box: SpinBox = $toolbar/bpm

func _on_file_dialog_file_selected(path: String) -> void:
	song = load(path)
	music.stream_paused = false
	music.stream = song.music
	bpm_box.value = song.bpm
	
func _on_load_pressed() -> void:
	file_dialog.popup_centered()


func _on_play_pressed() -> void:
	if music.stream_paused:
		music.stream_paused = false   
	elif music.playing:
		music.stream_paused = true   
	else:
		music.play()                

func _process(_delta: float) -> void:
	if music.get_playback_position() > 0:
		var seconds = music.get_playback_position()
		var beat = seconds * bpm_box.value / 60
		beat_label.text = str(snappedf(seconds, 0.1)) + "s   beat " + str(snappedf(beat, 0.01))
