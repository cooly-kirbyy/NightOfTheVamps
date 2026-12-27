extends Node2D

@onready var arenamain = get_node("/root/Arena")
signal playerIsHit2

var vampire_scene = preload("res://scenes/enemy_(vampire).tscn")
@onready var spawn_sides : Array[Node] = [$Top, $Bottom, $Left, $Right]

func _on_timer_timeout() -> void:
	var enemies = get_tree().get_nodes_in_group("enemies")
	
	if enemies.size() < get_parent().enemy_limit:	
		#picking a side to spawn on 
		var side_chosen = spawn_sides.pick_random()
		
		#picking a marker out of that side
		var markers = side_chosen.get_children()
		var spawnpoint: Marker2D = markers.pick_random()
		
		#vampire creation
		var vampire = vampire_scene.instantiate()
		vampire.position = spawnpoint.position
		vampire.playerIsHit.connect(hit)
		vampire.spawn_side = side_chosen.name
		arenamain.add_child(vampire)
		vampire.add_to_group("enemies")

func hit():
	playerIsHit2.emit()
