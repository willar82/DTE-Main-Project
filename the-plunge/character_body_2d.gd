extends CharacterBody2D

const SPEED = 100.0
const GRAVITY = 980.0
const JUMP_FORCE = 350.0
const FRICTION = 1200.0
const ROTATE_SPEED = 12.0

var gravity_direction := 1
var visual_target_rotation := 0.0
var facing_right := true

@onready var visuals = $Visuals
@onready var animated_sprite = $Visuals/AnimatedSprite2D
@onready var camera = $Camera2D


func _ready():
	animated_sprite.play("Idle")
	camera.ignore_rotation = true
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 6.0


func _physics_process(delta):
	# Rotate only the visuals (not the physics body)
	visuals.rotation = lerp_angle(
		visuals.rotation,
		visual_target_rotation,
		ROTATE_SPEED * delta
	)

	up_direction = Vector2(0, -gravity_direction)

	if not is_on_floor():
		velocity.y += GRAVITY * gravity_direction * delta

	var direction = Input.get_axis("Move_Left", "Move_Right")

	if direction != 0:
		velocity.x = direction * SPEED
		facing_right = direction > 0
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

	if Input.is_action_just_pressed("Jump") and is_on_floor():
		gravity_direction *= -1
		velocity.y = -JUMP_FORCE * gravity_direction
		visual_target_rotation += PI

	move_and_slide()

	animated_sprite.flip_h = !facing_right

	var target_anim = "Idle"
	if not is_on_floor():
		target_anim = "Jump"
	elif direction != 0:
		target_anim = "Walk"

	if animated_sprite.animation != target_anim:
		animated_sprite.play(target_anim)
