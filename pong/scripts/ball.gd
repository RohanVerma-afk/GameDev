extends CharacterBody2D

@export var speed: float = 350.0
@export var radius: float = 10.0

@onready var visual = $Visual
@onready var collision = $Collision

func _ready():
	print("ball Intialised")
	var points = PackedVector2Array()

	for i in range(32):
		var angle = i * TAU / 32
		var point = Vector2(cos(angle), sin(angle)) * radius
		points.append(point)

	visual.polygon = points
	visual.color = Color.WHITE

	collision.shape.radius = radius

	velocity = Vector2(1, 0.5).normalized() * speed

func _physics_process(delta):
	var collision_info = move_and_collide(velocity * delta)

	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal())
