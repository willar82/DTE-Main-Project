extends CharacterBody2D

const SPEED = 100.0
const JUMP_FORCE = 300.0

@onready var is_flipped := false
var gravity_direction = 1

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * gravity_direction * delta

	# Handle jump (flip gravity)
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		gravity_direction *= -1
		velocity.y = -JUMP_FORCE * gravity_direction
		flip_sprite()

	# Get input direction
	var direction := Input.get_axis("Move_Left", "Move_Right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	# Horizontal flip 
	if direction>0:
		animated_sprite.flip_h =false
	elif direction<0:
		animated_sprite.flip_h =true
		

	var new_anim = ""

	if is_on_floor():
		if direction == 0:
			new_anim = "Idle"
		else:
			new_anim = "Walk"
	else:
		new_anim = "Jump"

	# Only change animation if needed
	if animated_sprite.animation != new_anim:
		animated_sprite.play(new_anim)

	# Reverse animation when upside down
	animated_sprite.speed_scale = -1.0 if is_flipped else 1.0

	up_direction = Vector2.UP * gravity_direction
	move_and_slide()

func flip_sprite():
	is_flipped = !is_flipped
	animated_sprite.flip_v = is_flipped
