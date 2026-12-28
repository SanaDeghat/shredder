extends AnimatedSprite2D


var perfect=false
var good = false 
var ok = false 
var current_note=null

@export var input= ""
@onready var push_timer: Timer = $pushTimer

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action(input):
		if event.is_action_pressed(input,false):
			if current_note!=null:
				if perfect:
					get_parent().increment_score(3)
					current_note.destroy(3)
				elif good:
					get_parent().increment_score(2)
					current_note.destroy(2)
				elif ok:
					get_parent().increment_score(1)
					current_note.destroy(1)
				_reset()
			else:
				get_parent().increment_score(0)
		if event.is_action_pressed(input):
			frame=1
		elif event.is_action_released(input):
			push_timer.start()


func _on_perfect_area_entered(area: Area2D) -> void:
	if area.is_in_group("note"):
		perfect=true

func _on_perfect_area_exited(area: Area2D) -> void:
	if area.is_in_group("note"):
		perfect=false

func _on_good_area_entered(area: Area2D) -> void:
	if area.is_in_group("note"):
		good=true

func _on_good_area_exited(area: Area2D) -> void:
	if area.is_in_group("note"):
		good=false

func _on_ok_area_entered(area: Area2D) -> void:
	if area.is_in_group("note"):
		ok=true
		current_note=area

func _on_ok_area_exited(area: Area2D) -> void:
	#only if it's still the current note (a hit note leaves a moment later)
	if area == current_note:
		ok=false
		current_note=null
		
func _on_push_timer_timeout() -> void:
	frame=0

func _reset():
	current_note=null
	perfect = false
	good = false
	ok = false
