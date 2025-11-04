extends Control

func _ready() -> void:
	if Global.select_difficulty == true:
		$Easy.visible = true
		$Normal.visible = true
		$Hard.visible = true
	elif Global.select_difficulty == false:
		$Easy.visible = false
		$Normal.visible = false
		$Hard.visible = false

	if Input.get_connected_joypads().is_empty():
		$Easy.text = "EASY PRESS CTRL"
		$Normal.text = "NORMAL PRESS SPACEBAR"
		$Hard.text = "HARD PRESS ALT"
	else:
		$Easy.text = "EASY PRESS LEFT TRIGGER"
		$Normal.text = "NORMAL PRESS RIGHT TRIGGER"
		$Hard.text = "HARD PRESS RIGHT BUTTON"

func _process(delta: float) -> void:
	if Global.select_difficulty == true:
		if Input.is_action_pressed("easy"):
			Global.laser_damage = 20
			Global.scrap_points = 10
			Global.asteriod_damage = 0
		elif Input.is_action_pressed("normal"):
			Global.laser_damage = 50
			Global.scrap_points = 25
			Global.asteriod_damage = 20
		elif Input.is_action_pressed("hard"):
			Global.laser_damage = 100
			Global.scrap_points = 50
			Global.asteriod_damage = 25
		if Input.is_action_just_pressed("start"):
			Global.select_difficulty = false
			$Easy.visible = false
			$Normal.visible = false
			$Hard.visible = false
