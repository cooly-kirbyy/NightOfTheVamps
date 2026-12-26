extends CharacterBody2D


const SPEED = 300.0

func _physics_process(delta: float) -> void:
	look_at(get_global_mouse_position())
	player_movement()
	move_and_slide()
	
func player_movement() -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_vector("moveleft", "moveright","moveup", "movedown")
	
	velocity = direction * SPEED
