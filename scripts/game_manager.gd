extends Node

var kills: int = 0
@export var coins: int = 0
signal coins_changed(new_value: int)
signal kills_changed(new_value: int)

func add_kill_score() -> void:
	kills += 1
	kills_changed.emit(kills)

func add_coin() -> void:
	coins += 1
	coins_changed.emit(coins)
