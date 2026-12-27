extends Area2D

var speed : int = 600 # bullet speed
var direction : Vector2 # making direction property

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position += speed * direction * delta

# making the bullet dissapear from memory 
func _on_bullet_dissapear_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Vampire":
		if body.alive:
			body.dead()
			queue_free()
