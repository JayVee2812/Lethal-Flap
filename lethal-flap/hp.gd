extends Label

func _process(delta: float) -> void:
	text = "HP: " + str(Global.health) + "%"
