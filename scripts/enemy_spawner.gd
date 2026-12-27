extends Node2D

@onready var arenamain = get_node("/root/Arena")

var vampire_scene = preload("res://scenes/enemy_(vampire).tscn")
var enemy_spawn := []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if child is Marker2D:
			enemy_spawn.append(child)

func _on_timer_timeout() -> void:
	var spawnpoint = enemy_spawn[randi() % enemy_spawn.size()]
	var vampire = vampire_scene.instantiate()
	vampire.position = spawnpoint.position
	arenamain.add_child(vampire)
