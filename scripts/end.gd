extends Node2D

func _ready() -> void:
	$GradeNumber.text = str(Global.grade)
	$ScoreNumber.text = str(Global.score)
	$ComboNumber.text = str(Global.combo)
	$GreatNumber.text = str(Global.great)
	$GoodNumber.text = str(Global.good)
	$OkNumber.text = str(Global.ok)
	$MissedNumber.text = str(Global.missed)

func _on_play_again_pressed() -> void:
	if get_tree().change_scene_to_file("res://scenes/test_scene.tscn") != OK:
		print("Error changing scene to game")

func _on_back_to_menu_pressed() -> void:
	if get_tree().change_scene_to_file("res://scenes/menu.tscn") != OK:
		print("Error changing scene to menu")
