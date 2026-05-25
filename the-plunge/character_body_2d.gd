extends CharacterBody2D

const SPEED = 150.0
const GRAVITY = 980.0
const JUMP_FORCE = 350.0
const FRICTION = 1200.0

var gravity_direction := 1

@onready var animated_sprite = $AnimatedSprite2D


func _ready():
	animated_sprite.play("Idle")


func _physics_process(delta):
	# Tell Godot which way is "up"
	up_direction = Vector2(0, -gravity_direction)

	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * gravity_direction * delta

	# Movement
	var direction = Input.get_axis("Move_Left", "Move_Right")

	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

	# Gravity flip jump
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		gravity_direction *= -1
		velocity.y = -JUMP_FORCE * gravity_direction
		animated_sprite.flip_v = gravity_direction == -1

	# Move AFTER velocity changes
	move_and_slide()

	# Face left/right
	if direction < 0:
		animated_sprite.flip_h = true
	elif direction > 0:
		animated_sprite.flip_h = false

	# Animation
	if not is_on_floor():
		if animated_sprite.animation != "Jump":
			animated_sprite.play("Jump")
	elif direction == 0:
		if animated_sprite.animation != "Idle":
			animated_sprite.play("Idle")
	else:
		if animated_sprite.animation != "Walk":
			animated_sprite.play("Walk")
