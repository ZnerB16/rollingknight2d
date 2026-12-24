extends CharacterBody2D

var SPEED = 100.0
const SPEED_ORIG = 100.0
const JUMP_VELOCITY = -300.0
const ROLL_SPEED = 70
var can_roll: bool = true
var rolling: bool = false
var is_alive: bool = true
var direction = 0
@export var can_kill: bool = false
@onready var anim: AnimatedSprite2D = $Anim
@onready var roll_timer: Timer = $RollTimer
@onready var game_manager: Node = %GameManager
@onready var jump_sfx: AudioStreamPlayer2D = $JumpSFX
@onready var kill_sfx: AudioStreamPlayer2D = $KillSFX
@onready var roll_sfx: AudioStreamPlayer2D = $RollSFX

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sfx.play()
	
	# Movement - left, right, and roll
	if rolling:
		pass
	else:
		direction = Input.get_axis("move_left", "move_right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if direction > 0:
		anim.flip_h = false
	elif direction < 0:
		anim.flip_h = true
		
	# Play animations - need to optimize conditions - it works right now so not touching it yet 
	# - messy because of rolling animation
	if is_on_floor() and is_alive:
		if direction == 0 and not rolling:
			anim.play("idle")
		else:
			if Input.is_action_just_pressed("roll") and can_roll and not rolling:
				SPEED += ROLL_SPEED
				can_roll = false
				rolling = true
				can_kill = true
				roll_sfx.play()
				roll_timer.start()
				anim.play("attack")
				print(can_roll)
			elif not rolling:
				anim.play("run")		
	elif not is_on_floor() and is_alive and not rolling:
		anim.play("jump")
	
	move_and_slide()

func _on_anim_animation_finished() -> void:
	# Rolling animation finished
	if(anim.animation == "attack"):
		anim.play("idle")
		SPEED = SPEED_ORIG
		print("finished")
		rolling = false
		can_kill = false
		print(can_kill)

func _on_kill_area_area_entered(area: Area2D) -> void:
	if area.name == "Killzone" and can_kill:
		var slime = area.get_parent()
		kill_sfx.play()
		slime.queue_free()
		game_manager.add_kill_score()

func _on_roll_timer_timeout() -> void:
	can_roll = true
