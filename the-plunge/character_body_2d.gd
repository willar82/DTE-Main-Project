extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -300.0
@onready var is_flipped := false
var gravity_direction = 1

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() *gravity_direction* delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		flip_sprite()
		
		
		
		
		
		
		#is_flipped = !is_flipped
	# Get the imput direction: -1, 0, 1
	var direction := Input.get_axis("Move_Left", "Move_Right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	# Flip the Sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	#Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("Idle")
		else:
			animated_sprite.play("Walk")
	else:
		animated_sprite.play("Jump")
	move_and_slide()
	








func flip_sprite():
	is_flipped = !is_flipped

	if is_flipped:
		animated_sprite.rotation_degrees = 180
		
	else:
		animated_sprite.rotation_degrees = 0
	
		
	
	# Apply movement

	

	



func _unhandled_input(event):
	if event.is_action_pressed("Flip"):
		# Flip the sprite horizontally
		animated_sprite.flip_h = !animated_sprite.flip_h
		
		# (Optional) Reverse velocity if you want instant direction change
		velocity.x = -velocity.x
