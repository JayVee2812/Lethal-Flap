extends Label

func _ready() -> void:
	visible = false

func _process(delta: float) -> void:
	if Input.get_connected_joypads().is_empty():
		text = "PRESS ENTER TO REAPPLY OR\nPRESS ESCAPE TO RETIRE"
	else:
		text = "PRESS X TO REAPPLY OR\nPRESS MENU TO RETIRE"
	if Global.isDead == true:
		visible = true
	if Input.is_action_just_pressed("enter"):
		Global.game_over = true
