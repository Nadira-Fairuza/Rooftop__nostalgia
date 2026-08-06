extends CharacterBody2D

@export var speed = 200
@onready var anim = $AnimatedSprite2D

func _physics_process(delta):
	var input_vector = Vector2.ZERO

	# Movement input
	if Input.is_action_pressed("ui_right"):
		input_vector.x += 1
	if Input.is_action_pressed("ui_left"):
		input_vector.x -= 1


	# Normalize and apply speed
	input_vector = input_vector.normalized() * speed
	velocity = input_vector
	move_and_slide()

	# --- Animation ---
	if input_vector == Vector2.ZERO:
		anim.play("idle")
	else:
		anim.play("walk")
	
	# --- Flip for left/right ---
	if input_vector.x < 0:
		anim.flip_h = true
	elif input_vector.x > 0:
		anim.flip_h = false
