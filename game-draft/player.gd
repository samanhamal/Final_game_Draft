extends CharacterBody2D

# Movement
const SPEED = 200.0
const ACCELERATION = 1200.0
const FRICTION = 900.0

# Jump / Gravity
const JUMP_VELOCITY = -300.0
const GRAVITY = 1200.0         # gravity when rising
const FALL_GRAVITY = 1000.0    # slower fall now
const MAX_FALL_SPEED = 400.0   # slower max fall speed

func _physics_process(delta: float) -> void:

	# Gravity (slower fall)
	if not is_on_floor():
		if velocity.y < 0:
			# rising
			velocity.y += GRAVITY * delta
		else:
			# falling
			velocity.y += FALL_GRAVITY * delta
		# cap max fall speed
		if velocity.y > MAX_FALL_SPEED:
			velocity.y = MAX_FALL_SPEED

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Jump cut (short jump if button released)
	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y *= 0.5

	# Horizontal movement
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

	# Move the player
	move_and_slide()

	# Restart level if player falls
	if position.y > 600:
		restart_level()

func restart_level():
	get_tree().reload_current_scene()
