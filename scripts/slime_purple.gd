extends Node2D

const SPEED = 50.0
var direction = 1
@onready var right: RayCast2D = $Right
@onready var left: RayCast2D = $Left
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if right.is_colliding():
		direction = -1
		anim.flip_h = true
	elif left.is_colliding():
		direction = 1
		anim.flip_h = false
	position.x += direction * SPEED * delta
