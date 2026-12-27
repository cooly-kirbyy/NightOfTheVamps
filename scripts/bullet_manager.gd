extends Node2D

@export var primbulletscene : PackedScene

#creating bullet children when mouse button is clicked
func _on_player_primaryshoot(pos, shot_dir) -> void:
	var primbullet = primbulletscene.instantiate()
	add_child(primbullet)
	primbullet.position = pos
	primbullet.direction = shot_dir.normalized()
	primbullet.add_to_group("bullets")
