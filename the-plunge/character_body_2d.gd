extends CharacterBody2D

# Movement
@export var speed: float = 200.0
@export var gravity: float = 800.0
@export var jump_force: float = 400.0
@export var flip_cooldown: float = 0.2

var gravity_direction: int = 1
var can_flip: bool = true

func _physics_process(delta):
	# Horizontal movement
	velocity.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	velocity.x *= speed

	# Gravity
	if not is_on_floor():
		velocity.y += gravity * gravity_direction * delta

	# Flip gravity
	if Input.is_action_just_pressed("flip_gravity") and can_flip:
		print("FLIP TRIGGERED")
		flip_gravity()


	move_and_slide()

func flip_gravity() -> void:
	gravity_direction *= -1
	velocity.y = -jump_force * gravity_direction
	can_flip = false
	$Sprite2D.modulate = Color(0, 1, 1)

	await get_tree().create_timer(flip_cooldown).timeout

	can_flip = true
	$Sprite2D.modulate = Color(1, 1, 1)
