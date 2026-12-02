
extends CharacterBody2D

@export var speed: float = 500.0

func _physics_process(_delta):
	var direction = Input.get_axis("paddle_up", "paddle_down")

	velocity.y = direction * speed
	velocity.x = 0

	move_and_slide()

	position.y = clamp(position.y, 50.0, 598.0)
