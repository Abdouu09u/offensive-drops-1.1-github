extends Area2D
var speed = 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_right") and position.x < 1250:
		global_position.x += speed * delta
		$AnimatedSprite2D.flip_h = false
		
		
	if Input.is_action_pressed("ui_left") and position.x > 30:
		global_position.x -= speed * delta
		$AnimatedSprite2D.flip_h = true
		print("Left")
