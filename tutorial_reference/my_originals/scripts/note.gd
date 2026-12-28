extends Area2D


const TARGET_Y =164 
const SPAWN_Y =-16 
const DIST_TO_TAR  =TARGET_Y-  SPAWN_Y

const LEFT_LANE_SPAWN = Vector2(120,SPAWN_Y)
const MIDDLE_LANE_SPAWN = Vector2(160,SPAWN_Y)
const RIGHT_LANE_SPAWN = Vector2(200,SPAWN_Y)

@onready var node_2d: Node2D = $Node2D
@onready var animated_sprites: AnimatedSprite2D = $animatedSprites
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var timer: Timer = $Timer

var speed = 0 
var hit = false 
@onready var label: Label = $Node2D/Label

func _physics_process(delta: float) -> void:
	if !hit:
		position.y+=speed*delta
		if position.y>200:
			queue_free()
			get_parent().reset_combo()
			
	else: 
		node_2d.position.y -= speed + delta
		
		
func innitilize(lane):
	if lane == 0: 
		animated_sprites.frame = 0
		position = LEFT_LANE_SPAWN
	if lane == 1: 
		animated_sprites.frame = 1
		position = MIDDLE_LANE_SPAWN
	if lane == 2: 
		animated_sprites.frame = 2
		position = RIGHT_LANE_SPAWN
	else: 
		print("wtf are u doing?? why are u requestiong " + str(lane))
		return 
	speed = DIST_TO_TAR/2

func destroy(score):
	cpu_particles_2d.emitting= true
	animated_sprites.visible=false
	timer.start()
	hit=true
	if score==3:
		label.text="GREAT"
	elif score==2:
		label.text="GOOD"
	if score==3:
		label.text="OK"

func _on_timer_timeout() -> void:
	queue_free()
