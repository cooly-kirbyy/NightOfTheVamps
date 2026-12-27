extends CharacterBody2D

signal primaryshoot
const SPEED = 300.0

func _physics_process(delta: float) -> void:
	look_at(get_global_mouse_position())
	player_input()
	move_and_slide()
	
func player_input() -> void:
	# Get the input direction and handle the movement/deceleration.
	# movement input
	var direction := Input.get_vector("moveleft", "moveright","moveup", "movedown")
	velocity = direction * SPEED
	
	# attack input
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var shot_pos = get_global_mouse_position() - position
		primaryshoot.emit(position, shot_pos)
