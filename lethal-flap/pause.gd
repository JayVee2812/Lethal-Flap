extends Node2D



func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		get_tree().quit()
	
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().paused = false
		$Start.visible = false
