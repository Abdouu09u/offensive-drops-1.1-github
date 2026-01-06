extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("enter"):
		get_tree().change_scene_to_file("res://Scenes/game.tscn")


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_new_game_mouse_entered() -> void:
	$"Hover Sfx".play()
func _on_zneel_hosted_server_mouse_entered() -> void:
	$"Hover Sfx".play()
func _on_options_mouse_entered() -> void:
	$"Hover Sfx".play()
func _on_quit_mouse_entered() -> void:
	$"Hover Sfx".play()
