extends CharacterBody2D

@onready var player = get_node("/root/Arena/Player")

signal playerIsHit

var alive : bool
var inArena : bool
var speed = 100
var direction : Vector2 # saying it has 2 coordinates
var spawn_side : String = ""

func _ready():
	alive = true
	#how much x and y away I am from the center, so the difference 
	var screen_area = get_viewport_rect() 
	var distance = screen_area.get_center() - position
	
	inArena = false 
	
	match spawn_side:
		"Top":
			direction.x = 0
			direction.y = distance.y
		"Bottom":
			direction.x = 0
			direction.y = distance.y
		"Left":
			direction.y = 0
			direction.x = distance.x
		"Right":
			direction.y = 0
			direction.x = distance.x


func _physics_process(_delta):
	if alive:
		if inArena:
			direction = (player.position - position)
		direction = direction.normalized()
		velocity = direction * speed 
		move_and_slide()
	else: 
		pass
		
func dead():
	alive = false
	$Area2D/CollisionShape2D.set_deferred("disabled", true)
	queue_free()
	
func _on_enter_timer_timeout() -> void:
	inArena = true

func _on_area_2d_body_entered(_body: Node2D) -> void:
	playerIsHit.emit()
	
