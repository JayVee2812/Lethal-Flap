extends Label

func _process(delta: float) -> void:
	if Input.get_connected_joypads().is_empty():
		if Global.select_difficulty == true:
			text = "SELECT DIFFICULTY TO START OR\nESCAPE TO EXIT"
		elif Global.select_difficulty == false:
			text = "PRESS SPACEBAR TO START OR\nESCAPE TO EXIT"
	else:
		if Global.select_difficulty == true:
			text = "SELECT DIFFICULTY TO START OR\nMENU TO EXIT"
		elif Global.select_difficulty == false:
			text = "PRESS RIGHT TRIGGER TO START OR\nMENU TO EXIT"
