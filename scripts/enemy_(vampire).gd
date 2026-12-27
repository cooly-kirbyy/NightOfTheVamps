extends CharacterBody2D

var inArena : bool
var speed = 100
var direction : Vector2 # saying it has 2 coordinates

func _ready():
	var screen_area = get_viewport_rect()
	inArena = false
	var distance = screen_area.get_center() - position
	# breaking up the distance into x and y. 
	# may need to change due to rectangle screen
	if abs(distance.x) > abs(distance.y):
		direction.x = distance.x
		direction.y = 0 
	else:
		direction.x = 0
		direction.y = distance.y

func _physics_process(_delta):
	velocity = direction * speed #wow physics term
	move_and_slide()
	
