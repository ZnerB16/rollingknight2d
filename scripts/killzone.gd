extends Area2D

@onready var timer: Timer = $Timer
@export var delay = 1.0

var exagg_jump = false
var player_body: Node2D = null
var area = self
@onready var death_sfx: AudioStreamPlayer2D = $DeathSFX

func _ready() -> void:
	timer.wait_time = delay

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if exagg_jump:
			return
		player_body = body
		exagg_jump = true
		Engine.time_scale = 0.5
		if body.can_kill == false:
			body.is_alive = false
			death_sfx.play()
			death_jump()

func death_jump() -> void:
	var jump_height = 30.0
	var jump_duration = 0.15
	var start_y = player_body.position.y
	var elapsed = 0.0
	
	player_body.get_node("Anim").play("dead")

	while elapsed < jump_duration:
		if not is_instance_valid(player_body):
			return
		elapsed += get_process_delta_time()
		var progress = elapsed / jump_duration
		# Creates an upward arc
		player_body.position.y = start_y - jump_height * sin(progress * PI / 2.0)
		await get_tree().process_frame

	if is_instance_valid(player_body):
		player_body.get_node("CircleCollision").queue_free()

	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
