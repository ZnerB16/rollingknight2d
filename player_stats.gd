extends CanvasLayer

@onready var coin_count: Label = $CoinCount
@onready var game_manager: Node = %GameManager
@onready var kill_count: Label = $KillCount

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_manager.coins_changed.connect(_on_coins_changed)
	game_manager.kills_changed.connect(_on_kills_changed)
	_on_coins_changed(game_manager.coins)
	_on_kills_changed(game_manager.kills)

func _on_coins_changed(value: int) -> void:
	coin_count.text = "Coins: " + str(value)

func _on_kills_changed(value: int) -> void:
	kill_count.text = "Kills: " + str(value)
