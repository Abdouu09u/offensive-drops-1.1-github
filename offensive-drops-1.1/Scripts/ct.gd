extends CharacterBody2D
var speed = 400
#var animation_delay = 0
#var delay = 0.8
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity.x = 0
	if Input.is_action_pressed("D") and position.x < 1250:
		velocity.x = speed 
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("Run")
		#animation_delay = delay

		
	elif Input.is_action_pressed("A") and position.x > 30:
		velocity.x = -speed 
		$AnimatedSprite2D.flip_h = true
		$AnimatedSprite2D.play("Run")
		#animation_delay = delay
	#else:
	#	if animation_delay > 0:
	#		delay -= delta
	else:
		$AnimatedSprite2D.play("Idle")
	move_and_slide()
