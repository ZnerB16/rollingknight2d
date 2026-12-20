extends CharacterBody2D


var SPEED = 100.0
const SPEED_ORIG = 100.0
const JUMP_VELOCITY = -300.0
const ROLL_SPEED = 70
var can_roll: bool = true
var rolling: bool = false
var is_alive: bool = true
@export var can_kill: bool = false
@onready var anim: AnimatedSprite2D = $Anim
@onready var roll_timer: Timer = $Anim/RollTimer

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Movement - left, right, and roll
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if direction > 0:
		anim.flip_h = false
	elif direction < 0:
		anim.flip_h = true
		
	# Play animations
	if is_on_floor() and is_alive:
		if direction == 0 and not rolling:
			anim.play("idle")
		else:
			if Input.is_action_just_pressed("roll") and can_roll:
				SPEED += ROLL_SPEED
				can_roll = false
				rolling = true
				can_kill = true
				anim.play("attack")
				print(can_roll)
			elif not rolling:
				anim.play("run")		
	elif not is_on_floor() and is_alive and not rolling:
		print(is_alive)
		anim.play("jump")
	
	move_and_slide()

func _on_anim_animation_finished() -> void:
	# Rolling animation finished
	if(anim.animation == "attack"):
		anim.play("idle")
		SPEED = SPEED_ORIG
		print("finished")
		rolling = false
		roll_timer.start()
		can_kill = false
		print(can_kill)

func _on_kill_area_area_entered(area: Area2D) -> void:
	if area.name == "Killzone" and can_kill:
		var slime = area.get_node("/root/Game/Slime_Purple")
		slime.queue_free()

func _on_roll_timer_timeout() -> void:
	can_roll = true
