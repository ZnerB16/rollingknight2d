
extends TextureProgressBar

@onready var roll_timer: Timer = $"../../RollTimer"

var cached_value: float = 0.0
var tween: Tween


func _ready() -> void:
	max_value = roll_timer.wait_time
	roll_timer.one_shot = true
	#roll_timer.timeout.connect(_on_roll_timer_timeout)
	visible = false


func change_roll_timer(amount: float) -> void:
	if tween != null and tween.is_running():
		cached_value += amount
	else:
		_run_tween(amount)


func _run_tween(amount: float) -> void:
	visible = true

	# Initialize tween
	tween = create_tween()

	# Calculate target value
	var target_value = clampf(value + amount, 0.0, max_value)

	# Smoothly animate the progress bar
	tween.tween_property(self, "value", target_value, 0.2)

	# Listen for completion
	tween.finished.connect(_on_tween_finished)

func _on_tween_finished() -> void:
	if cached_value != 0.0:
		var amount = cached_value
		cached_value = 0.0
		_run_tween(amount)


func _process(_delta: float) -> void:
	if roll_timer.time_left > 0.0:
		visible = true

		# Update the bar based on actual timer progress
		var target_value = roll_timer.wait_time - roll_timer.time_left

		if tween == null or not tween.is_running():
			value = target_value
	else:
		visible = false


func _on_roll_timer_timeout() -> void:
	if tween != null and tween.is_running():
		tween.kill()

	value = 0.0
	cached_value = 0.0
	visible = false
