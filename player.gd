extends CharacterBody2D

const SPEED = 150.0  # Slower movement speed

func _physics_process(delta: float) -> void:
	# Get horizontal and vertical input
	var direction_x := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")

	# Apply movement in both directions
	velocity.x = direction_x * SPEED
	velocity.y = direction_y * SPEED

	move_and_slide()
