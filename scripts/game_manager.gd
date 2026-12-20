extends Node

var kill_score: int = 0
var coins: int = 0
@onready var coin_count: Label = $"../Player/Camera2D/CoinCount"

func add_kill_score() -> void:
	kill_score += 1
	print(kill_score)

func add_coin() -> void:
	coins += 1
	coin_count.text = "Coins: " + str(coins)
