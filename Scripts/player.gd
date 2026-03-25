extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0

@onready var player: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	#Input Direction: -1, 0, 1
	var direction := Input.get_axis("Left", "Right")
	
	#Flip State
	if direction > 0:
		player.flip_h = false
	elif direction < 0:
		player.flip_h = true
		
	#Play animations
	if is_on_floor():
		if direction == 0:
			player.play("Idle")
		else:
			player.play("Run")
	else:
		player.play("Jump")
		
	

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
