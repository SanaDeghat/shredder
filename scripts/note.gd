extends Area2D


const TARGET_Y = 164
const SPAWN_Y = -16
const DIST_TO_TAR = TARGET_Y - SPAWN_Y

const LEFT_LANE_SPAWN = Vector2(120, SPAWN_Y)
const MIDDLE_LANE_SPAWN = Vector2(160, SPAWN_Y)
const RIGHT_LANE_SPAWN = Vector2(200, SPAWN_Y)

@onready var node_2d: Node2D = $Node2D
@onready var animated_sprites: AnimatedSprite2D = $animatedSprites
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var timer: Timer = $Timer
@onready var label: Label = $Node2D/Label

var speed := 0.0
var hit := false

func _physics_process(delta: float) -> void:
	if !hit:
		position.y += speed * delta
		if position.y > 200:
			queue_free()
			get_parent().reset_combo()
	else:
		node_2d.position.y -= speed * delta


#call this after add_child(), because it needs the sprite to be ready
func initialize(lane: int):
	if lane == 0:
		animated_sprites.frame = 0
		position = LEFT_LANE_SPAWN
	elif lane == 1:
		animated_sprites.frame = 1
		position = MIDDLE_LANE_SPAWN
	elif lane == 2:
		animated_sprites.frame = 2
		position = RIGHT_LANE_SPAWN
	else:
		printerr("Invalid lane set for note: " + str(lane))
		return
	speed = DIST_TO_TAR / 2.0   # takes 2 seconds to reach the target

func destroy(score: int):
	cpu_particles_2d.emitting = true
	animated_sprites.visible = false
	timer.start()
	hit = true
	if score == 3:
		label.text = "GREAT"
		label.modulate = Color("f6d6bd")
	elif score == 2:
		label.text = "GOOD"
		label.modulate = Color("c3a38a")
	elif score == 1:
		label.text = "OK"
		label.modulate = Color("997577")

func _on_timer_timeout() -> void:
	queue_free()
