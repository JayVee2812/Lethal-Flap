extends Label

func _process(delta: float) -> void:
	if Input.get_connected_joypads().is_empty():
		text = "PRESS SPACE BAR TO START OR\nESCAPE TO EXIT"
	else:
		text = "PRESS RIGHT TRIGGER TO START OR\nMENU TO EXIT"
