extends Node2D

var enemy_limit : int #changes depending on the round

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy_limit = 10

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_enemy_spawner_player_is_hit_2() -> void:
	print("player was hit")
