extends CharacterBody2D

signal primaryshoot 
var can_shoot = true #whether player can shoot
const SPEED = 300.0 #player speed

func _physics_process(_delta: float) -> void:
	look_at(get_global_mouse_position())
	player_input()
	move_and_slide()
	
func player_input() -> void:
	# Get the input direction and handle the movement/deceleration.
	# movement input
	var direction := Input.get_vector("moveleft", "moveright","moveup", "movedown")
	velocity = direction * SPEED
	
	# attack input
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and can_shoot:
		var shot_pos = get_global_mouse_position() - position
		primaryshoot.emit(position, shot_pos)
		can_shoot = false
		$ShotCooldown.start()

#time until shoot again
func _on_shot_cooldown_timeout() -> void:
	can_shoot = true
