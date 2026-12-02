
extends CharacterBody2D

@export var speed = 350.0

func _ready():
	velocity = Vector2(1, 0.5).normalized() * speed
	print("Movement started: ", velocity)
	
	

func _physics_process(delta):
	var collision_info = move_and_collide(velocity * delta)

	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal())
		
